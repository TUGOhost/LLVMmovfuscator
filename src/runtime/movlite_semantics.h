#ifndef MOVLITE_SEMANTICS_H
#define MOVLITE_SEMANTICS_H

#include <stdint.h>

#define MOVLITE_BOOL_FALSE UINT64_C(0)
#define MOVLITE_BOOL_TRUE UINT64_C(8)
#define MOVLITE_BYTE_OFF(raw_byte) ((uint16_t)((uint16_t)(raw_byte) * 8u))

#define MOVLITE_MAX_OBJECTS 16u
#define MOVLITE_MAX_OBJECT_BYTES 256u

typedef enum MovliteStatus {
  MOVLITE_OK = 0,
  MOVLITE_ERR_MULTIPLE_VPC_WRITES = 1,
  MOVLITE_ERR_INVALID_BYTE = 2,
  MOVLITE_ERR_INVALID_MEMORY = 3,
  MOVLITE_ERR_EXTERNAL_REQUEST_PENDING = 4,
} MovliteStatus;

typedef struct MovliteI32 {
  uint16_t b[4];
} MovliteI32;

typedef struct MovliteExternalState {
  uint64_t request_valid;
  uint64_t request_done;
  uint32_t request_id;
  uint64_t request_arg0;
  uint64_t request_result;
  uint32_t return_block;
  uint32_t request_count;
} MovliteExternalState;

typedef struct MovliteMemoryObject {
  uint8_t valid;
  uint32_t size;
  uint16_t bytes[MOVLITE_MAX_OBJECT_BYTES];
} MovliteMemoryObject;

typedef struct MovliteContext {
  uint64_t canonical_byte_cells[256];
  uint64_t dummy_read_cell;
  uint64_t dummy_write_cell;
  uint16_t dummy_byte;

  uint32_t vpc_cur;
  uint32_t vpc_next;
  uint64_t halted_flag;
  uint64_t exit_code;

  MovliteExternalState external;
  MovliteMemoryObject objects[MOVLITE_MAX_OBJECTS];

  MovliteStatus status;
  uint32_t vpc_write_count;
} MovliteContext;

void movlite_init(MovliteContext *ctx);
MovliteStatus movlite_status(const MovliteContext *ctx);
void movlite_clear_status(MovliteContext *ctx);

MovliteI32 movlite_i32_from_u32(uint32_t value);
uint32_t movlite_i32_to_u32(MovliteI32 value);
uint8_t movlite_byte_raw(uint16_t byte_off);

uint64_t *movlite_canonical_byte_addr(MovliteContext *ctx, uint16_t byte_off);
uint64_t movlite_alias_eq_addr(uint64_t *lhs_compare_addr,
                               uint64_t *rhs_compare_addr);
uint64_t movlite_eq_byte(MovliteContext *ctx, uint16_t lhs, uint16_t rhs);
uint64_t movlite_eq_i32(MovliteContext *ctx, MovliteI32 lhs, MovliteI32 rhs);

uint64_t movlite_bool_not(uint64_t cond);
uint64_t movlite_bool_and(uint64_t lhs, uint64_t rhs);
uint64_t movlite_bool_or(uint64_t lhs, uint64_t rhs);

void movlite_gated_store_u64(uint64_t cond, uint64_t *real_addr,
                             uint64_t *dummy_write_addr, uint64_t value);
uint64_t movlite_gated_load_u64(uint64_t cond, const uint64_t *real_addr,
                                const uint64_t *dummy_read_addr);

MovliteI32 movlite_add32(MovliteContext *ctx, uint64_t active,
                         MovliteI32 lhs, MovliteI32 rhs);
MovliteI32 movlite_sub32(MovliteContext *ctx, uint64_t active,
                         MovliteI32 lhs, MovliteI32 rhs);

void movlite_sweep_start(MovliteContext *ctx);
uint64_t movlite_active(const MovliteContext *ctx, uint32_t block_id);
void movlite_update_vpc_if(MovliteContext *ctx, uint64_t cond,
                           uint32_t target_block);
void movlite_update_vpc2(MovliteContext *ctx, uint64_t active, uint64_t cond,
                         uint32_t true_target, uint32_t false_target);
void movlite_sweep_end(MovliteContext *ctx);
void movlite_halt_if(MovliteContext *ctx, uint64_t cond, uint64_t exit_code);

int movlite_vm_define_object(MovliteContext *ctx, uint32_t object_id,
                             uint32_t size);
int movlite_vm_store_byte(MovliteContext *ctx, uint64_t active,
                          uint32_t object_id, uint16_t byte_off,
                          uint16_t value);
uint16_t movlite_vm_load_byte(MovliteContext *ctx, uint64_t active,
                              uint32_t object_id, uint16_t byte_off);

int movlite_external_request(MovliteContext *ctx, uint64_t cond,
                             uint32_t request_id, uint64_t arg0,
                             uint32_t return_block);
int movlite_external_complete(MovliteContext *ctx, uint64_t result);

#endif
