"""
基于 Unicorn 的示例测试：验证各架构模拟器可创建并执行最小代码。

运行方式：
  python3 tests/test_example_unicorn.py
  或
  python3 -m pytest tests/test_example_unicorn.py -v
"""

from __future__ import annotations

import sys
import os

# 保证可从仓库根或 tests 目录运行
TESTS_DIR = os.path.dirname(os.path.abspath(__file__))
REPO_ROOT = os.path.dirname(TESTS_DIR)
if TESTS_DIR not in sys.path:
    sys.path.insert(0, TESTS_DIR)
if REPO_ROOT not in sys.path:
    sys.path.insert(0, REPO_ROOT)

try:
    from unicorn import Uc
except ImportError:
    Uc = None


def test_create_emulators():
    """各架构均可成功创建模拟器。"""
    from unicorn_runner import create_emulator, supported_architectures

    for arch in supported_architectures():
        mu = create_emulator(arch)
        assert mu is not None
        assert isinstance(mu, Uc)


def test_x86_64_minimal_run():
    """x86_64: 映射内存并执行一条 mov，检查结果。"""
    from unicorn_runner import create_emulator
    import unicorn.x86_const as x86

    mu = create_emulator("x86_64")
    base = 0x400000
    size = 0x10000
    mu.mem_map(base, size)

    # mov eax, 42  (x86/x86_64)
    code = bytes([0xB8, 0x2A, 0x00, 0x00, 0x00])
    mu.mem_write(base, code)

    mu.emu_start(base, base + len(code), timeout=1_000_000)
    rax = mu.reg_read(x86.UC_X86_REG_RAX)
    assert rax == 42, f"expected rax=42, got {rax}"


def test_x86_32_minimal_run():
    """x86_32: 同上，32 位模式。"""
    from unicorn_runner import create_emulator
    import unicorn.x86_const as x86

    mu = create_emulator("x86_32")
    base = 0x400000
    mu.mem_map(base, 0x10000)
    code = bytes([0xB8, 0x2A, 0x00, 0x00, 0x00])
    mu.mem_write(base, code)
    mu.emu_start(base, base + len(code), timeout=1_000_000)
    eax = mu.reg_read(x86.UC_X86_REG_EAX)
    assert eax == 42, f"expected eax=42, got {eax}"


def test_arm64_minimal_run():
    """arm64: 执行 mov x0, #42。"""
    from unicorn_runner import create_emulator
    import unicorn.arm64_const as arm64

    mu = create_emulator("arm64")
    base = 0x10000
    mu.mem_map(base, 0x10000)
    # AArch64: mov x0, #42 -> 0xD2800540
    code = bytes([0x40, 0x05, 0x80, 0xD2])
    mu.mem_write(base, code)
    mu.emu_start(base, base + len(code), timeout=1_000_000)
    x0 = mu.reg_read(arm64.UC_ARM64_REG_X0)
    assert x0 == 42, f"expected x0=42, got {x0}"


def test_arm32_minimal_run():
    """arm32: 执行 mov r0, #42。"""
    from unicorn_runner import create_emulator
    import unicorn.arm_const as arm

    mu = create_emulator("arm32")
    base = 0x10000
    mu.mem_map(base, 0x10000)
    # ARM: mov r0, #42 -> E3A0002A
    code = bytes([0x2A, 0x00, 0xA0, 0xE3])
    mu.mem_write(base, code)
    mu.emu_start(base, base + len(code), timeout=1_000_000)
    r0 = mu.reg_read(arm.UC_ARM_REG_R0)
    assert r0 == 42, f"expected r0=42, got {r0}"


def test_unsupported_arch_raises():
    """未知架构应抛出 ValueError。"""
    from unicorn_runner import create_emulator

    try:
        create_emulator("mips64")
        assert False, "expected ValueError"
    except ValueError as e:
        assert "未知架构" in str(e) or "mips64" in str(e)


if __name__ == "__main__":
    if Uc is None:
        print("跳过：未安装 unicorn。请运行: pip install unicorn")
        sys.exit(0)
    # 无 pytest 时直接运行
    try:
        import pytest
        sys.exit(pytest.main([__file__, "-v"]))
    except ImportError:
        test_create_emulators()
        test_x86_64_minimal_run()
        test_x86_32_minimal_run()
        test_arm64_minimal_run()
        test_arm32_minimal_run()
        test_unsupported_arch_raises()
        print("All manual checks passed.")
