#include "movlite_semantics.h"

#include <stddef.h>
#include <string.h>

typedef struct MovliteAdd8Result {
  uint16_t byte;
  uint64_t carry;
} MovliteAdd8Result;

static int is_true(uint64_t cond) { return cond == MOVLITE_BOOL_TRUE; }

static void set_status(MovliteContext *ctx, MovliteStatus status) {
  if (ctx && ctx->status == MOVLITE_OK)
    ctx->status = status;
}

static int valid_byte_off(uint16_t byte_off) {
  return byte_off <= MOVLITE_BYTE_OFF(255) && (byte_off % 8u) == 0;
}

static uint8_t byte_raw_checked(MovliteContext *ctx, uint16_t byte_off) {
  if (!valid_byte_off(byte_off)) {
    set_status(ctx, MOVLITE_ERR_INVALID_BYTE);
    return 0;
  }
  return (uint8_t)(byte_off / 8u);
}

static MovliteAdd8Result add8(MovliteContext *ctx, uint64_t active,
                              uint16_t lhs, uint16_t rhs, uint64_t carry) {
  MovliteAdd8Result result = {MOVLITE_BYTE_OFF(0), MOVLITE_BOOL_FALSE};
  if (!is_true(active))
    return result;

  uint16_t a = byte_raw_checked(ctx, lhs);
  uint16_t b = byte_raw_checked(ctx, rhs);
  uint16_t c = is_true(carry) ? 1u : 0u;
  uint16_t sum = (uint16_t)(a + b + c);
  result.byte = MOVLITE_BYTE_OFF(sum & 0xffu);
  result.carry = sum > 0xffu ? MOVLITE_BOOL_TRUE : MOVLITE_BOOL_FALSE;
  return result;
}

static MovliteAdd8Result sub8(MovliteContext *ctx, uint64_t active,
                              uint16_t lhs, uint16_t rhs, uint64_t borrow) {
  MovliteAdd8Result result = {MOVLITE_BYTE_OFF(0), MOVLITE_BOOL_FALSE};
  if (!is_true(active))
    return result;

  int a = (int)byte_raw_checked(ctx, lhs);
  int b = (int)byte_raw_checked(ctx, rhs);
  int c = is_true(borrow) ? 1 : 0;
  int diff = a - b - c;
  if (diff < 0) {
    diff += 256;
    result.carry = MOVLITE_BOOL_TRUE;
  }
  result.byte = MOVLITE_BYTE_OFF((uint16_t)diff);
  return result;
}

void movlite_init(MovliteContext *ctx) {
  if (!ctx)
    return;
  memset(ctx, 0, sizeof(*ctx));
  ctx->dummy_byte = MOVLITE_BYTE_OFF(0);
  for (uint32_t i = 0; i < MOVLITE_MAX_OBJECTS; ++i) {
    for (uint32_t j = 0; j < MOVLITE_MAX_OBJECT_BYTES; ++j)
      ctx->objects[i].bytes[j] = MOVLITE_BYTE_OFF(0);
  }
}

MovliteStatus movlite_status(const MovliteContext *ctx) {
  return ctx ? ctx->status : MOVLITE_ERR_INVALID_MEMORY;
}

void movlite_clear_status(MovliteContext *ctx) {
  if (ctx)
    ctx->status = MOVLITE_OK;
}

MovliteI32 movlite_i32_from_u32(uint32_t value) {
  MovliteI32 out = {{
      MOVLITE_BYTE_OFF(value & 0xffu),
      MOVLITE_BYTE_OFF((value >> 8) & 0xffu),
      MOVLITE_BYTE_OFF((value >> 16) & 0xffu),
      MOVLITE_BYTE_OFF((value >> 24) & 0xffu),
  }};
  return out;
}

uint32_t movlite_i32_to_u32(MovliteI32 value) {
  uint32_t b0 = movlite_byte_raw(value.b[0]);
  uint32_t b1 = movlite_byte_raw(value.b[1]);
  uint32_t b2 = movlite_byte_raw(value.b[2]);
  uint32_t b3 = movlite_byte_raw(value.b[3]);
  return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24);
}

uint8_t movlite_byte_raw(uint16_t byte_off) {
  if (!valid_byte_off(byte_off))
    return 0;
  return (uint8_t)(byte_off / 8u);
}

