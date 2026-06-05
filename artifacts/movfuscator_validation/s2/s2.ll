; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/s2.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/s2.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [6 x i8] c"%.3d\0A\00", align 1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca [1414 x i32], align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 1000, ptr %2, align 4
  store i32 0, ptr %3, align 4
  store i32 1413, ptr %4, align 4
  store i32 800, ptr %7, align 4
  br label %9

9:                                                ; preds = %14, %0
  %10 = load i32, ptr %3, align 4
  %11 = load i32, ptr %4, align 4
  %12 = icmp slt i32 %10, %11
  br i1 %12, label %13, label %19

13:                                               ; preds = %9
  br label %14

14:                                               ; preds = %13
  %15 = load i32, ptr %3, align 4
  %16 = add nsw i32 %15, 1
  store i32 %16, ptr %3, align 4
  %17 = sext i32 %15 to i64
  %18 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 %17
  store i32 14, ptr %18, align 4
  br label %9

19:                                               ; preds = %9
  br label %20

20:                                               ; preds = %55, %19
  %21 = load i32, ptr %7, align 4
  %22 = add nsw i32 %21, -1
  store i32 %22, ptr %7, align 4
  %23 = icmp ne i32 %21, 0
  br i1 %23, label %24, label %70

24:                                               ; preds = %20
  store i32 0, ptr %5, align 4
  %25 = load i32, ptr %4, align 4
  store i32 %25, ptr %8, align 4
  br label %26

26:                                               ; preds = %45, %24
  %27 = load i32, ptr %8, align 4
  %28 = add nsw i32 %27, -1
  store i32 %28, ptr %8, align 4
  %29 = icmp ne i32 %28, 0
  br i1 %29, label %30, label %54

30:                                               ; preds = %26
  %31 = load i32, ptr %8, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 %32
  %34 = load i32, ptr %33, align 4
  %35 = load i32, ptr %2, align 4
  %36 = mul nsw i32 %34, %35
  %37 = load i32, ptr %5, align 4
  %38 = add nsw i32 %37, %36
  store i32 %38, ptr %5, align 4
  %39 = load i32, ptr %8, align 4
  %40 = mul nsw i32 100, %39
  store i32 %40, ptr %3, align 4
  %41 = srem i32 %38, %40
  %42 = load i32, ptr %8, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 %43
  store i32 %41, ptr %44, align 4
  br label %45

45:                                               ; preds = %30
  %46 = load i32, ptr %3, align 4
  %47 = load i32, ptr %5, align 4
  %48 = sdiv i32 %47, %46
  store i32 %48, ptr %5, align 4
  %49 = load i32, ptr %8, align 4
  %50 = mul nsw i32 2, %49
  %51 = sub nsw i32 %50, 1
  %52 = load i32, ptr %5, align 4
  %53 = mul nsw i32 %52, %51
  store i32 %53, ptr %5, align 4
  br label %26

54:                                               ; preds = %26
  br label %55

55:                                               ; preds = %54
  %56 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 0
  %57 = load i32, ptr %56, align 4
  %58 = load i32, ptr %2, align 4
  %59 = mul nsw i32 %57, %58
  %60 = load i32, ptr %5, align 4
  %61 = add nsw i32 %60, %59
  store i32 %61, ptr %5, align 4
  %62 = load i32, ptr %5, align 4
  %63 = load i32, ptr %2, align 4
  %64 = sdiv i32 %62, %63
  %65 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %64)
  %66 = load i32, ptr %5, align 4
  %67 = load i32, ptr %2, align 4
  %68 = srem i32 %66, %67
  %69 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 0
  store i32 %68, ptr %69, align 4
  br label %20

70:                                               ; preds = %20
  %71 = load i32, ptr %1, align 4
  ret i32 %71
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
