import importlib.util
import os
import subprocess
import sys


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

    assert runner.default_cases_for_target("arm64-apple-macosx") == [
        "hello",
        "prime",
        "arithmetic",
        "crc32",
        "hanoi",
    ]
    assert runner.default_cases_for_target("x86_64-apple-macosx") == ["hello"]


def test_arm64_validation_runner_defaults_pass_with_crc32_xfail():
    repo = os.path.dirname(os.path.dirname(__file__))
    env = os.environ.copy()
    env["MOVFUSCATOR"] = os.path.join(repo, "movfuscator")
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
        timeout=180,
    )

    assert result.returncode == 0, result.stdout + result.stderr
    assert "PASS  hello" in result.stdout
    assert "PASS  prime" in result.stdout
    assert "PASS  arithmetic" in result.stdout
    assert "XFAIL crc32" in result.stdout
    assert "PASS  hanoi" in result.stdout
