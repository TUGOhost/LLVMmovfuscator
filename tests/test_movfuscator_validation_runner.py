import importlib.util
import os
import subprocess
import sys

ARM64_BUILTIN_CASES = [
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


def load_runner_module():
    tests_dir = os.path.dirname(__file__)
    if tests_dir not in sys.path:
        sys.path.insert(0, tests_dir)
    spec = importlib.util.spec_from_file_location(
        "run_movfuscator_tests",
        os.path.join(tests_dir, "run_movfuscator_tests.py"),
    )
    module = importlib.util.module_from_spec(spec)
    assert spec.loader is not None
    sys.modules["run_movfuscator_tests"] = module
    spec.loader.exec_module(module)
    return module


def test_arm64_default_cases_include_validation_suite():
    runner = load_runner_module()

    assert runner.default_cases_for_target("arm64-apple-macosx") == ARM64_BUILTIN_CASES
    assert runner.default_cases_for_target("x86_64-apple-macosx") == ["hello"]


def test_default_validation_dir_uses_builtin_cases(monkeypatch):
    runner = load_runner_module()
    monkeypatch.delenv("MOVFUSCATOR", raising=False)

    validation_dir = runner.get_movfuscator_validation()

    assert validation_dir == os.path.join(
        os.path.dirname(__file__),
        "cases",
        "movfuscator_validation",
    )
    for case in ARM64_BUILTIN_CASES:
        assert os.path.isfile(os.path.join(validation_dir, f"{case}.c"))


def test_builtin_validation_dir_contains_fp_v2_cases(monkeypatch):
    runner = load_runner_module()
    monkeypatch.delenv("MOVFUSCATOR", raising=False)

    validation_dir = runner.get_movfuscator_validation()

    for case in ARM64_FP_V2_CASES:
        assert os.path.isfile(os.path.join(validation_dir, f"{case}.c"))


def test_all_arm64_option_expands_default_and_fp_v2_cases(monkeypatch):
    runner = load_runner_module()
    monkeypatch.setattr(
        sys,
        "argv",
        ["run_movfuscator_tests.py", "--all-arm64", "-o", "artifacts/movfuscator_validation"],
    )

    output_dir, cases = runner.parse_args()

    assert output_dir == os.path.abspath("artifacts/movfuscator_validation")
    assert cases == ARM64_BUILTIN_CASES + ARM64_FP_V2_CASES


def test_fp_v2_cases_and_legacy_flags_are_declared():
    runner = load_runner_module()

    assert runner.ARM64_FP_V2_CASES == ARM64_FP_V2_CASES
    assert (
        runner.expected_failure_reason("timesoftfloat", "arm64-apple-macosx")
        == "SoftFloat helper cannot be strictly inlined"
    )
    assert "-std=gnu89" in runner.get_legacy_cflags()
    assert "-Wno-implicit-int" in runner.get_legacy_cflags()
    assert "-Wno-implicit-function-declaration" in runner.get_legacy_cflags()
    assert "-ffp-contract=off" in runner.get_legacy_cflags()


def test_special_case_modes_are_explicit():
    runner = load_runner_module()

    assert runner.special_case_mode("float") is None
    assert runner.special_case_mode("ray3") == "stdout_and_file"
    assert runner.special_case_mode("3d") == "smoke"
    assert runner.special_case_mode("timesoftfloat") == "timing_shape"
    assert runner.special_case_mode("gen_alu_test") == "generated_alu"


def test_prepare_case_source_patches_ray_main_signature(tmp_path):
    runner = load_runner_module()
    src = tmp_path / "ray.c"
    src.write_text("int main(int argc, char *argv){ return argc; }\n", encoding="utf-8")

    prepared = runner.prepare_case_source("ray", str(src), str(tmp_path))

    assert prepared != str(src)
    assert "int main(int argc, char **argv)" in open(prepared, encoding="utf-8").read()


def test_prepared_ir_rejects_movlite_soft_helper_calls():
    runner = load_runner_module()

    ok, msg = runner.check_no_movlite_soft_helpers_from_ir(
        "declare i32 @movlite_soft_f32_add(i32, i32)\n"
        "%r = call i32 @movlite_soft_f32_add(i32 %a, i32 %b)\n",
        "case_mov.ll",
    )

    assert not ok
    assert "movlite_soft_f32_add" in msg


def test_prepared_ir_rejects_softfloat_primitive_calls_and_declarations():
    runner = load_runner_module()

    ok, msg = runner.check_no_softfloat_helpers_from_ir(
        "declare i32 @float32_add(i32, i32)\n"
        "declare i64 @float64_add(i64, i64)\n"
        "declare void @float_raise(i32)\n"
        "%r = call i32 @float32_add(i32 %a, i32 %b)\n",
        "case_mov.ll",
    )

    assert not ok
    assert "float32_add" in msg
    assert "float64_add" in msg
    assert "float_raise" in msg


def test_arm64_validation_runner_defaults_pass_with_crc32():
    repo = os.path.dirname(os.path.dirname(__file__))
    env = os.environ.copy()
    env.pop("MOVFUSCATOR", None)
    env["TARGET"] = "arm64-apple-macosx"
    env.setdefault("LLVM_BIN", os.path.join(repo, "build-llvm", "bin"))

    result = subprocess.run(
        [
            sys.executable,
            os.path.join(os.path.dirname(__file__), "run_movfuscator_tests.py"),
        ],
        cwd=repo,
        env=env,
        capture_output=True,
        text=True,
        timeout=300,
    )

    assert result.returncode == 0, result.stdout + result.stderr
    for case in ARM64_BUILTIN_CASES:
        assert f"PASS  {case}" in result.stdout
