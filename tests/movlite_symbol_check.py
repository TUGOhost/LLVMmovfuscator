"""Symbol-table checks for generated AArch64MovLite binaries."""

from __future__ import annotations

import os
import shutil
import subprocess
from pathlib import Path


def mov_helper_symbols_from_nm(nm_output: str) -> list[str]:
    helpers: set[str] = set()
    for line in nm_output.splitlines():
        for token in line.split():
            symbol = token
            if symbol.startswith("___mov_"):
                symbol = symbol[1:]
            if symbol.startswith("__mov_"):
                helpers.add(symbol)
    return sorted(helpers)


def check_no_mov_helper_symbols_from_nm(nm_output: str, binary_path: str) -> tuple[bool, str]:
    helpers = mov_helper_symbols_from_nm(nm_output)
    if helpers:
        return False, f"{binary_path}: linked mov helper symbols remain: {', '.join(helpers)}"
    return True, "ok"


def _nm_candidates(llvm_bin: str | os.PathLike[str] | None) -> list[str]:
    candidates: list[str] = []
    if llvm_bin:
        candidates.append(str(Path(llvm_bin) / "llvm-nm"))
    candidates.extend(["llvm-nm", "nm"])
    return candidates


def check_no_mov_helper_symbols(
    binary_path: str | os.PathLike[str],
    llvm_bin: str | os.PathLike[str] | None = None,
) -> tuple[bool, str]:
    for candidate in _nm_candidates(llvm_bin):
        tool = candidate if os.path.isabs(candidate) else shutil.which(candidate)
        if not tool or not os.path.exists(tool):
            continue
        result = subprocess.run(
            [tool, str(binary_path)],
            capture_output=True,
            text=True,
            timeout=30,
        )
        if result.returncode != 0:
            return False, f"{tool} failed for {binary_path}: {result.stdout}{result.stderr}"
        return check_no_mov_helper_symbols_from_nm(result.stdout, str(binary_path))
    return False, "missing llvm-nm/nm for mov helper symbol check"
