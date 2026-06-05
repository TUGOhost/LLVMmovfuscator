#!/usr/bin/env python3
"""
使用内置 movfuscator validation C 用例测试 LLVM-mov 流水线：
  clang -> IR -> opt target-prep pass -> 编译/链接 runtime 桩 -> 运行，并与「正常编译运行」结果对比。

依赖：已构建的 LLVM（clang/opt）、本仓库 build/pass/MovOnlyPass.so、build/runtime/libmov_runtime_stubs.a。
环境变量（可选）：
  LLVM_BIN     — LLVM 的 bin 目录（含 clang、opt），不设则从 build/CMakeCache.txt 的 LLVM_DIR 推导。
  BUILD        — 本仓库 build 目录，默认 <repo>/build。
  MOVFUSCATOR  — 可选 movfuscator 仓库根目录；设置后用例来自 <MOVFUSCATOR>/validation/。
                  不设置时使用仓库内置 tests/cases/movfuscator_validation/。
  TARGET       — 强制 clang/opt 目标（如 arm64-apple-macosx、x86_64-apple-macosx），不设则用默认 triple。
  MOV_PASS     — opt pass 名称，默认 arm64/aarch64 用 aarch64-movlite-prepare，其它目标用 mov-only。
  MOVLITE_SOFTFLOAT_BC — 可选 SoftFloat bitcode 覆盖路径；默认使用 build/pass/softfloat_movlite.bc。

用法：
  python3 tests/run_movfuscator_tests.py [选项] [用例名...]
  用例名可为 hello、prime、arithmetic、crc32、hanoi 等（对应 <用例目录>/<名>.c）；
  不传则运行默认列表。TARGET 为 arm64/aarch64 时默认列表为
  hello、prime、arithmetic、crc32、hanoi、sudoku、nqueens、knight、
  e、pi、s2、mersenne、md5；其它目标保持 hello。

选项：
  -o DIR, --output-dir DIR  将每个用例的编译产物写入 DIR/<用例名>/，不删除，便于查看 .ll、可执行文件等。
  --all-arm64              运行 ARM64 默认用例和 scalar FP v2 用例的完整内置列表。
示例：
  python3 tests/run_movfuscator_tests.py -o ./artifacts hello
  TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin python3 tests/run_movfuscator_tests.py
"""

from __future__ import annotations

import os
import re
import shutil
import subprocess
import sys
import tempfile

from movlite_asm_verifier import CORE_BEGIN, CORE_END, check_movlite_asm_path
from movlite_symbol_check import (
    check_no_mov_helper_symbols,
    check_no_mov_helper_symbols_from_nm,
    check_no_softfloat_helper_symbols,
    SOFTFLOAT_HELPER_SYMBOL_RE,
)

# 仓库根与 tests 目录
TESTS_DIR = os.path.dirname(os.path.abspath(__file__))
REPO_ROOT = os.path.dirname(TESTS_DIR)
BUILTIN_VALIDATION_DIR = os.path.join(TESTS_DIR, "cases", "movfuscator_validation")

# 默认用例：非 ARM64 target 保持旧行为；ARM64 使用更完整的 validation 子集。
DEFAULT_CASES = ["hello"]
ARM64_DEFAULT_CASES = [
    "hello",
    "prime",
    "arithmetic",
    "crc32",
    "hanoi",
    "sudoku",
    "nqueens",
    "knight",
    "e",
    "pi",
    "s2",
    "mersenne",
    "md5",
]
ARM64_FP_V2_CASES = [
    "float",
    "float_reg_spill",
    "mandelbrot",
    "sin",
    "ray",
    "ray3",
    "3d",
    "timesoftfloat",
    "gen_alu_test",
]
ARM64_EXPECTED_FAILURES = {
    "timesoftfloat": "SoftFloat helper cannot be strictly inlined",
}
CASE_RUN_TIMEOUTS = {
    "prime": 60,
    "hanoi": 90,
    "knight": 60,
    "ray3": 120,
    "3d": 20,
    "timesoftfloat": 180,
    "gen_alu_test": 300,
    "gen_alu_generated": 300,
}
SPECIAL_CASE_MODES = {
    "ray3": "stdout_and_file",
    "3d": "smoke",
    "timesoftfloat": "timing_shape",
    "gen_alu_test": "generated_alu",
    "gen_alu_generated": "generated_alu_output",
}
DISPATCH_CALL_RE = re.compile(r"\bbl\s+_?_*arm_lite_(?:cond_dispatch|dispatch_return|switch_dispatch)\b")
FALLBACK_BRANCH_RE = re.compile(r"^\s*(?:b(?:\.[a-z]+)?|tbz|tbnz|cbz|cbnz)\s")
UNRESOLVED_BLOCKADDR_RE = re.compile(r"^\s*\.quad\s+1\s*$")
MOVLITE_SOFT_HELPER_RE = re.compile(r"@([A-Za-z0-9_]*movlite_soft_[A-Za-z0-9_]+)\b")
SOFTFLOAT_HELPER_IR_RE = re.compile(
    r"@(" + SOFTFLOAT_HELPER_SYMBOL_RE.pattern.strip("^$") + r")\b"
)
DISPATCH_FALLBACK_RE = re.compile(
    r"(^\s*bl\s+_?_*arm_lite_(?:cond_dispatch|dispatch_return|switch_dispatch)\b[^\n]*\n)"
    r"^\s*(?:b(?:\.[a-z]+)?|tbz|tbnz|cbz|cbnz)\s[^\n]*\n",
    re.MULTILINE,
)


