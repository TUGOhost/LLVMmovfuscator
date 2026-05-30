import textwrap

from movlite_asm_verifier import check_movlite_asm_text


def test_strict_verifier_accepts_allowed_core_forms():
    ok, msg = check_movlite_asm_text(
        textwrap.dedent(
            """
            __movlite_core_begin:
                movz x0, #0
                movk x0, #1, lsl #16
                mov x1, x0
                ldr x2, [x3]
                ldr x2, [x3, x4]
                str x2, [x3]
                str x2, [x3, x4]
            __movlite_core_end:
                ret
            """
        )
    )
    assert ok, msg


def test_strict_verifier_rejects_user_semantic_instructions():
    rejected = [
        "add x0, x1, x2",
        "sub x0, x1, x2",
        "lsl x0, x1, #3",
        "cmp x0, #0",
        "csel x0, x1, x2, eq",
        "b.eq label",
        "cbz x0, label",
        "stp x0, x1, [x2]",
        "ldp x0, x1, [x2]",
    ]
    for instruction in rejected:
        ok, msg = check_movlite_asm_text(
            "__movlite_core_begin:\n"
            f"    {instruction}\n"
            "__movlite_core_end:\n"
        )
        assert not ok, instruction
        assert "not allowed" in msg or "rejected" in msg


def test_strict_verifier_rejects_unsafe_addressing_modes():
    rejected = [
        "ldr x0, [sp]",
        "str x0, [x1, #8]",
        "str x0, [x1], #8",
        "str x0, [x1, #8]!",
        "ldr x0, [x1, w2, uxtw #3]",
        "ldr x0, [x1, x2, lsl #3]",
        "ldr x0, literal_symbol",
    ]
    for instruction in rejected:
        ok, msg = check_movlite_asm_text(
            "__movlite_core_begin:\n"
            f"    {instruction}\n"
            "__movlite_core_end:\n"
        )
        assert not ok, instruction
        assert "addressing" in msg or "literal" in msg or "SP-relative" in msg


def test_engineering_add_is_only_allowed_after_adrp_for_same_register():
    ok, msg = check_movlite_asm_text(
        "__movlite_core_begin:\n"
        "    adrp x9, _table@PAGE\n"
        "    add x9, x9, _table@PAGEOFF\n"
        "__movlite_core_end:\n",
        mode="engineering",
    )
    assert ok, msg

    ok, msg = check_movlite_asm_text(
        "__movlite_core_begin:\n"
        "    add x9, x10, x11\n"
        "__movlite_core_end:\n",
        mode="engineering",
    )
    assert not ok
    assert "address materialization" in msg
