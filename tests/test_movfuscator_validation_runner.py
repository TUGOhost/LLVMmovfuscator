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
