"""Symbol-table checks for generated AArch64MovLite binaries."""

from __future__ import annotations

import os
import re
import shutil
import subprocess
from pathlib import Path

SOFTFLOAT_HELPER_SYMBOL_RE = re.compile(
    r"^(?:"
    r"float_raise|"
    r"int32_to_float(?:32|64)|"
    r"float(?:32|64)_(?:"
    r"is_nan|is_signaling_nan|to_int32|to_int32_round_to_zero|"
    r"to_float(?:32|64)|round_to_int|add|sub|mul|div|rem|sqrt|"
    r"eq|le|lt|eq_signaling|le_quiet|lt_quiet"
    r")|"
    r"shift(?:32|64|64Extra)RightJamming|shift64Right|"
    r"shortShift(?:64|96)Left|"
    r"(?:add|sub)(?:64|96)|mul(?:32To64|64By32To96|64To128)|"
    r"(?:eq|le|lt|ne)64|"
    r"extractFloat(?:32(?:Frac|Exp|Sign)|64(?:Frac0|Frac1|Exp|Sign))|"
    r"packFloat(?:32|64)|"
    r"normalize(?:RoundAndPackFloat(?:32|64)|Float(?:32|64)Subnormal)|"
    r"countLeadingZeros32|"
    r"(?:commonNaNToFloat(?:32|64)|float(?:32|64)ToCommonNaN)|"
    r"propagateFloat(?:32|64)NaN|"
    r"(?:add|sub)Float(?:32|64)Sigs|"
    r"roundAndPackFloat(?:32|64)|"
    r"estimate(?:Div64To32|Sqrt32)"
    r")$"
)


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


def _normalize_c_symbol(symbol: str) -> str:
    return symbol.lstrip("_")


def softfloat_helper_symbols_from_nm(nm_output: str) -> list[str]:
    helpers: set[str] = set()
    for line in nm_output.splitlines():
        parts = line.split()
        if len(parts) < 2:
            continue
        symbol_type = parts[-2]
        symbol = parts[-1]
        if symbol_type.lower() != "t" and symbol_type != "U":
            continue
        normalized = _normalize_c_symbol(symbol)
        if SOFTFLOAT_HELPER_SYMBOL_RE.match(normalized):
            helpers.add(normalized)
    return sorted(helpers)


def check_no_softfloat_helper_symbols_from_nm(
    nm_output: str,
    binary_path: str,
) -> tuple[bool, str]:
    helpers = softfloat_helper_symbols_from_nm(nm_output)
    if helpers:
        return (
            False,
            f"{binary_path}: linked SoftFloat function symbols remain: "
            + ", ".join(helpers),
        )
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


def check_no_softfloat_helper_symbols(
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
        return check_no_softfloat_helper_symbols_from_nm(
            result.stdout,
            str(binary_path),
        )
    return False, "missing llvm-nm/nm for SoftFloat symbol check"