def get_llvm_bin() -> str:
    """从环境变量或 CMakeCache 推导 LLVM bin 目录。"""
    env_bin = os.environ.get("LLVM_BIN", "").strip()
    if env_bin and os.path.isdir(env_bin):
        return env_bin.rstrip("/")
    cache = os.path.join(REPO_ROOT, "build", "CMakeCache.txt")
    if os.path.isfile(cache):
        with open(cache, encoding="utf-8") as f:
            for line in f:
                m = re.match(r"LLVM_DIR:.*=(.+)", line)
                if m:
                    llvm_dir = m.group(1).strip()
                    # LLVM_DIR = .../build-llvm/lib/cmake/llvm -> bin = .../build-llvm/bin
                    base = os.path.dirname(llvm_dir)  # .../lib/cmake
                    base = os.path.dirname(base)      # .../lib
                    base = os.path.dirname(base)      # .../build-llvm
                    bin_dir = os.path.join(base, "bin")
                    if os.path.isdir(bin_dir):
                        return bin_dir
    return ""


def get_build_dir() -> str:
    d = os.environ.get("BUILD", os.path.join(REPO_ROOT, "build")).strip()
    return d.rstrip("/") if d else os.path.join(REPO_ROOT, "build")


def get_target_args() -> list[str]:
    """若设置了 TARGET 环境变量，返回 [-target, TARGET]，否则 []。"""
    t = os.environ.get("TARGET", "").strip()
    return ["-target", t] if t else []


def is_arm64_target(target: str | None = None) -> bool:
    t = (target if target is not None else os.environ.get("TARGET", "")).strip().lower()
    return "arm64" in t or "aarch64" in t


def default_cases_for_target(target: str | None = None) -> list[str]:
    if is_arm64_target(target):
        return list(ARM64_DEFAULT_CASES)
    return list(DEFAULT_CASES)


def all_arm64_cases() -> list[str]:
    return list(ARM64_DEFAULT_CASES) + list(ARM64_FP_V2_CASES)


def get_legacy_cflags() -> list[str]:
    return [
        "-std=gnu89",
        "-Wno-implicit-int",
        "-Wno-implicit-function-declaration",
        "-ffp-contract=off",
    ]


def special_case_mode(case: str) -> str | None:
    return SPECIAL_CASE_MODES.get(case)


def prepare_case_source(case: str, c_file: str, tmp: str) -> str:
    if case != "ray":
        return c_file
    patched = os.path.join(tmp, "ray_compat.c")
    with open(c_file, encoding="utf-8") as src:
        text = src.read()
    text = text.replace("int main(int argc, char *argv){",
                        "int main(int argc, char **argv){")
    with open(patched, "w", encoding="utf-8") as dst:
        dst.write(text)
    return patched


def expected_failure_reason(case: str, target: str | None = None) -> str | None:
    if is_arm64_target(target):
        return ARM64_EXPECTED_FAILURES.get(case)
    return None


def run_timeout_for_case(case: str) -> int:
    return CASE_RUN_TIMEOUTS.get(case, 30)


def get_mov_pass_name() -> str:
    explicit = os.environ.get("MOV_PASS", "").strip()
    if explicit:
        return explicit
    target = os.environ.get("TARGET", "").strip().lower()
    if "arm64" in target or "aarch64" in target:
        return "aarch64-movlite-prepare"
    return "mov-only"


