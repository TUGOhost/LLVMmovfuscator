; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/mersenne.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/mersenne.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [23 x i8] c"2^%d - 1 = 0 (mod %d)\0A\00", align 1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @isPrime(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 5, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = srem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %1
  %9 = load i32, ptr %3, align 4
  %10 = icmp eq i32 %9, 2
  %11 = zext i1 %10 to i32
  store i32 %11, ptr %2, align 4
  br label %45

12:                                               ; preds = %1
  %13 = load i32, ptr %3, align 4
  %14 = srem i32 %13, 3
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %16, label %20

16:                                               ; preds = %12
  %17 = load i32, ptr %3, align 4
  %18 = icmp eq i32 %17, 3
  %19 = zext i1 %18 to i32
  store i32 %19, ptr %2, align 4
  br label %45

20:                                               ; preds = %12
  br label %21

21:                                               ; preds = %41, %20
  %22 = load i32, ptr %4, align 4
  %23 = load i32, ptr %4, align 4
  %24 = mul nsw i32 %22, %23
  %25 = load i32, ptr %3, align 4
  %26 = icmp sle i32 %24, %25
  br i1 %26, label %27, label %44

27:                                               ; preds = %21
  %28 = load i32, ptr %3, align 4
  %29 = load i32, ptr %4, align 4
  %30 = srem i32 %28, %29
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %32, label %33

32:                                               ; preds = %27
  store i32 0, ptr %2, align 4
  br label %45

33:                                               ; preds = %27
  %34 = load i32, ptr %4, align 4
  %35 = add nsw i32 %34, 2
  store i32 %35, ptr %4, align 4
  %36 = load i32, ptr %3, align 4
  %37 = load i32, ptr %4, align 4
  %38 = srem i32 %36, %37
  %39 = icmp eq i32 %38, 0
  br i1 %39, label %40, label %41

40:                                               ; preds = %33
  store i32 0, ptr %2, align 4
  br label %45

41:                                               ; preds = %33
  %42 = load i32, ptr %4, align 4
  %43 = add nsw i32 %42, 4
  store i32 %43, ptr %4, align 4
  br label %21

44:                                               ; preds = %21
  store i32 1, ptr %2, align 4
  br label %45

45:                                               ; preds = %44, %40, %32, %16, %8
  %46 = load i32, ptr %2, align 4
  ret i32 %46
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 929, ptr %6, align 4
  %7 = load i32, ptr %6, align 4
  %8 = call i32 @isPrime(i32 noundef %7)
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %11, label %10

10:                                               ; preds = %0
  store i32 1, ptr %1, align 4
  br label %70

11:                                               ; preds = %0
  %12 = load i32, ptr %6, align 4
  store i32 %12, ptr %5, align 4
  br label %13

13:                                               ; preds = %16, %11
  %14 = load i32, ptr %5, align 4
  %15 = icmp sgt i32 %14, 0
  br i1 %15, label %16, label %19

16:                                               ; preds = %13
  %17 = load i32, ptr %5, align 4
  %18 = shl i32 %17, 1
  store i32 %18, ptr %5, align 4
  br label %13

19:                                               ; preds = %13
  %20 = load i32, ptr %6, align 4
  %21 = mul nsw i32 2, %20
  %22 = add nsw i32 %21, 1
  store i32 %22, ptr %3, align 4
  br label %23

23:                                               ; preds = %65, %19
  %24 = load i32, ptr %5, align 4
  store i32 %24, ptr %4, align 4
  store i32 1, ptr %2, align 4
  br label %25

25:                                               ; preds = %52, %23
  %26 = load i32, ptr %4, align 4
  %27 = icmp ne i32 %26, 0
  br i1 %27, label %28, label %55

28:                                               ; preds = %25
  %29 = load i32, ptr %2, align 4
  %30 = sext i32 %29 to i64
  %31 = load i32, ptr %2, align 4
  %32 = sext i32 %31 to i64
  %33 = mul nsw i64 %30, %32
  %34 = load i32, ptr %3, align 4
  %35 = sext i32 %34 to i64
  %36 = srem i64 %33, %35
  %37 = trunc i64 %36 to i32
  store i32 %37, ptr %2, align 4
  %38 = load i32, ptr %4, align 4
  %39 = icmp slt i32 %38, 0
  br i1 %39, label %40, label %43

40:                                               ; preds = %28
  %41 = load i32, ptr %2, align 4
  %42 = mul nsw i32 %41, 2
  store i32 %42, ptr %2, align 4
  br label %43

43:                                               ; preds = %40, %28
  %44 = load i32, ptr %2, align 4
  %45 = load i32, ptr %3, align 4
  %46 = icmp sgt i32 %44, %45
  br i1 %46, label %47, label %51

47:                                               ; preds = %43
  %48 = load i32, ptr %3, align 4
  %49 = load i32, ptr %2, align 4
  %50 = sub nsw i32 %49, %48
  store i32 %50, ptr %2, align 4
  br label %51

51:                                               ; preds = %47, %43
  br label %52

52:                                               ; preds = %51
  %53 = load i32, ptr %4, align 4
  %54 = shl i32 %53, 1
  store i32 %54, ptr %4, align 4
  br label %25

55:                                               ; preds = %25
  %56 = load i32, ptr %2, align 4
  %57 = icmp ne i32 %56, 1
  br i1 %57, label %58, label %63

58:                                               ; preds = %55
  %59 = load i32, ptr %6, align 4
  %60 = mul nsw i32 2, %59
  %61 = load i32, ptr %3, align 4
  %62 = add nsw i32 %61, %60
  store i32 %62, ptr %3, align 4
  br label %64

63:                                               ; preds = %55
  br label %66

64:                                               ; preds = %58
  br label %65

65:                                               ; preds = %64
  br i1 true, label %23, label %66

66:                                               ; preds = %65, %63
  %67 = load i32, ptr %6, align 4
  %68 = load i32, ptr %3, align 4
  %69 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %67, i32 noundef %68)
  br label %70

70:                                               ; preds = %66, %10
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
