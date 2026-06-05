; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/sin.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/sin.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [17 x i8] c"sin(%.4f): %.4f\0A\00", align 1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca float, align 4
  store i32 0, ptr %1, align 4
  store float 0xC00921FB60000000, ptr %2, align 4
  br label %3

3:                                                ; preds = %13, %0
  %4 = load float, ptr %2, align 4
  %5 = fcmp ole float %4, 0x4009367640000000
  br i1 %5, label %6, label %16

6:                                                ; preds = %3
  %7 = load float, ptr %2, align 4
  %8 = fpext float %7 to double
  %9 = load float, ptr %2, align 4
  %10 = call float @sin(float noundef %9)
  %11 = fpext float %10 to double
  %12 = call i32 (ptr, ...) @printf(ptr noundef @.str, double noundef %8, double noundef %11)
  br label %13

13:                                               ; preds = %6
  %14 = load float, ptr %2, align 4
  %15 = fadd float %14, 0x3FC921FB60000000
  store float %15, ptr %2, align 4
  br label %3

16:                                               ; preds = %3
  ret i32 0
}

declare i32 @printf(ptr noundef, ...) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define float @sin(float noundef %0) #0 {
  %2 = alloca float, align 4
  %3 = alloca float, align 4
  %4 = alloca float, align 4
  %5 = alloca float, align 4
  %6 = alloca float, align 4
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  store float %0, ptr %2, align 4
  %13 = load float, ptr %2, align 4
  %14 = load float, ptr %2, align 4
  %15 = fmul float %13, %14
  store float %15, ptr %3, align 4
  %16 = load float, ptr %3, align 4
  %17 = load float, ptr %3, align 4
  %18 = fmul float %16, %17
  store float %18, ptr %4, align 4
  %19 = load float, ptr %2, align 4
  %20 = load float, ptr %3, align 4
  %21 = fdiv float %20, 6.000000e+00
  %22 = fsub float 1.000000e+00, %21
  %23 = fmul float %19, %22
  store float %23, ptr %5, align 4
  %24 = load float, ptr %2, align 4
  %25 = load float, ptr %4, align 4
  %26 = fmul float %24, %25
  store float %26, ptr %6, align 4
  %27 = load float, ptr %6, align 4
  %28 = load float, ptr %3, align 4
  %29 = fdiv float %28, 4.200000e+01
  %30 = fsub float 1.000000e+00, %29
  %31 = fmul float %27, %30
  %32 = fdiv float %31, 1.200000e+02
  store float %32, ptr %7, align 4
  %33 = load float, ptr %6, align 4
  %34 = load float, ptr %4, align 4
  %35 = fmul float %33, %34
  store float %35, ptr %8, align 4
  %36 = load float, ptr %8, align 4
  %37 = load float, ptr %3, align 4
  %38 = fdiv float %37, 1.100000e+02
  %39 = fsub float 1.000000e+00, %38
  %40 = fmul float %36, %39
  %41 = fdiv float %40, 3.628800e+05
  store float %41, ptr %9, align 4
  %42 = load float, ptr %8, align 4
  %43 = load float, ptr %4, align 4
  %44 = fmul float %42, %43
  store float %44, ptr %10, align 4
  %45 = load float, ptr %10, align 4
  %46 = load float, ptr %3, align 4
  %47 = fdiv float %46, 2.100000e+02
  %48 = fsub float 1.000000e+00, %47
  %49 = fmul float %45, %48
  %50 = fdiv float %49, 0x41F7328CC0000000
  store float %50, ptr %11, align 4
  %51 = load float, ptr %11, align 4
  store float %51, ptr %12, align 4
  %52 = load float, ptr %9, align 4
  %53 = load float, ptr %12, align 4
  %54 = fadd float %53, %52
  store float %54, ptr %12, align 4
  %55 = load float, ptr %7, align 4
  %56 = load float, ptr %12, align 4
  %57 = fadd float %56, %55
  store float %57, ptr %12, align 4
  %58 = load float, ptr %5, align 4
  %59 = load float, ptr %12, align 4
  %60 = fadd float %59, %58
  store float %60, ptr %12, align 4
  %61 = load float, ptr %12, align 4
  ret float %61
}

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
