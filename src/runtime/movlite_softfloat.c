#include "movlite_softfloat.h"
#include "softfloat/softfloat.h"

#include <string.h>

static float64 f64_from_bits(uint64_t bits) {
  float64 value;
  value.high = (bits32)(bits >> 32);
  value.low = (bits32)(bits & UINT32_MAX);
  return value;
}

static uint64_t f64_to_bits(float64 value) {
  return ((uint64_t)(uint32_t)value.high << 32) | (uint32_t)value.low;
}

static float f32_native_from_bits(uint32_t bits) {
  float value;
  memcpy(&value, &bits, sizeof(value));
  return value;
}

static uint32_t f32_native_to_bits(float value) {
  uint32_t bits;
  memcpy(&bits, &value, sizeof(bits));
  return bits;
}

static double f64_native_from_bits(uint64_t bits) {
  double value;
  memcpy(&value, &bits, sizeof(value));
  return value;
}

static uint64_t f64_native_to_bits(double value) {
  uint64_t bits;
  memcpy(&bits, &value, sizeof(bits));
  return bits;
}

uint32_t movlite_soft_f32_add(uint32_t lhs, uint32_t rhs) {
  return float32_add(lhs, rhs);
}

uint32_t movlite_soft_f32_sub(uint32_t lhs, uint32_t rhs) {
  return float32_sub(lhs, rhs);
}

uint32_t movlite_soft_f32_mul(uint32_t lhs, uint32_t rhs) {
  return float32_mul(lhs, rhs);
}

uint32_t movlite_soft_f32_div(uint32_t lhs, uint32_t rhs) {
  return float32_div(lhs, rhs);
}

uint32_t movlite_soft_f32_neg(uint32_t value) {
  return value ^ UINT32_C(0x80000000);
}

uint64_t movlite_soft_f64_add(uint64_t lhs, uint64_t rhs) {
  return f64_to_bits(float64_add(f64_from_bits(lhs), f64_from_bits(rhs)));
}

uint64_t movlite_soft_f64_sub(uint64_t lhs, uint64_t rhs) {
  return f64_to_bits(float64_sub(f64_from_bits(lhs), f64_from_bits(rhs)));
}

uint64_t movlite_soft_f64_mul(uint64_t lhs, uint64_t rhs) {
  return f64_to_bits(float64_mul(f64_from_bits(lhs), f64_from_bits(rhs)));
}

uint64_t movlite_soft_f64_div(uint64_t lhs, uint64_t rhs) {
  return f64_to_bits(float64_div(f64_from_bits(lhs), f64_from_bits(rhs)));
}

uint64_t movlite_soft_f64_neg(uint64_t value) {
  return value ^ UINT64_C(0x8000000000000000);
}

uint64_t movlite_soft_f32_to_f64(uint32_t value) {
  return f64_to_bits(float32_to_float64(value));
}

uint32_t movlite_soft_f64_to_f32(uint64_t value) {
  return float64_to_float32(f64_from_bits(value));
}

uint32_t movlite_soft_i32_to_f32(int32_t value) {
  return int32_to_float32(value);
}

uint64_t movlite_soft_i32_to_f64(int32_t value) {
  return f64_to_bits(int32_to_float64(value));
}

uint32_t movlite_soft_u32_to_f32(uint32_t value) {
  return f32_native_to_bits((float)value);
}

uint64_t movlite_soft_u32_to_f64(uint32_t value) {
  return f64_native_to_bits((double)value);
}

uint32_t movlite_soft_i64_to_f32(int64_t value) {
  return f32_native_to_bits((float)value);
}

uint64_t movlite_soft_i64_to_f64(int64_t value) {
  return f64_native_to_bits((double)value);
}

uint32_t movlite_soft_u64_to_f32(uint64_t value) {
  return f32_native_to_bits((float)value);
}

uint64_t movlite_soft_u64_to_f64(uint64_t value) {
  return f64_native_to_bits((double)value);
}

int32_t movlite_soft_f32_to_i32(uint32_t value) {
  return float32_to_int32_round_to_zero(value);
}

uint32_t movlite_soft_f32_to_u32(uint32_t value) {
  return (uint32_t)f32_native_from_bits(value);
}

int32_t movlite_soft_f64_to_i32(uint64_t value) {
  return float64_to_int32_round_to_zero(f64_from_bits(value));
}

uint32_t movlite_soft_f64_to_u32(uint64_t value) {
  return (uint32_t)f64_native_from_bits(value);
}

int movlite_soft_f32_cmp(uint32_t lhs, uint32_t rhs, int predicate) {
  switch (predicate) {
  case MOVLITE_SOFT_FCMP_OEQ:
    return float32_eq(lhs, rhs);
  case MOVLITE_SOFT_FCMP_UNE:
    return !float32_eq(lhs, rhs);
  case MOVLITE_SOFT_FCMP_OLT:
    return float32_lt(lhs, rhs);
  case MOVLITE_SOFT_FCMP_OLE:
    return float32_le(lhs, rhs);
  case MOVLITE_SOFT_FCMP_OGT:
    return float32_lt(rhs, lhs);
  case MOVLITE_SOFT_FCMP_OGE:
    return float32_le(rhs, lhs);
  default:
    return 0;
  }
}

int movlite_soft_f64_cmp(uint64_t lhs, uint64_t rhs, int predicate) {
  float64 l = f64_from_bits(lhs);
  float64 r = f64_from_bits(rhs);
  switch (predicate) {
  case MOVLITE_SOFT_FCMP_OEQ:
    return float64_eq(l, r);
  case MOVLITE_SOFT_FCMP_UNE:
    return !float64_eq(l, r);
  case MOVLITE_SOFT_FCMP_OLT:
    return float64_lt(l, r);
  case MOVLITE_SOFT_FCMP_OLE:
    return float64_le(l, r);
  case MOVLITE_SOFT_FCMP_OGT:
    return float64_lt(r, l);
  case MOVLITE_SOFT_FCMP_OGE:
    return float64_le(r, l);
  default:
    return 0;
  }
}