def use_aarch64_movlite_llc() -> bool:
    target = os.environ.get("TARGET", "").strip().lower()
    return "arm64" in target or "aarch64" in target


def get_movlite_link_target() -> str:
    return os.environ.get("MOVLITE_LINK_TARGET", "arm64-apple-macosx").strip()


def need_x86_64_runtime(target: str, stubs_path: str) -> bool:
    """当 TARGET 为 x86_64 但 build 的 runtime 为 arm64 时，需单独编译 x86_64 runtime。"""
    if "x86_64" not in (target or ""):
        return False
    try:
        r = subprocess.run(
            ["lipo", "-info", stubs_path],
            capture_output=True,
            text=True,
            timeout=5,
        )
        if r.returncode != 0:
            return True  # 无法检测则保守地认为需要
        return "x86_64" not in (r.stdout or "")
    except FileNotFoundError:
        return False


def build_x86_64_runtime(build_dir: str, output_dir: str) -> str | None:
    """在 output_dir 下用 -arch x86_64 编译 runtime，返回 libmov_runtime_stubs.a 路径，失败返回 None。"""
    src_runtime = os.path.join(REPO_ROOT, "src", "runtime", "mov_stubs.c")
    src_state = os.path.join(REPO_ROOT, "src", "runtime", "mov_state.c")
    if not os.path.isfile(src_runtime) or not os.path.isfile(src_state):
        return None
    rt_dir = os.path.join(output_dir, "_x86_64_runtime")
    os.makedirs(rt_dir, exist_ok=True)
    obj = os.path.join(rt_dir, "mov_stubs.c.o")
    obj_state = os.path.join(rt_dir, "mov_state.c.o")
    lib = os.path.join(rt_dir, "libmov_runtime_stubs.a")
    clang_cmds = [
        ["clang", "-arch", "x86_64", "-c", src_runtime, "-o", obj],
        ["clang", "-arch", "x86_64", "-c", src_state, "-o", obj_state],
    ]
    if sys.platform == "darwin":
        try:
            r = subprocess.run(
                ["xcrun", "--show-sdk-path"],
                capture_output=True,
                text=True,
                timeout=5,
            )
            if r.returncode == 0 and r.stdout.strip():
                for clang_cmd in clang_cmds:
                    clang_cmd.extend(["-isysroot", r.stdout.strip()])
        except (FileNotFoundError, subprocess.TimeoutExpired):
            pass
    for clang_cmd in clang_cmds:
        ok, _, _ = run_cmd(clang_cmd, cwd=rt_dir)
        if not ok:
            return None
    ok, _, _ = run_cmd(["ar", "rcs", lib, obj_state, obj], cwd=rt_dir)
    return lib if ok and os.path.isfile(lib) else None


def need_arm_runtime(target: str, stubs_path: str) -> bool:
    """当 TARGET 为 arm64/arm32 但 build 的 runtime 架构不匹配时，需单独编译。"""
    if not target or "arm" not in target.lower():
        return False
    try:
        r = subprocess.run(
            ["lipo", "-info", stubs_path],
            capture_output=True,
            text=True,
            timeout=5,
        )
        if r.returncode != 0:
            return True
        out = (r.stdout or "").lower()
        if "arm64" in target.lower() or "aarch64" in target.lower():
            return "arm64" not in out and "aarch64" not in out
        if "arm" in target.lower() and "64" not in target.lower():
            return "armv7" not in out and "armv6" not in out
    except FileNotFoundError:
        return False
    return False