uint64_t *movlite_canonical_byte_addr(MovliteContext *ctx, uint16_t byte_off) {
  if (!ctx)
    return NULL;
  if (!valid_byte_off(byte_off)) {
    set_status(ctx, MOVLITE_ERR_INVALID_BYTE);
    return &ctx->dummy_write_cell;
  }
  return &ctx->canonical_byte_cells[byte_off / 8u];
}

uint64_t movlite_alias_eq_addr(uint64_t *lhs_compare_addr,
                               uint64_t *rhs_compare_addr) {
  *lhs_compare_addr = MOVLITE_BOOL_FALSE;
  *rhs_compare_addr = MOVLITE_BOOL_TRUE;
  return *lhs_compare_addr;
}

uint64_t movlite_eq_byte(MovliteContext *ctx, uint16_t lhs, uint16_t rhs) {
  uint64_t *lhs_addr = movlite_canonical_byte_addr(ctx, lhs);
  uint64_t *rhs_addr = movlite_canonical_byte_addr(ctx, rhs);
  if (!lhs_addr || !rhs_addr)
    return MOVLITE_BOOL_FALSE;
  return movlite_alias_eq_addr(lhs_addr, rhs_addr);
}

uint64_t movlite_eq_i32(MovliteContext *ctx, MovliteI32 lhs, MovliteI32 rhs) {
  uint64_t eq = MOVLITE_BOOL_TRUE;
  for (unsigned i = 0; i < 4; ++i)
    eq = movlite_bool_and(eq, movlite_eq_byte(ctx, lhs.b[i], rhs.b[i]));
  return eq;
}

uint64_t movlite_bool_not(uint64_t cond) {
  return is_true(cond) ? MOVLITE_BOOL_FALSE : MOVLITE_BOOL_TRUE;
}

uint64_t movlite_bool_and(uint64_t lhs, uint64_t rhs) {
  return is_true(lhs) && is_true(rhs) ? MOVLITE_BOOL_TRUE : MOVLITE_BOOL_FALSE;
}

uint64_t movlite_bool_or(uint64_t lhs, uint64_t rhs) {
  return is_true(lhs) || is_true(rhs) ? MOVLITE_BOOL_TRUE : MOVLITE_BOOL_FALSE;
}

void movlite_gated_store_u64(uint64_t cond, uint64_t *real_addr,
                             uint64_t *dummy_write_addr, uint64_t value) {
  uint64_t *dst = is_true(cond) ? real_addr : dummy_write_addr;
  *dst = value;
}

uint64_t movlite_gated_load_u64(uint64_t cond, const uint64_t *real_addr,
                                const uint64_t *dummy_read_addr) {
  const uint64_t *src = is_true(cond) ? real_addr : dummy_read_addr;
  return *src;
}

MovliteI32 movlite_add32(MovliteContext *ctx, uint64_t active,
                         MovliteI32 lhs, MovliteI32 rhs) {
  MovliteI32 out = movlite_i32_from_u32(0);
  uint64_t carry = MOVLITE_BOOL_FALSE;
  for (unsigned i = 0; i < 4; ++i) {
    MovliteAdd8Result r = add8(ctx, active, lhs.b[i], rhs.b[i], carry);
    out.b[i] = r.byte;
    carry = r.carry;
  }
  return out;
}

MovliteI32 movlite_sub32(MovliteContext *ctx, uint64_t active,
                         MovliteI32 lhs, MovliteI32 rhs) {
  MovliteI32 out = movlite_i32_from_u32(0);
  uint64_t borrow = MOVLITE_BOOL_FALSE;
  for (unsigned i = 0; i < 4; ++i) {
    MovliteAdd8Result r = sub8(ctx, active, lhs.b[i], rhs.b[i], borrow);
    out.b[i] = r.byte;
    borrow = r.carry;
  }
  return out;
}

void movlite_sweep_start(MovliteContext *ctx) {
  if (!ctx)
    return;
  ctx->vpc_next = ctx->vpc_cur;
  ctx->vpc_write_count = 0;
}

uint64_t movlite_active(const MovliteContext *ctx, uint32_t block_id) {
  return ctx && ctx->vpc_cur == block_id ? MOVLITE_BOOL_TRUE : MOVLITE_BOOL_FALSE;
}

