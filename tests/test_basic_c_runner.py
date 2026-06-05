import os
import subprocess
import sys
import importlib.util


def load_runner_module(name):
    tests_dir = os.path.dirname(__file__)
    if tests_dir not in sys.path:
        sys.path.insert(0, tests_dir)
    spec = importlib.util.spec_from_file_location(name, os.path.join(tests_dir, f"{name}.py"))
    module = importlib.util.module_from_spec(spec)
    assert spec.loader is not None
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


def test_basic_c_runner_has_cases():
    case_dir = os.path.join(os.path.dirname(__file__), "cases", "basic_c")
    cases = sorted(name for name in os.listdir(case_dir) if name.endswith(".c"))
    assert cases == [
        "control_switch_recursion.c",
        "int_arith.c",
        "memory_io_heap.c",
        "pointer_order.c",
        "scalar_fp.c",
    ]


def test_basic_c_runner_passes_int_arith():
    env = os.environ.copy()
    repo = os.path.dirname(os.path.dirname(__file__))
    env.setdefault("LLVM_BIN", os.path.join(repo, "build-llvm", "bin"))
    result = subprocess.run(
        [
            sys.executable,
            os.path.join(os.path.dirname(__file__), "run_basic_c_tests.py"),
            "int_arith",
        ],
        cwd=repo,
        env=env,
        capture_output=True,
        text=True,
        timeout=60,
    )
    assert result.returncode == 0, result.stdout + result.stderr
    assert "PASS  int_arith" in result.stdout


def test_basic_c_runner_passes_scalar_fp_without_softfloat_symbols():
    env = os.environ.copy()
    repo = os.path.dirname(os.path.dirname(__file__))
    env.setdefault("LLVM_BIN", os.path.join(repo, "build-llvm", "bin"))
    result = subprocess.run(
        [
            sys.executable,
            os.path.join(os.path.dirname(__file__), "run_basic_c_tests.py"),
            "scalar_fp",
        ],
        cwd=repo,
        env=env,
        capture_output=True,
        text=True,
        timeout=120,
    )
    assert result.returncode == 0, result.stdout + result.stderr
    assert "PASS  scalar_fp" in result.stdout


def test_movlite_asm_check_rejects_dispatch_helper_calls(tmp_path):
    basic = load_runner_module("run_basic_c_tests")
    movf = load_runner_module("run_movfuscator_tests")
    asm = tmp_path / "helper_call.s"
    asm.write_text(
        "\t.section\t__TEXT,__text,regular,pure_instructions\n"
        "\tbl\t___arm_lite_cond_dispatch\n"
        "\tret\n",
        encoding="utf-8",
    )

    ok, msg = basic.check_movlite_asm(asm)
    assert not ok
    assert "dispatch helper call remains" in msg

    ok, msg = movf.check_movlite_asm(str(asm))
    assert not ok
    assert "dispatch helper call remains" in msg


def test_movlite_binary_check_rejects_linked_mov_helper_symbols():
    basic = load_runner_module("run_basic_c_tests")
    movf = load_runner_module("run_movfuscator_tests")
    nm_output = "\n".join(
        [
            "0000000100003f00 T ___mov_icmp_eq",
            "0000000100003f10 T ___dispatch_target",
            "0000000100003f20 T _main",
        ]
    )

    ok, msg = basic.check_no_mov_helper_symbols_from_nm(nm_output, "case_movlite")
    assert not ok
    assert "__mov_icmp_eq" in msg

    ok, msg = movf.check_no_mov_helper_symbols_from_nm(nm_output, "case_mov")
    assert not ok
    assert "__mov_icmp_eq" in msg


def test_softfloat_binary_check_rejects_linked_softfloat_symbols():
    symbols = load_runner_module("movlite_symbol_check")
    nm_output = "\n".join(
        [
            "0000000100003000 T _float32_add",
            "0000000100003020 T _float64_to_float32",
            "0000000100003040 T _float_raise",
            "0000000100003060 T _main",
        ]
    )

    ok, msg = symbols.check_no_softfloat_helper_symbols_from_nm(
        nm_output,
        "case_movlite",
    )

    assert not ok
    assert "float32_add" in msg
    assert "float64_to_float32" in msg
    assert "float_raise" in msg