def build_arm_runtime(output_dir: str, arch: str, target_triple: str) -> str | None:
    """为指定 ARM 架构交叉编译 runtime。arch: arm64 或 arm32。"""
    src_c = os.path.join(REPO_ROOT, "src", "runtime", "mov_stubs.c")
    src_state = os.path.join(REPO_ROOT, "src", "runtime", "mov_state.c")
    if arch == "arm64":
        src_asm = os.path.join(REPO_ROOT, "src", "runtime", "arm64_lite_runtime.S")
    else:
        src_asm = os.path.join(REPO_ROOT, "src", "runtime", "arm32_lite_runtime.S")
    if not os.path.isfile(src_c) or not os.path.isfile(src_state):
        return None
    rt_dir = os.path.join(output_dir, f"_arm_{arch}_runtime")
    os.makedirs(rt_dir, exist_ok=True)
    obj_c = os.path.join(rt_dir, "mov_stubs.o")
    obj_state = os.path.join(rt_dir, "mov_state.o")
    obj_asm = os.path.join(rt_dir, "arm_lite.o")
    lib = os.path.join(rt_dir, "libmov_runtime_stubs.a")
    clang_cmds = [
        ["clang", "-target", target_triple, "-c", src_c, "-o", obj_c],
        ["clang", "-target", target_triple, "-c", src_state, "-o", obj_state],
    ]
    if sys.platform == "darwin":
        try:
            r = subprocess.run(
                ["xcrun", "--show-sdk-path"],
                capture_output=True,
                text=True,
                timeout=5,
            )
            if r.returncode == 0 and r.stdout.strip():
                for clang_cmd in clang_cmds:
                    clang_cmd.extend(["-isysroot", r.stdout.strip()])
        except (FileNotFoundError, subprocess.TimeoutExpired):
            pass
    for clang_cmd in clang_cmds:
        ok, _, _ = run_cmd(clang_cmd, cwd=rt_dir)
        if not ok:
            return None
    objs = [obj_state, obj_c]
    if os.path.isfile(src_asm):
        asm_cmd = ["clang", "-target", target_triple, "-c", src_asm, "-o", obj_asm]
        if sys.platform == "darwin":
            try:
                r = subprocess.run(
                    ["xcrun", "--show-sdk-path"],
                    capture_output=True,
                    text=True,
                    timeout=5,
                )
                if r.returncode == 0 and r.stdout.strip():
                    asm_cmd.extend(["-isysroot", r.stdout.strip()])
            except (FileNotFoundError, subprocess.TimeoutExpired):
                pass
        ok, _, _ = run_cmd(asm_cmd, cwd=rt_dir)
        if ok:
            objs.append(obj_asm)
    ok, _, _ = run_cmd(["ar", "rcs", lib] + objs, cwd=rt_dir)
    return lib if ok and os.path.isfile(lib) else None


def get_run_mov_cmd(bin_mov: str) -> list[str]:
    """返回运行 mov 可执行文件的命令；若需用 Rosetta 跑 x86_64 则加上 arch -x86_64。"""
    target = os.environ.get("TARGET", "").strip()
    if "x86_64" in target and sys.platform == "darwin":
        try:
            m = subprocess.run(
                ["uname", "-m"],
                capture_output=True,
                text=True,
                timeout=5,
            )
            if (m.stdout or "").strip().lower() in ("arm64", "aarch64"):
                return ["arch", "-x86_64", bin_mov]
        except (FileNotFoundError, subprocess.TimeoutExpired):
            pass
    return [bin_mov]


def get_clang_include_args() -> list[str]:
    """返回 clang 编译 C 时需要的额外参数（如 macOS SDK），以便找到 stdio.h 等。"""
    if sys.platform == "darwin":
        try:
            r = subprocess.run(
                ["xcrun", "--show-sdk-path"],
                capture_output=True,
                text=True,
                timeout=5,
            )
            if r.returncode == 0 and r.stdout.strip():
                return ["-isysroot", r.stdout.strip()]
        except (FileNotFoundError, subprocess.TimeoutExpired):
            pass
    return []


def get_movfuscator_validation() -> str:
    base = os.environ.get("MOVFUSCATOR", "").strip()
    if base:
        return os.path.join(base, "validation")
    return BUILTIN_VALIDATION_DIR


def run_cmd(
    cmd: list[str],
    cwd: str | None = None,
    timeout: int = 60,
) -> tuple[bool, str, str]:
    """返回 (returncode==0, stdout, stderr)。"""
    try:
        r = subprocess.run(
            cmd,
            cwd=cwd,
            capture_output=True,
            text=True,
            timeout=timeout,
        )
        return r.returncode == 0, (r.stdout or ""), (r.stderr or "")
    except subprocess.TimeoutExpired:
        return False, "", "timeout"
    except FileNotFoundError:
        return False, "", f"command not found: {cmd[0]}"
    except Exception as e:
        return False, "", str(e)


def run_cmd_code(
    cmd: list[str],
    cwd: str | None = None,
    timeout: int = 60,
) -> tuple[int, str, str]:
    """返回 (returncode, stdout, stderr)。"""
    try:
        r = subprocess.run(
            cmd,
            cwd=cwd,
            capture_output=True,
            text=True,
            timeout=timeout,
        )
        return r.returncode, (r.stdout or ""), (r.stderr or "")
    except subprocess.TimeoutExpired:
        return 124, "", "timeout"
    except FileNotFoundError:
        return 127, "", f"command not found: {cmd[0]}"
    except Exception as e:
        return 1, "", str(e)


