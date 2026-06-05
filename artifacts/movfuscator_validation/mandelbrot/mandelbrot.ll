; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/mandelbrot.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/mandelbrot.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [2 x i8] c"x\00", align 1
@.str.1 = private unnamed_addr constant [2 x i8] c".\00", align 1
@__stdoutp = external global ptr, align 8
@.str.2 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca float, align 4
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  store i32 0, ptr %1, align 4
  store i32 80, ptr %4, align 4
  store i32 40, ptr %5, align 4
  store float -2.500000e+00, ptr %8, align 4
  store float 1.500000e+00, ptr %9, align 4
  store float -1.000000e+00, ptr %10, align 4
  store float 1.000000e+00, ptr %11, align 4
  store float 0x3FA99999A0000000, ptr %12, align 4
  store float 0x3FA99999A0000000, ptr %13, align 4
  store i32 50, ptr %19, align 4
  store float 2.000000e+00, ptr %20, align 4
  store float 4.000000e+00, ptr %21, align 4
  store i32 0, ptr %3, align 4
  br label %22

22:                                               ; preds = %93, %0
  %23 = load i32, ptr %3, align 4
  %24 = icmp slt i32 %23, 40
  br i1 %24, label %25, label %96

25:                                               ; preds = %22
  %26 = load i32, ptr %3, align 4
  %27 = sitofp i32 %26 to float
  %28 = load float, ptr %13, align 4
  %29 = fmul float %27, %28
  %30 = fadd float -1.000000e+00, %29
  store float %30, ptr %7, align 4
  store i32 0, ptr %2, align 4
  br label %31

31:                                               ; preds = %88, %25
  %32 = load i32, ptr %2, align 4
  %33 = icmp slt i32 %32, 80
  br i1 %33, label %34, label %91

34:                                               ; preds = %31
  %35 = load i32, ptr %2, align 4
  %36 = sitofp i32 %35 to float
  %37 = load float, ptr %12, align 4
  %38 = fmul float %36, %37
  %39 = fadd float -2.500000e+00, %38
  store float %39, ptr %6, align 4
  store float 0.000000e+00, ptr %14, align 4
  store float 0.000000e+00, ptr %15, align 4
  %40 = load float, ptr %14, align 4
  %41 = load float, ptr %14, align 4
  %42 = fmul float %40, %41
  store float %42, ptr %16, align 4
  %43 = load float, ptr %15, align 4
  %44 = load float, ptr %15, align 4
  %45 = fmul float %43, %44
  store float %45, ptr %17, align 4
  store i32 0, ptr %18, align 4
  br label %46

46:                                               ; preds = %75, %34
  %47 = load i32, ptr %18, align 4
  %48 = icmp slt i32 %47, 50
  br i1 %48, label %49, label %55

49:                                               ; preds = %46
  %50 = load float, ptr %16, align 4
  %51 = load float, ptr %17, align 4
  %52 = fadd float %50, %51
  %53 = load float, ptr %21, align 4
  %54 = fcmp olt float %52, %53
  br label %55

55:                                               ; preds = %49, %46
  %56 = phi i1 [ false, %46 ], [ %54, %49 ]
  br i1 %56, label %57, label %78

57:                                               ; preds = %55
  %58 = load float, ptr %14, align 4
  %59 = fmul float 2.000000e+00, %58
  %60 = load float, ptr %15, align 4
  %61 = fmul float %59, %60
  %62 = load float, ptr %7, align 4
  %63 = fadd float %61, %62
  store float %63, ptr %15, align 4
  %64 = load float, ptr %16, align 4
  %65 = load float, ptr %17, align 4
  %66 = fsub float %64, %65
  %67 = load float, ptr %6, align 4
  %68 = fadd float %66, %67
  store float %68, ptr %14, align 4
  %69 = load float, ptr %14, align 4
  %70 = load float, ptr %14, align 4
  %71 = fmul float %69, %70
  store float %71, ptr %16, align 4
  %72 = load float, ptr %15, align 4
  %73 = load float, ptr %15, align 4
  %74 = fmul float %72, %73
  store float %74, ptr %17, align 4
  br label %75

75:                                               ; preds = %57
  %76 = load i32, ptr %18, align 4
  %77 = add nsw i32 %76, 1
  store i32 %77, ptr %18, align 4
  br label %46

78:                                               ; preds = %55
  %79 = load i32, ptr %18, align 4
  %80 = icmp eq i32 %79, 50
  br i1 %80, label %81, label %83

81:                                               ; preds = %78
  %82 = call i32 (ptr, ...) @printf(ptr noundef @.str)
  br label %85

83:                                               ; preds = %78
  %84 = call i32 (ptr, ...) @printf(ptr noundef @.str.1)
  br label %85

85:                                               ; preds = %83, %81
  %86 = load ptr, ptr @__stdoutp, align 8
  %87 = call i32 @fflush(ptr noundef %86)
  br label %88

88:                                               ; preds = %85
  %89 = load i32, ptr %2, align 4
  %90 = add nsw i32 %89, 1
  store i32 %90, ptr %2, align 4
  br label %31

91:                                               ; preds = %31
  %92 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  br label %93

93:                                               ; preds = %91
  %94 = load i32, ptr %3, align 4
  %95 = add nsw i32 %94, 1
  store i32 %95, ptr %3, align 4
  br label %22

96:                                               ; preds = %22
  ret i32 0
}

declare i32 @printf(ptr noundef, ...) #1

declare i32 @fflush(ptr noundef) #1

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
