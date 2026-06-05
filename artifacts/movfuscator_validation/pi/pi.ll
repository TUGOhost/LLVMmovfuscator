; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/pi.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/pi.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@a = global i32 10000, align 4
@c = global i32 8400, align 4
@b = global i32 0, align 4
@f = global [8401 x i32] zeroinitializer, align 4
@d = global i32 0, align 4
@g = global i32 0, align 4
@.str = private unnamed_addr constant [6 x i8] c"%.4d\0A\00", align 1
@e = global i32 0, align 4

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  br label %2

2:                                                ; preds = %7, %0
  %3 = load i32, ptr @b, align 4
  %4 = load i32, ptr @c, align 4
  %5 = sub nsw i32 %3, %4
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %7, label %14

7:                                                ; preds = %2
  %8 = load i32, ptr @a, align 4
  %9 = sdiv i32 %8, 5
  %10 = load i32, ptr @b, align 4
  %11 = add nsw i32 %10, 1
  store i32 %11, ptr @b, align 4
  %12 = sext i32 %10 to i64
  %13 = getelementptr inbounds [8401 x i32], ptr @f, i64 0, i64 %12
  store i32 %9, ptr %13, align 4
  br label %2

14:                                               ; preds = %2
  br label %15

15:                                               ; preds = %50, %14
  store i32 0, ptr @d, align 4
  %16 = load i32, ptr @c, align 4
  %17 = mul nsw i32 %16, 2
  store i32 %17, ptr @g, align 4
  %18 = icmp ne i32 %17, 0
  br i1 %18, label %19, label %62

19:                                               ; preds = %15
  %20 = load i32, ptr @c, align 4
  store i32 %20, ptr @b, align 4
  br label %21

21:                                               ; preds = %45, %19
  %22 = load i32, ptr @b, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds [8401 x i32], ptr @f, i64 0, i64 %23
  %25 = load i32, ptr %24, align 4
  %26 = load i32, ptr @a, align 4
  %27 = mul nsw i32 %25, %26
  %28 = load i32, ptr @d, align 4
  %29 = add nsw i32 %28, %27
  store i32 %29, ptr @d, align 4
  %30 = load i32, ptr @d, align 4
  %31 = load i32, ptr @g, align 4
  %32 = add nsw i32 %31, -1
  store i32 %32, ptr @g, align 4
  %33 = srem i32 %30, %32
  %34 = load i32, ptr @b, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds [8401 x i32], ptr @f, i64 0, i64 %35
  store i32 %33, ptr %36, align 4
  %37 = load i32, ptr @g, align 4
  %38 = add nsw i32 %37, -1
  store i32 %38, ptr @g, align 4
  %39 = load i32, ptr @d, align 4
  %40 = sdiv i32 %39, %37
  store i32 %40, ptr @d, align 4
  %41 = load i32, ptr @b, align 4
  %42 = add nsw i32 %41, -1
  store i32 %42, ptr @b, align 4
  %43 = icmp ne i32 %42, 0
  br i1 %43, label %44, label %49

44:                                               ; preds = %21
  br label %45

45:                                               ; preds = %44
  %46 = load i32, ptr @b, align 4
  %47 = load i32, ptr @d, align 4
  %48 = mul nsw i32 %47, %46
  store i32 %48, ptr @d, align 4
  br label %21

49:                                               ; preds = %21
  br label %50

50:                                               ; preds = %49
  %51 = load i32, ptr @c, align 4
  %52 = sub nsw i32 %51, 14
  store i32 %52, ptr @c, align 4
  %53 = load i32, ptr @e, align 4
  %54 = load i32, ptr @d, align 4
  %55 = load i32, ptr @a, align 4
  %56 = sdiv i32 %54, %55
  %57 = add nsw i32 %53, %56
  %58 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %57)
  %59 = load i32, ptr @d, align 4
  %60 = load i32, ptr @a, align 4
  %61 = srem i32 %59, %60
  store i32 %61, ptr @e, align 4
  br label %15

62:                                               ; preds = %15
  %63 = load i32, ptr %1, align 4
  ret i32 %63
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