def case_link_flags(case: str) -> list[str]:
    if case == "3d":
        return ["-lncurses"]
    return []


def output_has_timesoftfloat_shape(stdout: str) -> tuple[bool, str]:
    required = ["ops/s: float32_add"]
    missing = [needle for needle in required if needle not in stdout]
    if missing:
        return False, "missing timesoftfloat output lines: " + ", ".join(missing)
    return True, "ok"


def case_run_args(case: str) -> list[str]:
    if case == "timesoftfloat":
        explicit = os.environ.get("TIMESOFTFLOAT_ARGS", "").strip()
        return explicit.split() if explicit else ["float32_add"]
    return []


def strip_dispatch_fallback_branches(asm_path: str) -> None:
    """删除紧跟 ARM-Lite dispatch call 后的 native fallback branch。"""
    with open(asm_path, encoding="utf-8") as src:
        text = src.read()
    with open(asm_path, "w", encoding="utf-8") as f:
        f.write(DISPATCH_FALLBACK_RE.sub(r"\1", text))


def check_movlite_asm(asm_path: str) -> tuple[bool, str]:
    with open(asm_path, encoding="utf-8") as f:
        text = f.read()
    cleaned = DISPATCH_FALLBACK_RE.sub(r"\1", text)
    if cleaned != text:
        with open(asm_path, "w", encoding="utf-8") as f:
            f.write(cleaned)
    lines = cleaned.splitlines()
    after_dispatch = False
    in_block_table = False
    for lineno, line in enumerate(lines, start=1):
        stripped = line.strip()
        if "arm_lite_block_table_" in stripped and stripped.endswith(":"):
            in_block_table = True
        elif stripped.endswith(":") and "arm_lite_block_table_" not in stripped:
            in_block_table = False
        if in_block_table and UNRESOLVED_BLOCKADDR_RE.match(stripped):
            return False, f"{asm_path}:{lineno}: block table contains unresolved .quad 1"
        if after_dispatch and stripped and not stripped.startswith(";"):
            if FALLBACK_BRANCH_RE.match(line):
                return False, f"{asm_path}:{lineno}: native branch remains after dispatch call"
            after_dispatch = False
        if DISPATCH_CALL_RE.search(line):
            return False, f"{asm_path}:{lineno}: dispatch helper call remains"
            after_dispatch = True
    if CORE_BEGIN in cleaned and CORE_END in cleaned:
        mode = os.environ.get("MOVLITE_VERIFY_MODE", "strict").strip() or "strict"
        return check_movlite_asm_path(asm_path, mode=mode)
    return True, "ok"


def check_no_movlite_soft_helpers_from_ir(text: str, path: str) -> tuple[bool, str]:
    helpers = sorted(set(MOVLITE_SOFT_HELPER_RE.findall(text)))
    if helpers:
        return False, f"{path}: movlite_soft helper remains in prepared IR: {', '.join(helpers)}"
    return True, "ok"


def check_no_movlite_soft_helpers(ir_path: str) -> tuple[bool, str]:
    with open(ir_path, encoding="utf-8") as f:
        return check_no_movlite_soft_helpers_from_ir(f.read(), ir_path)


def check_no_softfloat_helpers_from_ir(text: str, path: str) -> tuple[bool, str]:
    helpers = sorted(set(SOFTFLOAT_HELPER_IR_RE.findall(text)))
    if helpers:
        return False, f"{path}: SoftFloat function remains in prepared IR: {', '.join(helpers)}"
    return True, "ok"


def check_no_softfloat_helpers(ir_path: str) -> tuple[bool, str]:
    with open(ir_path, encoding="utf-8") as f:
        return check_no_softfloat_helpers_from_ir(f.read(), ir_path)


