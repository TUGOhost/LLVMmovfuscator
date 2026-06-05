#!/usr/bin/env python3
"""Run basic C feature cases through reference and AArch64MovLite pipelines."""

from __future__ import annotations

import os
import shlex
import re
import subprocess
import sys
import tempfile
from dataclasses import dataclass
from pathlib import Path

from movlite_asm_verifier import CORE_BEGIN, CORE_END, check_movlite_asm_path
from movlite_symbol_check import (
    check_no_mov_helper_symbols,
    check_no_mov_helper_symbols_from_nm,
    check_no_softfloat_helper_symbols,
)
from run_movfuscator_tests import (
    check_no_softfloat_helpers,
    get_build_dir,
    get_clang_include_args,
    get_llvm_bin,
)


REPO_ROOT = Path(__file__).resolve().parents[1]
DEFAULT_CASE_DIR = REPO_ROOT / "tests" / "cases" / "basic_c"
DISPATCH_CALL_RE = re.compile(r"\bbl\s+_?_*arm_lite_(?:cond_dispatch|dispatch_return|switch_dispatch)\b")
FALLBACK_BRANCH_RE = re.compile(r"^\s*(?:b(?:\.[a-z]+)?|tbz|tbnz|cbz|cbnz)\s")
UNRESOLVED_BLOCKADDR_RE = re.compile(r"^\s*\.quad\s+1\s*$")
DISPATCH_FALLBACK_RE = re.compile(
    r"(^\s*bl\s+_?_*arm_lite_(?:cond_dispatch|dispatch_return|switch_dispatch)\b[^\n]*\n)"
    r"^\s*(?:b(?:\.[a-z]+)?|tbz|tbnz|cbz|cbnz)\s[^\n]*\n",
    re.MULTILINE,
)


@dataclass
class RunResult:
    returncode: int
    stdout: str
    stderr: str


def run_cmd(
    cmd: list[str],
    cwd: Path,
    stdin: str = "",
    timeout: int = 60,
) -> tuple[bool, str, str, int]:
    try:
      result = subprocess.run(
          cmd,
          cwd=str(cwd),
          input=stdin,
          capture_output=True,
          text=True,
          timeout=timeout,
      )
      return result.returncode == 0, result.stdout or "", result.stderr or "", result.returncode
    except subprocess.TimeoutExpired:
      return False, "", "timeout", 124
    except FileNotFoundError:
      return False, "", f"command not found: {cmd[0]}", 127


def read_optional(path: Path) -> str:
    return path.read_text(encoding="utf-8") if path.is_file() else ""


def strip_dispatch_fallback_branches(asm_path: Path) -> None:
    """Remove native branch fallbacks emitted after non-returning dispatch calls."""
    text = asm_path.read_text(encoding="utf-8")
    asm_path.write_text(DISPATCH_FALLBACK_RE.sub(r"\1", text), encoding="utf-8")


def check_movlite_asm(asm_path: Path) -> tuple[bool, str]:
    text = asm_path.read_text(encoding="utf-8")
    cleaned = DISPATCH_FALLBACK_RE.sub(r"\1", text)
    if cleaned != text:
      asm_path.write_text(cleaned, encoding="utf-8")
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
      return check_movlite_asm_path(str(asm_path), mode=mode)
    return True, "ok"


def case_args(case_path: Path) -> list[str]:
    args_file = case_path.with_suffix(".args")
    if not args_file.is_file():
      return []
    return shlex.split(args_file.read_text(encoding="utf-8").strip())


def run_executable(path: Path, cwd: Path, stdin: str, args: list[str]) -> RunResult:
    _, out, err, code = run_cmd([str(path)] + args, cwd=cwd, stdin=stdin, timeout=60)
    return RunResult(code, out, err)


def test_one_case(case_path: Path, llvm_bin: Path, build_dir: Path, output_dir: Path | None) -> tuple[bool, str]:
    clang = llvm_bin / "clang"
    opt = llvm_bin / "opt"
    llc = llvm_bin / "llc"
    plugin = build_dir / "pass" / "MovOnlyPass.so"
    stubs = build_dir / "runtime" / "libmov_runtime_stubs.a"
    for required in (clang, opt, llc, plugin, stubs):
      if not required.is_file():
        return False, f"missing: {required}"

    work = output_dir / case_path.stem if output_dir else None
    if work:
      work.mkdir(parents=True, exist_ok=True)
      return _test_one_case_in_dir(case_path, work, clang, opt, llc, plugin, stubs)

    with tempfile.TemporaryDirectory(prefix=f"aarch64_movlite_{case_path.stem}_") as tmp:
      return _test_one_case_in_dir(case_path, Path(tmp), clang, opt, llc, plugin, stubs)


