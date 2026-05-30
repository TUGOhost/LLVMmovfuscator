"""Assembly whitelist checks for the ARM64 mov-like core.

The verifier intentionally works on assembler/objdump text as a conservative
guardrail. It is not a full AArch64 decoder, so it rejects ambiguous forms
instead of trying to prove them safe.
"""

from __future__ import annotations

import re
from dataclasses import dataclass


CORE_BEGIN = "__movlite_core_begin"
CORE_END = "__movlite_core_end"

_LABEL_RE = re.compile(r"^[A-Za-z_.$][\w.$]*:$")
_MNEMONIC_RE = re.compile(r"^\s*([A-Za-z.]+)\b(.*)$")
_REG_RE = r"(?:x[0-9]+|w[0-9]+|xzr|wzr)"
_MEM_BASE_RE = re.compile(rf"^\[\s*({_REG_RE})\s*\]$", re.IGNORECASE)
_MEM_REG_RE = re.compile(rf"^\[\s*({_REG_RE})\s*,\s*({_REG_RE})\s*\]$", re.IGNORECASE)
_ADRP_RE = re.compile(r"^\s*adrp\s+([xw][0-9]+)\s*,", re.IGNORECASE)
_ADD_PAGEOFF_RE = re.compile(
    r"^\s*add\s+([xw][0-9]+)\s*,\s*([xw][0-9]+)\s*,\s*[^,]+@PAGEOFF\s*$",
    re.IGNORECASE,
)


@dataclass
class _Line:
    number: int
    text: str


def check_movlite_asm_path(path: str, mode: str = "strict") -> tuple[bool, str]:
    with open(path, encoding="utf-8") as f:
        return check_movlite_asm_text(f.read(), mode=mode, source=path)


def check_movlite_asm_text(
    text: str,
    mode: str = "strict",
    source: str = "<asm>",
) -> tuple[bool, str]:
    if mode not in ("strict", "engineering"):
        return False, f"unknown verifier mode: {mode}"

    lines = list(_core_lines(text))
    pending_adrp: str | None = None
    for line in lines:
        stripped = _strip_comment(line.text).strip()
        if not stripped or stripped.startswith(".") or _LABEL_RE.match(stripped):
            continue

        m = _MNEMONIC_RE.match(stripped)
        if not m:
            return False, f"{source}:{line.number}: cannot parse instruction: {stripped}"
        mnemonic = m.group(1).lower()
        operands = m.group(2).strip()

        if mode == "engineering" and mnemonic == "adrp":
            adrp = _ADRP_RE.match(stripped)
            if not adrp:
                return False, f"{source}:{line.number}: malformed ADRP"
            pending_adrp = adrp.group(1).lower()
            continue

        if mode == "engineering" and mnemonic == "add":
            add = _ADD_PAGEOFF_RE.match(stripped)
            if not add or pending_adrp is None:
                return False, (
                    f"{source}:{line.number}: ADD is only allowed for "
                    "address materialization after ADRP"
                )
            dst = add.group(1).lower()
            base = add.group(2).lower()
            if dst != pending_adrp or base != pending_adrp:
                return False, (
                    f"{source}:{line.number}: ADD address materialization "
                    "must use the ADRP destination as dst/base"
                )
            pending_adrp = None
            continue

        pending_adrp = None

        if mnemonic in {"mov", "movz", "movk"}:
            continue
        if mnemonic in {"ldr", "str"}:
            ok, msg = _check_memory_form(operands)
            if not ok:
                return False, f"{source}:{line.number}: {msg}"
            continue

        if mnemonic.startswith("b.") or mnemonic in {
            "add",
            "sub",
            "lsl",
            "lsr",
            "asr",
            "and",
            "orr",
            "eor",
            "cmp",
            "tst",
            "csel",
            "cbz",
            "cbnz",
            "tbz",
            "tbnz",
            "ldp",
            "stp",
        }:
            return False, f"{source}:{line.number}: {mnemonic} is not allowed in movlite core"

        return False, f"{source}:{line.number}: {mnemonic} rejected by movlite whitelist"

    return True, "ok"


def _core_lines(text: str) -> list[_Line]:
    raw = [_Line(i, line) for i, line in enumerate(text.splitlines(), start=1)]
    begin = None
    end = None
    for i, line in enumerate(raw):
        stripped = _strip_comment(line.text).strip()
        if stripped.startswith(CORE_BEGIN + ":"):
            begin = i + 1
        elif stripped.startswith(CORE_END + ":") and begin is not None:
            end = i
            break
    if begin is None or end is None:
        return raw
    return raw[begin:end]


def _strip_comment(line: str) -> str:
    for marker in ("//", ";"):
        pos = line.find(marker)
        if pos >= 0:
            line = line[:pos]
    return line


def _check_memory_form(operands: str) -> tuple[bool, str]:
    parts = _split_operands(operands)
    if len(parts) != 2:
        return False, "literal LDR/STR form rejected"
    mem = parts[1].strip()
    lower = mem.lower()
    if "[sp" in lower or lower == "sp":
        return False, "SP-relative addressing rejected"
    if "]!" in lower or re.search(r"\]\s*,", lower):
        return False, "pre/post-index addressing rejected"
    if "#" in lower:
        return False, "immediate-offset addressing rejected"
    if any(token in lower for token in ("uxtw", "sxtw", "lsl", "lsr", "asr")):
        return False, "scaled/extended addressing rejected"
    if _MEM_BASE_RE.match(mem) or _MEM_REG_RE.match(mem):
        return True, "ok"
    return False, "addressing form rejected"


def _split_operands(operands: str) -> list[str]:
    parts: list[str] = []
    current: list[str] = []
    depth = 0
    for ch in operands:
        if ch == "[":
            depth += 1
        elif ch == "]" and depth:
            depth -= 1
        if ch == "," and depth == 0:
            parts.append("".join(current).strip())
            current = []
        else:
            current.append(ch)
    if current:
        parts.append("".join(current).strip())
    return parts