void movlite_update_vpc_if(MovliteContext *ctx, uint64_t cond,
                           uint32_t target_block) {
  if (!ctx || !is_true(cond))
    return;
  if (ctx->vpc_write_count != 0) {
    set_status(ctx, MOVLITE_ERR_MULTIPLE_VPC_WRITES);
    return;
  }
  ctx->vpc_next = target_block;
  ctx->vpc_write_count = 1;
}

void movlite_update_vpc2(MovliteContext *ctx, uint64_t active, uint64_t cond,
                         uint32_t true_target, uint32_t false_target) {
  if (!is_true(active))
    return;
  movlite_update_vpc_if(ctx, MOVLITE_BOOL_TRUE,
                        is_true(cond) ? true_target : false_target);
}

void movlite_sweep_end(MovliteContext *ctx) {
  if (ctx)
    ctx->vpc_cur = ctx->vpc_next;
}

void movlite_halt_if(MovliteContext *ctx, uint64_t cond, uint64_t exit_code) {
  if (!ctx || !is_true(cond))
    return;
  ctx->halted_flag = MOVLITE_BOOL_TRUE;
  ctx->exit_code = exit_code;
}

int movlite_vm_define_object(MovliteContext *ctx, uint32_t object_id,
                             uint32_t size) {
  if (!ctx || object_id >= MOVLITE_MAX_OBJECTS ||
      size > MOVLITE_MAX_OBJECT_BYTES) {
    set_status(ctx, MOVLITE_ERR_INVALID_MEMORY);
    return -1;
  }
  ctx->objects[object_id].valid = 1;
  ctx->objects[object_id].size = size;
  return 0;
}

int movlite_vm_store_byte(MovliteContext *ctx, uint64_t active,
                          uint32_t object_id, uint16_t byte_off,
                          uint16_t value) {
  if (!ctx || !is_true(active))
    return 0;
  if (!valid_byte_off(value) || !valid_byte_off(byte_off)) {
    set_status(ctx, MOVLITE_ERR_INVALID_BYTE);
    return -1;
  }
  uint32_t raw_off = byte_off / 8u;
  if (object_id >= MOVLITE_MAX_OBJECTS || !ctx->objects[object_id].valid ||
      raw_off >= ctx->objects[object_id].size) {
    set_status(ctx, MOVLITE_ERR_INVALID_MEMORY);
    return -1;
  }
  ctx->objects[object_id].bytes[raw_off] = value;
  return 0;
}

uint16_t movlite_vm_load_byte(MovliteContext *ctx, uint64_t active,
                              uint32_t object_id, uint16_t byte_off) {
  if (!ctx || !is_true(active))
    return MOVLITE_BYTE_OFF(0);
  if (!valid_byte_off(byte_off)) {
    set_status(ctx, MOVLITE_ERR_INVALID_BYTE);
    return MOVLITE_BYTE_OFF(0);
  }
  uint32_t raw_off = byte_off / 8u;
  if (object_id >= MOVLITE_MAX_OBJECTS || !ctx->objects[object_id].valid ||
      raw_off >= ctx->objects[object_id].size) {
    set_status(ctx, MOVLITE_ERR_INVALID_MEMORY);
    return MOVLITE_BYTE_OFF(0);
  }
  return ctx->objects[object_id].bytes[raw_off];
}

int movlite_external_request(MovliteContext *ctx, uint64_t cond,
                             uint32_t request_id, uint64_t arg0,
                             uint32_t return_block) {
  if (!ctx || !is_true(cond))
    return 0;
  if (ctx->external.request_valid == MOVLITE_BOOL_TRUE)
    return 0;
  ctx->external.request_valid = MOVLITE_BOOL_TRUE;
  ctx->external.request_done = MOVLITE_BOOL_FALSE;
  ctx->external.request_id = request_id;
  ctx->external.request_arg0 = arg0;
  ctx->external.return_block = return_block;
  ctx->external.request_count += 1;
  return 1;
}

int movlite_external_complete(MovliteContext *ctx, uint64_t result) {
  if (!ctx || ctx->external.request_valid != MOVLITE_BOOL_TRUE)
    return 0;
  ctx->external.request_result = result;
  ctx->external.request_valid = MOVLITE_BOOL_FALSE;
  ctx->external.request_done = MOVLITE_BOOL_TRUE;
  ctx->vpc_cur = ctx->external.return_block;
  ctx->vpc_next = ctx->external.return_block;
  return 1;
}
