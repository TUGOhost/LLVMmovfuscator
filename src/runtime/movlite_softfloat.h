#ifndef MOVLITE_SOFTFLOAT_H
#define MOVLITE_SOFTFLOAT_H

#include <stdint.h>

typedef enum MovliteSoftFcmpPredicate {
  MOVLITE_SOFT_FCMP_OEQ = 1,
  MOVLITE_SOFT_FCMP_UNE = 2,
  MOVLITE_SOFT_FCMP_OLT = 3,
  MOVLITE_SOFT_FCMP_OLE = 4,
  MOVLITE_SOFT_FCMP_OGT = 5,
  MOVLITE_SOFT_FCMP_OGE = 6,
} MovliteSoftFcmpPredicate;

uint32_t movlite_soft_f32_add(uint32_t lhs, uint32_t rhs);
uint32_t movlite_soft_f32_sub(uint32_t lhs, uint32_t rhs);
uint32_t movlite_soft_f32_mul(uint32_t lhs, uint32_t rhs);
uint32_t movlite_soft_f32_div(uint32_t lhs, uint32_t rhs);
uint32_t movlite_soft_f32_neg(uint32_t value);
uint64_t movlite_soft_f64_add(uint64_t lhs, uint64_t rhs);
uint64_t movlite_soft_f64_sub(uint64_t lhs, uint64_t rhs);
uint64_t movlite_soft_f64_mul(uint64_t lhs, uint64_t rhs);
uint64_t movlite_soft_f64_div(uint64_t lhs, uint64_t rhs);
uint64_t movlite_soft_f64_neg(uint64_t value);

uint64_t movlite_soft_f32_to_f64(uint32_t value);
uint32_t movlite_soft_f64_to_f32(uint64_t value);

uint32_t movlite_soft_i32_to_f32(int32_t value);
uint64_t movlite_soft_i32_to_f64(int32_t value);
uint32_t movlite_soft_u32_to_f32(uint32_t value);
uint64_t movlite_soft_u32_to_f64(uint32_t value);
uint32_t movlite_soft_i64_to_f32(int64_t value);
uint64_t movlite_soft_i64_to_f64(int64_t value);
uint32_t movlite_soft_u64_to_f32(uint64_t value);
uint64_t movlite_soft_u64_to_f64(uint64_t value);

int32_t movlite_soft_f32_to_i32(uint32_t value);
uint32_t movlite_soft_f32_to_u32(uint32_t value);
int32_t movlite_soft_f64_to_i32(uint64_t value);
uint32_t movlite_soft_f64_to_u32(uint64_t value);

int movlite_soft_f32_cmp(uint32_t lhs, uint32_t rhs, int predicate);
int movlite_soft_f64_cmp(uint64_t lhs, uint64_t rhs, int predicate);

#endif
