# MovOnlyPass：ARM 目标直接展开算术/比较并降低控制流；x86 兼容路径保留 @__mov_* runtime call

add_library(MovOnlyPass MODULE MovOnlyPass.cpp)
target_include_directories(MovOnlyPass PRIVATE
  ${LLVM_INCLUDE_DIRS}
  ${CMAKE_CURRENT_SOURCE_DIR}
)
target_link_libraries(MovOnlyPass PRIVATE
  LLVMCore
  LLVMIRReader
  LLVMSupport
  LLVMTransformUtils
  )

set_target_properties(MovOnlyPass PROPERTIES
  PREFIX ""
  COMPILE_FLAGS "-fno-rtti -fno-exceptions"
  )