def test_one(
    case: str,
    validation_dir: str,
    llvm_bin: str,
    build_dir: str,
    output_dir: str | None = None,
) -> tuple[bool, str]:
    """对单个用例执行：编译 C -> IR -> mov-only pass -> 链接 -> 运行，并与参考运行对比。
    若 output_dir 非空，则使用 output_dir/<case>/ 作为工作目录并保留所有产物。"""
    c_file = os.path.join(validation_dir, f"{case}.c")
    if not os.path.isfile(c_file):
        return False, f"no such file: {c_file}"

    clang = os.path.join(llvm_bin, "clang")
    opt = os.path.join(llvm_bin, "opt")
    llc = os.path.join(llvm_bin, "llc")
    plugin = os.path.join(build_dir, "pass", "MovOnlyPass.so")
    stubs = os.path.join(build_dir, "runtime", "libmov_runtime_stubs.a")

    required = [clang, opt, plugin, stubs]
    if use_aarch64_movlite_llc():
        required.append(llc)
    for p in required:
        if not os.path.isfile(p):
            return False, f"missing: {p}"

    extra_cflags = get_clang_include_args()
    target_args = get_target_args()
    target = os.environ.get("TARGET", "").strip()
    default_stubs = os.path.join(build_dir, "runtime", "libmov_runtime_stubs.a")
    need_x64_rt = target_args and need_x86_64_runtime(target, default_stubs)
    need_arm_rt = target_args and need_arm_runtime(target, default_stubs)

    def maybe_build_alt_runtime(tmp_dir: str) -> str:
        s = stubs
        if need_x64_rt:
            alt = build_x86_64_runtime(build_dir, tmp_dir)
            if alt:
                s = alt
        elif need_arm_rt and target:
            arch = "arm64" if "64" in target or "aarch64" in target.lower() else "arm32"
            alt = build_arm_runtime(tmp_dir, arch, target)
            if alt:
                s = alt
        return s

    if output_dir:
        tmp = os.path.join(output_dir, case)
        os.makedirs(tmp, exist_ok=True)
        stubs = maybe_build_alt_runtime(tmp)
        return _run_test_in_dir(case, c_file, tmp, clang, opt, llc, plugin, stubs, extra_cflags, target_args)

    with tempfile.TemporaryDirectory(prefix="llvm_mov_test_") as tmp:
        stubs = maybe_build_alt_runtime(tmp)
        return _run_test_in_dir(case, c_file, tmp, clang, opt, llc, plugin, stubs, extra_cflags, target_args)


