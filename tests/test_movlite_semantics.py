import os
import subprocess
import textwrap


REPO_ROOT = os.path.dirname(os.path.dirname(__file__))


def compile_and_run(tmp_path, source):
    test_c = tmp_path / "movlite_semantics_test.c"
    exe = tmp_path / "movlite_semantics_test"
    test_c.write_text(textwrap.dedent(source), encoding="utf-8")
    cmd = [
        "cc",
        "-std=c11",
        "-Wall",
        "-Wextra",
        "-Werror",
        "-I",
        os.path.join(REPO_ROOT, "src", "runtime"),
        str(test_c),
        os.path.join(REPO_ROOT, "src", "runtime", "movlite_semantics.c"),
        "-o",
        str(exe),
    ]
    built = subprocess.run(cmd, cwd=REPO_ROOT, capture_output=True, text=True)
    assert built.returncode == 0, built.stdout + built.stderr
    ran = subprocess.run([str(exe)], capture_output=True, text=True)
    assert ran.returncode == 0, ran.stdout + ran.stderr


def compile_and_run_runtime_sources(tmp_path, source, runtime_sources, cflags=None):
    test_c = tmp_path / "runtime_test.c"
    exe = tmp_path / "runtime_test"
    test_c.write_text(textwrap.dedent(source), encoding="utf-8")
    cmd = [
        "cc",
        "-std=c11",
        "-Wall",
        "-Wextra",
        "-Werror",
        "-I",
        os.path.join(REPO_ROOT, "src", "runtime"),
        str(test_c),
    ]
    if cflags:
        cmd.extend(cflags)
    cmd.extend(os.path.join(REPO_ROOT, "src", "runtime", src) for src in runtime_sources)
    cmd.extend(["-o", str(exe)])
    built = subprocess.run(cmd, cwd=REPO_ROOT, capture_output=True, text=True)
    assert built.returncode == 0, built.stdout + built.stderr
    ran = subprocess.run([str(exe)], capture_output=True, text=True)
    assert ran.returncode == 0, ran.stdout + ran.stderr


def test_softfloat_wrappers_preserve_ieee_bit_patterns(tmp_path):
    compile_and_run_runtime_sources(
        tmp_path,
        r'''
        #include "movlite_softfloat.h"

        #include <stdint.h>
        #include <stdio.h>

        #define CHECK(expr) do { \
          if (!(expr)) { \
            fprintf(stderr, "check failed: %s at line %d\n", #expr, __LINE__); \
            return 1; \
          } \
        } while (0)

        int main(void) {
          uint32_t ten = 0x41200000u;
          uint32_t three = 0x40400000u;
          CHECK(movlite_soft_f32_add(ten, three) == 0x41500000u);
          CHECK(movlite_soft_f32_sub(ten, three) == 0x40e00000u);
          CHECK(movlite_soft_f32_mul(ten, three) == 0x41f00000u);
          CHECK(movlite_soft_f32_to_i32(ten) == 10);
          CHECK(movlite_soft_i32_to_f32(10) == ten);
          CHECK(movlite_soft_f32_cmp(ten, three, MOVLITE_SOFT_FCMP_OGT) == 1);
          CHECK(movlite_soft_f32_cmp(ten, three, MOVLITE_SOFT_FCMP_OLE) == 0);

          uint64_t d_two = UINT64_C(0x4000000000000000);
          uint64_t d_four = UINT64_C(0x4010000000000000);
          CHECK(movlite_soft_f64_add(d_two, d_two) == d_four);
          CHECK(movlite_soft_f64_to_i32(d_four) == 4);
          CHECK(movlite_soft_i32_to_f64(4) == d_four);
          CHECK(movlite_soft_f64_cmp(d_four, d_two, MOVLITE_SOFT_FCMP_OGT) == 1);
          return 0;
        }
        ''',
        ["movlite_softfloat.c", "softfloat/softfloat.c"],
        [
            "-DFLOAT64=1",
            "-DTRIM=0",
            "-Wno-sign-compare",
            "-Wno-unused-but-set-variable",
            "-Wno-unused-variable",
            "-Wno-pointer-sign",
        ],
    )