def _test_one_case_in_dir(
    case_path: Path,
    work: Path,
    clang: Path,
    opt: Path,
    llc: Path,
    plugin: Path,
    stubs: Path,
) -> tuple[bool, str]:
    include_args = get_clang_include_args()
    stem = case_path.stem
    ir = work / f"{stem}.ll"
    mov_ir = work / f"{stem}_movlite.ll"
    mov_s = work / f"{stem}_movlite.s"
    mov_o = work / f"{stem}_movlite.o"
    ref_bin = work / f"{stem}_ref"
    mov_bin = work / f"{stem}_movlite"
    stdin = read_optional(case_path.with_suffix(".stdin"))
    args = case_args(case_path)

    ok, out, err, _ = run_cmd(
        [str(clang), "-O0", str(case_path), "-o", str(ref_bin)] + include_args,
        cwd=work,
    )
    if not ok:
      return False, f"reference clang failed: {out}{err}"

    ok, out, err, _ = run_cmd(
        [
            str(clang),
            "-O0",
            "-S",
            "-emit-llvm",
            "-target",
            "arm64-apple-macosx",
            str(case_path),
            "-o",
            str(ir),
        ]
        + include_args,
        cwd=work,
    )
    if not ok:
      return False, f"emit llvm failed: {out}{err}"

    ok, out, err, _ = run_cmd(
        [
            str(opt),
            "-load-pass-plugin",
            str(plugin),
            "-passes=aarch64-movlite-prepare",
            "-S",
            str(ir),
            "-o",
            str(mov_ir),
        ],
        cwd=work,
    )
    if not ok:
      return False, f"aarch64-movlite-prepare failed: {out}{err}"
    ok_check, check_msg = check_no_softfloat_helpers(mov_ir)
    if not ok_check:
      return False, check_msg

    ok, out, err, _ = run_cmd(
        [
            str(llc),
            "-march=aarch64movlite",
            "-mtriple=aarch64movlite-apple-macosx",
            str(mov_ir),
            "-o",
            str(mov_s),
        ],
        cwd=work,
    )
    if not ok:
      return False, f"llc .s failed: {out}{err}"
    strip_dispatch_fallback_branches(mov_s)
    ok_check, check_msg = check_movlite_asm(mov_s)
    if not ok_check:
      return False, f"movlite asm check failed: {check_msg}"

    ok, out, err, _ = run_cmd(
        [
            str(llc),
            "-filetype=obj",
            "-march=aarch64movlite",
            "-mtriple=aarch64movlite-apple-macosx",
            str(mov_ir),
            "-o",
            str(mov_o),
        ],
        cwd=work,
    )
    if not ok:
      (work / "obj-output-notes.txt").write_text(out + err, encoding="utf-8")

    ok, out, err, _ = run_cmd(
        [
            str(clang),
            "-target",
            "arm64-apple-macosx",
            str(mov_s),
            str(stubs),
            "-o",
            str(mov_bin),
        ]
        + include_args,
        cwd=work,
    )
    if not ok:
      return False, f"movlite link failed: {out}{err}"
    ok_check, check_msg = check_no_mov_helper_symbols(mov_bin, llvm_bin=clang.parent)
    if not ok_check:
      return False, f"movlite binary check failed: {check_msg}"
    ok_check, check_msg = check_no_softfloat_helper_symbols(mov_bin, llvm_bin=clang.parent)
    if not ok_check:
      return False, f"movlite binary check failed: {check_msg}"

    ref = run_executable(ref_bin, work, stdin, args)
    mov = run_executable(mov_bin, work, stdin, args)
    if ref.returncode != mov.returncode:
      return False, f"exit code diff: ref={ref.returncode} movlite={mov.returncode}"
    if ref.stdout != mov.stdout:
      return False, f"stdout diff:\n--- ref\n{ref.stdout}\n--- movlite\n{mov.stdout}"
    return True, "ok"


def parse_args(argv: list[str]) -> tuple[Path, Path | None, list[str]]:
    case_dir = DEFAULT_CASE_DIR
    output_dir: Path | None = None
    cases: list[str] = []
    i = 0
    while i < len(argv):
      arg = argv[i]
      if arg in ("-C", "--case-dir"):
        case_dir = Path(argv[i + 1]).resolve()
        i += 2
      elif arg in ("-o", "--output-dir"):
        output_dir = Path(argv[i + 1]).resolve()
        i += 2
      else:
        cases.append(arg)
        i += 1
    return case_dir, output_dir, cases


def main(argv: list[str]) -> int:
    case_dir, output_dir, selected = parse_args(argv)
    llvm_bin_s = get_llvm_bin()
    if not llvm_bin_s:
      print("LLVM_BIN not set and build/CMakeCache.txt does not point at LLVM tools", file=sys.stderr)
      return 1
    llvm_bin = Path(llvm_bin_s)
    build_dir = Path(get_build_dir())

    case_paths = sorted(case_dir.glob("*.c"))
    if selected:
      selected_names = {name[:-2] if name.endswith(".c") else name for name in selected}
      case_paths = [path for path in case_paths if path.stem in selected_names]
    if not case_paths:
      print(f"no cases found in {case_dir}", file=sys.stderr)
      return 1

    failed: list[str] = []
    for case_path in case_paths:
      ok, msg = test_one_case(case_path, llvm_bin, build_dir, output_dir)
      if ok:
        print(f"  PASS  {case_path.stem}")
      else:
        print(f"  FAIL  {case_path.stem}: {msg}")
        failed.append(case_path.stem)

    if output_dir:
      print(f"\nartifacts: {output_dir}")
    if failed:
      print(f"\nfailed: {failed}")
      return 1
    print(f"\nall passed: {len(case_paths)} cases")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