def _run_test_in_dir(
    case: str,
    c_file: str,
    tmp: str,
    clang: str,
    opt: str,
    llc: str,
    plugin: str,
    stubs: str,
    extra_cflags: list[str],
    target_args: list[str],
) -> tuple[bool, str]:
    c_file = prepare_case_source(case, c_file, tmp)
    if special_case_mode(case) == "generated_alu":
        generated_dir = os.path.join(tmp, "generated_alu")
        os.makedirs(generated_dir, exist_ok=True)
        gen_bin = os.path.join(tmp, "gen_alu_generator")
        generated_c = os.path.join(generated_dir, "generated_alu.c")
        legacy_cflags = get_legacy_cflags()
        ok, out, err = run_cmd(
            [clang, "-O0", c_file, "-o", gen_bin]
            + target_args + legacy_cflags + extra_cflags,
            cwd=tmp,
        )
        if not ok:
            return False, f"gen_alu_test generator compile failed: {out}{err}"
        code, generated, gen_err = run_cmd_code([gen_bin], cwd=tmp, timeout=60)
        if code != 0:
            return False, f"gen_alu_test generator failed: {gen_err}"
        with open(generated_c, "w", encoding="utf-8") as f:
            f.write(generated)
        ok, msg = _run_test_in_dir(
            "gen_alu_generated", generated_c, generated_dir, clang, opt, llc,
            plugin, stubs, extra_cflags, target_args)
        if not ok:
            return ok, msg
        out_mov = os.path.join(generated_dir, "out_mov.txt")
        with open(out_mov, encoding="utf-8") as f:
            mov_out = f.read()
        if "FAIL" in mov_out:
            return False, "generated ALU output contains FAIL"
        return True, "ok"

    ir = os.path.join(tmp, f"{case}.ll")
    ir_mov = os.path.join(tmp, f"{case}_mov.ll")
    asm_mov = os.path.join(tmp, f"{case}_mov.s")
    bin_mov = os.path.join(tmp, f"{case}_mov")
    bin_ref = os.path.join(tmp, f"{case}_ref")
    out_mov = os.path.join(tmp, "out_mov.txt")
    out_ref = os.path.join(tmp, "out_ref.txt")
    legacy_cflags = get_legacy_cflags()
    link_flags = case_link_flags(case)
    compile_timeout = run_timeout_for_case(case)

    # 1) clang -S -emit-llvm -o case.ll case.c
    ok, out, err = run_cmd(
        [clang, "-O0", "-S", "-emit-llvm", "-o", ir, c_file]
        + target_args + legacy_cflags + extra_cflags,
        cwd=tmp,
        timeout=compile_timeout,
    )
    if not ok:
        return False, f"clang emit-llvm failed: {out}{err}"

    # 2) opt -load-pass-plugin MovOnlyPass.so -passes=<mov pass> -S -o case_mov.ll case.ll
    pass_name = get_mov_pass_name()
    ok, out, err = run_cmd(
        [opt, "-load-pass-plugin", plugin, f"-passes={pass_name}", "-S", "-o", ir_mov, ir],
        cwd=tmp,
        timeout=compile_timeout,
    )
    if not ok:
        return False, f"opt {pass_name} failed: {out}{err}"
    if use_aarch64_movlite_llc():
        ok_check, check_msg = check_no_movlite_soft_helpers(ir_mov)
        if not ok_check:
            return False, check_msg
        ok_check, check_msg = check_no_softfloat_helpers(ir_mov)
        if not ok_check:
            return False, check_msg

    # 3) arm64 v1: llc 走 AArch64MovLite target 输出 .s，再由系统 ABI 链接；其它目标保留 IR 直链路径。
    if use_aarch64_movlite_llc():
        ok, out, err = run_cmd(
            [
                llc,
                "-march=aarch64movlite",
                "-mtriple=aarch64movlite-apple-macosx",
                ir_mov,
                "-o",
                asm_mov,
            ],
            cwd=tmp,
            timeout=compile_timeout,
        )
        if not ok:
            return False, f"llc aarch64movlite failed: {out}{err}"
        strip_dispatch_fallback_branches(asm_mov)
        ok_check, check_msg = check_movlite_asm(asm_mov)
        if not ok_check:
            return False, f"movlite asm check failed: {check_msg}"
        ok, out, err = run_cmd(
            [clang, "-target", get_movlite_link_target(), asm_mov, stubs, "-o", bin_mov]
            + link_flags + extra_cflags,
            cwd=tmp,
            timeout=compile_timeout,
        )
        if not ok:
            return False, f"clang asm link failed: {out}{err}"
        ok_check, check_msg = check_no_mov_helper_symbols(bin_mov, llvm_bin=os.path.dirname(clang))
        if not ok_check:
            return False, f"movlite binary check failed: {check_msg}"
        ok_check, check_msg = check_no_softfloat_helper_symbols(
            bin_mov,
            llvm_bin=os.path.dirname(clang),
        )
        if not ok_check:
            return False, f"movlite binary check failed: {check_msg}"
    else:
        ok, out, err = run_cmd(
            [clang, ir_mov, stubs, "-o", bin_mov, "-O0"]
            + target_args + link_flags + extra_cflags,
            cwd=tmp,
            timeout=compile_timeout,
        )
        if not ok:
            return False, f"clang link failed: {out}{err}"

    # 4) 运行 mov 版并捕获 stdout（x86_64 在 ARM Mac 上用 arch -x86_64）
    run_timeout = run_timeout_for_case(case)
    mov_code, mov_stdout, mov_stderr = run_cmd_code(
        get_run_mov_cmd(bin_mov) + case_run_args(case),
        cwd=tmp,
        timeout=run_timeout,
    )
    with open(out_mov, "w", encoding="utf-8") as f:
        f.write(mov_stdout)

    mode = special_case_mode(case)
    if mode == "smoke":
        if mov_code not in (0, 124):
            return False, (
                f"smoke run failed: exit={mov_code}\n"
                f"--- stderr\n{mov_stderr}"
            )
        return True, "ok"
    if mode == "timing_shape":
        if mov_code != 0:
            return False, (
                f"timesoftfloat failed: exit={mov_code}\n"
                f"--- stderr\n{mov_stderr}"
            )
        return output_has_timesoftfloat_shape(mov_stdout)
    if mode == "generated_alu_output":
        if mov_code != 0:
            return False, (
                f"generated ALU failed: exit={mov_code}\n"
                f"--- stderr\n{mov_stderr}"
            )
        if "FAIL" in mov_stdout:
            return False, "generated ALU output contains FAIL"
        return True, "ok"
    mov_image = None
    if mode == "stdout_and_file":
        candidate = os.path.join(tmp, "image.ppm")
        if os.path.exists(candidate):
            mov_image = os.path.join(tmp, "image_mov.ppm")
            os.replace(candidate, mov_image)

    # 5) 参考：正常编译运行
    ok_ref, _, err_ref = run_cmd(
        [clang, "-O0", c_file, "-o", bin_ref]
        + target_args + legacy_cflags + link_flags + extra_cflags,
        cwd=tmp,
        timeout=compile_timeout,
    )
    if not ok_ref:
        return False, f"reference clang failed: {err_ref}"
    ref_code, ref_stdout, ref_stderr = run_cmd_code(
        get_run_mov_cmd(bin_ref) + case_run_args(case),
        cwd=tmp,
        timeout=run_timeout,
    )
    with open(out_ref, "w", encoding="utf-8") as f:
        f.write(ref_stdout)

    # 6) 对比：stdout 与 exit code 都是硬验收；stderr 暂不比较。
    with open(out_mov, encoding="utf-8") as f:
        mov_out = f.read()
    with open(out_ref, encoding="utf-8") as f:
        ref_out = f.read()
    if mov_code != ref_code:
        return False, (
            f"exit code diff: mov={mov_code} ref={ref_code}\n"
            f"--- mov stderr\n{mov_stderr}\n--- ref stderr\n{ref_stderr}"
        )
    if mov_out != ref_out:
        return False, f"output diff:\n--- mov\n{mov_out}\n--- ref\n{ref_out}"
    if mode == "stdout_and_file":
        ref_image_path = os.path.join(tmp, "image.ppm")
        if not mov_image or not os.path.exists(ref_image_path):
            return False, "ray3 image.ppm missing from mov or reference run"
        with open(ref_image_path, "rb") as f:
            ref_image = f.read()
        with open(mov_image, "rb") as f:
            mov_image_bytes = f.read()
        if mov_image_bytes != ref_image:
            return False, "ray3 image.ppm diff"
    return True, "ok"