def test_value_abi_equality_gating_vpc_tables_vm_and_external_request(tmp_path):
    compile_and_run(
        tmp_path,
        r'''
        #include "movlite_semantics.h"

        #include <stdint.h>
        #include <stdio.h>

        #define CHECK(expr) do { \
          if (!(expr)) { \
            fprintf(stderr, "check failed: %s at line %d\n", #expr, __LINE__); \
            return 1; \
          } \
        } while (0)

        int main(void) {
          MovliteContext ctx;
          movlite_init(&ctx);

          CHECK(MOVLITE_BOOL_FALSE == 0);
          CHECK(MOVLITE_BOOL_TRUE == 8);
          CHECK(MOVLITE_BYTE_OFF(5) == 40);

          MovliteI32 x5 = movlite_i32_from_u32(5);
          MovliteI32 y5 = movlite_i32_from_u32(5);
          MovliteI32 y6 = movlite_i32_from_u32(6);
          CHECK(&x5 != &y5);
          CHECK(x5.b[0] == MOVLITE_BYTE_OFF(5));
          CHECK(movlite_i32_to_u32(x5) == 5);
          CHECK(movlite_eq_i32(&ctx, x5, y5) == MOVLITE_BOOL_TRUE);
          CHECK(movlite_eq_i32(&ctx, x5, y6) == MOVLITE_BOOL_FALSE);
          CHECK(movlite_eq_byte(&ctx, MOVLITE_BYTE_OFF(5), MOVLITE_BYTE_OFF(5)) == MOVLITE_BOOL_TRUE);
          CHECK(movlite_eq_byte(&ctx, MOVLITE_BYTE_OFF(5), MOVLITE_BYTE_OFF(6)) == MOVLITE_BOOL_FALSE);

          uint64_t real = 11;
          uint64_t dummy_write = 22;
          movlite_gated_store_u64(MOVLITE_BOOL_FALSE, &real, &dummy_write, 99);
          CHECK(real == 11);
          CHECK(dummy_write == 99);
          movlite_gated_store_u64(MOVLITE_BOOL_TRUE, &real, &dummy_write, 123);
          CHECK(real == 123);

          uint64_t dummy_read = 77;
          const uint64_t *invalid = (const uint64_t *)(uintptr_t)1;
          CHECK(movlite_gated_load_u64(MOVLITE_BOOL_FALSE, invalid, &dummy_read) == 77);
          CHECK(movlite_status(&ctx) == MOVLITE_OK);

          MovliteI32 inactive_bad = {{65535, 65535, 65535, 65535}};
          MovliteI32 inactive_sum = movlite_add32(&ctx, MOVLITE_BOOL_FALSE, inactive_bad, inactive_bad);
          CHECK(movlite_status(&ctx) == MOVLITE_OK);
          CHECK(movlite_i32_to_u32(inactive_sum) == 0);
          for (uint32_t a = 0; a < 257; ++a) {
            uint32_t av = a * 7919u;
            uint32_t bv = (a * 104729u) ^ 0x55aa1234u;
            MovliteI32 ai = movlite_i32_from_u32(av);
            MovliteI32 bi = movlite_i32_from_u32(bv);
            MovliteI32 sum = movlite_add32(&ctx, MOVLITE_BOOL_TRUE, ai, bi);
            MovliteI32 diff = movlite_sub32(&ctx, MOVLITE_BOOL_TRUE, ai, bi);
            CHECK(movlite_i32_to_u32(sum) == (uint32_t)(av + bv));
            CHECK(movlite_i32_to_u32(diff) == (uint32_t)(av - bv));
            CHECK((sum.b[0] % 8) == 0);
            CHECK((sum.b[1] % 8) == 0);
            CHECK((sum.b[2] % 8) == 0);
            CHECK((sum.b[3] % 8) == 0);
          }

          ctx.vpc_cur = 7;
          ctx.vpc_next = 99;
          movlite_sweep_start(&ctx);
          CHECK(ctx.vpc_next == 7);
          movlite_sweep_end(&ctx);
          CHECK(ctx.vpc_cur == 7);

          movlite_sweep_start(&ctx);
          CHECK(movlite_active(&ctx, 7) == MOVLITE_BOOL_TRUE);
          movlite_update_vpc2(&ctx, MOVLITE_BOOL_TRUE, MOVLITE_BOOL_FALSE, 8, 9);
          CHECK(ctx.vpc_next == 9);
          movlite_sweep_end(&ctx);
          CHECK(ctx.vpc_cur == 9);

          movlite_sweep_start(&ctx);
          movlite_update_vpc_if(&ctx, MOVLITE_BOOL_TRUE, 10);
          movlite_update_vpc_if(&ctx, MOVLITE_BOOL_TRUE, 11);
          CHECK(movlite_status(&ctx) == MOVLITE_ERR_MULTIPLE_VPC_WRITES);
          movlite_clear_status(&ctx);

          CHECK(movlite_vm_define_object(&ctx, 1, 16) == 0);
          CHECK(movlite_vm_store_byte(&ctx, MOVLITE_BOOL_TRUE, 1, MOVLITE_BYTE_OFF(3), MOVLITE_BYTE_OFF(42)) == 0);
          CHECK(movlite_vm_load_byte(&ctx, MOVLITE_BOOL_TRUE, 1, MOVLITE_BYTE_OFF(3)) == MOVLITE_BYTE_OFF(42));
          CHECK(movlite_vm_load_byte(&ctx, MOVLITE_BOOL_FALSE, 99, 65535) == MOVLITE_BYTE_OFF(0));
          CHECK(movlite_status(&ctx) == MOVLITE_OK);
          CHECK(movlite_vm_load_byte(&ctx, MOVLITE_BOOL_TRUE, 99, 0) == MOVLITE_BYTE_OFF(0));
          CHECK(movlite_status(&ctx) == MOVLITE_ERR_INVALID_MEMORY);
          movlite_clear_status(&ctx);

          CHECK(movlite_external_request(&ctx, MOVLITE_BOOL_TRUE, 3, 1234, 44) == 1);
          CHECK(ctx.external.request_valid == MOVLITE_BOOL_TRUE);
          CHECK(movlite_external_request(&ctx, MOVLITE_BOOL_TRUE, 3, 1234, 44) == 0);
          CHECK(ctx.external.request_count == 1);
          movlite_external_complete(&ctx, 5678);
          CHECK(ctx.external.request_valid == MOVLITE_BOOL_FALSE);
          CHECK(ctx.external.request_done == MOVLITE_BOOL_TRUE);
          CHECK(ctx.external.request_result == 5678);
          CHECK(ctx.vpc_cur == 44);
          CHECK(ctx.vpc_next == 44);

          return 0;
        }
        ''',
    )
