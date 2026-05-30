"""
Unicorn Engine 测试运行器：按架构创建模拟器，便于在无实体机环境下测试 x86_64 / x86_32 / ARM32 / ARM64。

使用方式：
  from tests.unicorn_runner import create_emulator
  mu = create_emulator("x86_64")
  mu.mem_map(addr, size)
  mu.mem_write(addr, code)
  mu.emu_start(entry, until, timeout=...)
"""

from __future__ import annotations

import sys
from typing import Optional

# 延迟导入，便于在未安装 unicorn 时仍能查看文档
try:
    from unicorn import Uc
    from unicorn import (
        UC_ARCH_ARM,
        UC_ARCH_ARM64,
        UC_ARCH_X86,
        UC_MODE_32,
        UC_MODE_64,
        UC_MODE_ARM,
        UC_MODE_THUMB,
    )
except ImportError:
    Uc = None
    UC_ARCH_ARM = UC_ARCH_ARM64 = UC_ARCH_X86 = None
    UC_MODE_32 = UC_MODE_64 = UC_MODE_ARM = UC_MODE_THUMB = None


# 架构别名 -> (UC_ARCH_*, UC_MODE_*)
ARCH_MODES = {
    "x86_64": ("x86", 64),
    "x86_32": ("x86", 32),
    "arm32": ("arm", 32),
    "arm64": ("arm64", 64),
}


def create_emulator(arch: str) -> "Uc":
    """
    根据架构名称创建 Unicorn 模拟器实例。

    :param arch:  one of "x86_64", "x86_32", "arm32", "arm64"
    :return:      Uc 实例，未映射内存，需调用 mem_map / mem_write 后执行
    :raises:      ValueError 若 arch 未知；ImportError 若未安装 unicorn
    """
    if Uc is None:
        raise ImportError(
            "unicorn 未安装。请执行: pip install -r tests/requirements.txt 或 pip install unicorn"
        )
    key = arch.strip().lower()
    if key not in ARCH_MODES:
        raise ValueError(
            f"未知架构: {arch}。支持: {list(ARCH_MODES.keys())}"
        )
    kind, bits = ARCH_MODES[key]
    if kind == "x86":
        return Uc(UC_ARCH_X86, UC_MODE_64 if bits == 64 else UC_MODE_32)
    if kind == "arm" and bits == 32:
        return Uc(UC_ARCH_ARM, UC_MODE_ARM)
    if kind == "arm64" and bits == 64:
        return Uc(UC_ARCH_ARM64, UC_MODE_ARM)
    raise ValueError(f"不支持的架构: {arch}")


def supported_architectures() -> list[str]:
    """返回支持的架构名称列表。"""
    return list(ARCH_MODES.keys())


def run_until(
    mu: "Uc",
    entry: int,
    until: Optional[int] = None,
    timeout_sec: Optional[float] = None,
) -> None:
    """
    在模拟器中从 entry 开始执行，直到 until（若给定）、超时或异常。

    :param mu:           Uc 实例
    :param entry:        入口地址
    :param until:        结束地址（0 表示不按地址停止）
    :param timeout_sec:  超时秒数（None 表示不限制）
    """
    timeout_us = int(timeout_sec * 1_000_000) if timeout_sec else 0
    mu.emu_start(entry, until or 0, timeout=timeout_us)


if __name__ == "__main__":
    # 简单自检：创建各架构模拟器并做一次最小 mem_map
    if Uc is None:
        print("未安装 unicorn，跳过自检。请运行: pip install unicorn")
        sys.exit(1)
    for arch in supported_architectures():
        try:
            uc = create_emulator(arch)
            uc.mem_map(0x1000, 0x1000)
            print(f"  {arch}: OK")
        except Exception as e:
            print(f"  {arch}: FAIL - {e}")
    print("unicorn_runner 自检完成。")
