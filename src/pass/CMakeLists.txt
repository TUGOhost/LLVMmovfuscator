# MovOnlyPass：ARM 目标直接展开算术/比较并降低控制流；x86 兼容路径保留 @__mov_* runtime call

set(MOVLITE_SOFTFLOAT_BC "${CMAKE_CURRENT_BINARY_DIR}/softfloat_movlite.bc")

add_custom_command(
  OUTPUT "${MOVLITE_SOFTFLOAT_BC}"
  COMMAND "${LLVM_TOOLS_BINARY_DIR}/clang"
          -target arm64-apple-macosx
          -O0
          -Xclang -disable-O0-optnone
          -emit-llvm
          -c
          -DFLOAT64=1
          -DTRIM=0
          -Wno-pointer-sign
          -I "${CMAKE_SOURCE_DIR}/runtime"
          -I "${CMAKE_SOURCE_DIR}/runtime/softfloat"
          "${CMAKE_SOURCE_DIR}/runtime/softfloat/softfloat.c"
          -o "${MOVLITE_SOFTFLOAT_BC}"
  DEPENDS
          "${CMAKE_SOURCE_DIR}/runtime/softfloat/softfloat.c"
          "${CMAKE_SOURCE_DIR}/runtime/softfloat/softfloat.h"
          "${CMAKE_SOURCE_DIR}/runtime/softfloat/softfloat_inline.c"
          "${CMAKE_SOURCE_DIR}/runtime/softfloat/softfloat_specialize.c"
          "${CMAKE_SOURCE_DIR}/runtime/softfloat/milieu.h"
          "${CMAKE_SOURCE_DIR}/runtime/softfloat/386-MOV.h"
  VERBATIM
)

add_custom_target(MovLiteSoftFloatBitcode DEPENDS "${MOVLITE_SOFTFLOAT_BC}")

add_library(MovOnlyPass MODULE MovOnlyPass.cpp)
add_dependencies(MovOnlyPass MovLiteSoftFloatBitcode)
target_include_directories(MovOnlyPass PRIVATE
  ${LLVM_INCLUDE_DIRS}
  ${CMAKE_CURRENT_SOURCE_DIR}
)
target_link_libraries(MovOnlyPass PRIVATE
  LLVMBitReader
  LLVMCore
  LLVMIRReader
  LLVMLinker
  LLVMSupport
  LLVMTransformUtils
  )
target_compile_definitions(MovOnlyPass PRIVATE
  MOVLITE_DEFAULT_SOFTFLOAT_BC="${MOVLITE_SOFTFLOAT_BC}"
)

set_target_properties(MovOnlyPass PROPERTIES
  PREFIX ""
  COMPILE_FLAGS "-fno-rtti -fno-exceptions"
  )
