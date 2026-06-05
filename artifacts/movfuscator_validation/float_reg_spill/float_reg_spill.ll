; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/float_reg_spill.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/float_reg_spill.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [10 x i8] c"%f != %f\0A\00", align 1
@.str.1 = private unnamed_addr constant [21 x i8] c"float spill failed.\0A\00", align 1
@.str.2 = private unnamed_addr constant [10 x i8] c"%f == %f\0A\00", align 1
@.str.3 = private unnamed_addr constant [21 x i8] c"float spill passed.\0A\00", align 1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @stub(double noundef %0) #0 {
  %2 = alloca double, align 8
  store double %0, ptr %2, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca double, align 8
  %5 = alloca double, align 8
  store i32 0, ptr %1, align 4
  store i32 2, ptr %2, align 4
  store i32 8, ptr %3, align 4
  %6 = load i32, ptr %2, align 4
  %7 = sitofp i32 %6 to double
  %8 = load i32, ptr %3, align 4
  %9 = sitofp i32 %8 to double
  %10 = fdiv double %7, %9
  %11 = fmul double %10, 1.000000e-01
  store double %11, ptr %4, align 8
  %12 = load double, ptr %4, align 8
  call void @stub(double noundef %12)
  %13 = load i32, ptr %2, align 4
  %14 = sitofp i32 %13 to double
  %15 = load i32, ptr %3, align 4
  %16 = sitofp i32 %15 to double
  %17 = fdiv double %14, %16
  store double %17, ptr %5, align 8
  %18 = load double, ptr %5, align 8
  %19 = fmul double %18, 1.000000e-01
  store double %19, ptr %5, align 8
  %20 = load double, ptr %4, align 8
  %21 = load double, ptr %5, align 8
  %22 = fcmp une double %20, %21
  br i1 %22, label %23, label %28

23:                                               ; preds = %0
  %24 = load double, ptr %4, align 8
  %25 = load double, ptr %5, align 8
  %26 = call i32 (ptr, ...) @printf(ptr noundef @.str, double noundef %24, double noundef %25)
  %27 = call i32 (ptr, ...) @printf(ptr noundef @.str.1)
  br label %33

28:                                               ; preds = %0
  %29 = load double, ptr %4, align 8
  %30 = load double, ptr %5, align 8
  %31 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, double noundef %29, double noundef %30)
  %32 = call i32 (ptr, ...) @printf(ptr noundef @.str.3)
  br label %33

33:                                               ; preds = %28, %23
  ret i32 0
}

declare i32 @printf(ptr noundef, ...) #1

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