def parse_args() -> tuple[str | None, list[str]]:
    """解析 -o/--output-dir 与用例名，返回 (output_dir 或 None, 用例列表)。"""
    args = sys.argv[1:]
    output_dir = None
    use_all_arm64 = False
    rest = []
    i = 0
    while i < len(args):
        if args[i] in ("-o", "--output-dir"):
            if i + 1 >= len(args):
                print("错误: -o/--output-dir 需要指定目录", file=sys.stderr)
                sys.exit(1)
            output_dir = os.path.abspath(args[i + 1])
            i += 2
            continue
        if args[i] == "--all-arm64":
            use_all_arm64 = True
            i += 1
            continue
        if args[i].startswith("-"):
            print(f"未知选项: {args[i]}", file=sys.stderr)
            sys.exit(1)
        rest.append(args[i])
        i += 1
    if use_all_arm64 and rest:
        print("错误: --all-arm64 不能与显式用例名同时使用", file=sys.stderr)
        sys.exit(1)
    if use_all_arm64:
        return output_dir, all_arm64_cases()
    return output_dir, rest if rest else default_cases_for_target()


def main() -> int:
    output_dir, cases = parse_args()

    llvm_bin = get_llvm_bin()
    if not llvm_bin:
        print("LLVM_BIN 未设置且无法从 build/CMakeCache.txt 推导，请设置 LLVM_BIN", file=sys.stderr)
        print("例: LLVM_BIN=/path/to/llvm-project-21.1.8/build-llvm/bin", file=sys.stderr)
        return 1

    build_dir = get_build_dir()
    validation_dir = get_movfuscator_validation()
    if not os.path.isdir(validation_dir):
        print(f"movfuscator validation 目录不存在: {validation_dir}", file=sys.stderr)
        print("请确认内置 tests/cases/movfuscator_validation 存在，或设置 MOVFUSCATOR 指向外部 movfuscator 根目录", file=sys.stderr)
        return 1

    passed = []
    xfailed = []
    failed = []
    for case in cases:
        ok, msg = test_one(case, validation_dir, llvm_bin, build_dir, output_dir=output_dir)
        if ok:
            print(f"  PASS  {case}")
            passed.append(case)
        elif (reason := expected_failure_reason(case)) and reason in msg:
            print(f"  XFAIL {case}: {reason}")
            xfailed.append(case)
        else:
            print(f"  FAIL  {case}: {msg}")
            failed.append(case)

    if output_dir:
        print(f"\n编译产物目录: {os.path.abspath(output_dir)}")
        print("  每个用例子目录内含: <用例>.ll（原始 IR）、<用例>_mov.ll（mov-only 后）、<用例>_mov（可执行文件）等")

    if failed:
        print(f"\n失败: {len(failed)}/{len(cases)} — {failed}")
        return 1
    if xfailed:
        print(f"\n通过: {len(passed)} 个用例；预期失败: {len(xfailed)} 个 — {xfailed}")
    else:
        print(f"\n全部通过: {len(passed)} 个用例")
    return 0


if __name__ == "__main__":
    sys.exit(main())
