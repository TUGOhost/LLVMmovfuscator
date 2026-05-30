# mov-only 运行时桩库（MVP 测试用）；正式 mov-only 实现见 movfuscator/crt* 与 data_setup
# ARM 目标额外链接 arm-lite 调度汇编

add_library(mov_runtime_stubs STATIC
  mov_state.c
  mov_stubs.c
  movlite_semantics.c
)

if(CMAKE_SYSTEM_PROCESSOR MATCHES "aarch64|arm64|ARM64")
  target_sources(mov_runtime_stubs PRIVATE arm64_lite_runtime.S)
  set_source_files_properties(arm64_lite_runtime.S PROPERTIES LANGUAGE ASM)
elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "^arm" OR CMAKE_SYSTEM_PROCESSOR MATCHES "armv7")
  target_sources(mov_runtime_stubs PRIVATE arm32_lite_runtime.S)
  set_source_files_properties(arm32_lite_runtime.S PROPERTIES LANGUAGE ASM)
endif()

target_include_directories(mov_runtime_stubs PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
