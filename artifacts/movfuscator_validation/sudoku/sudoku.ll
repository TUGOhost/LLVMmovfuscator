; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/sudoku.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/sudoku.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@__const.main.puzzle = private unnamed_addr constant [9 x [9 x i32]] [[9 x i32] [i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 9, i32 0], [9 x i32] [i32 1, i32 9, i32 0, i32 4, i32 7, i32 0, i32 6, i32 0, i32 8], [9 x i32] [i32 0, i32 5, i32 2, i32 8, i32 1, i32 9, i32 4, i32 0, i32 7], [9 x i32] [i32 2, i32 0, i32 0, i32 0, i32 4, i32 8, i32 0, i32 0, i32 0], [9 x i32] [i32 0, i32 0, i32 9, i32 0, i32 0, i32 0, i32 5, i32 0, i32 0], [9 x i32] [i32 0, i32 0, i32 0, i32 7, i32 5, i32 0, i32 0, i32 0, i32 9], [9 x i32] [i32 9, i32 0, i32 7, i32 3, i32 6, i32 4, i32 1, i32 8, i32 0], [9 x i32] [i32 5, i32 0, i32 6, i32 0, i32 8, i32 1, i32 0, i32 7, i32 4], [9 x i32] [i32 0, i32 8, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0]], align 4
@.str = private unnamed_addr constant [22 x i8] c"\0A+-----+-----+-----+\0A\00", align 1
@.str.1 = private unnamed_addr constant [4 x i8] c"|%d\00", align 1
@.str.2 = private unnamed_addr constant [3 x i8] c"|\0A\00", align 1
@.str.3 = private unnamed_addr constant [21 x i8] c"+-----+-----+-----+\0A\00", align 1
@.str.4 = private unnamed_addr constant [16 x i8] c"\0A\0ANO SOLUTION\0A\0A\00", align 1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @isAvailable(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  %14 = load i32, ptr %7, align 4
  %15 = sdiv i32 %14, 3
  %16 = mul nsw i32 %15, 3
  store i32 %16, ptr %10, align 4
  %17 = load i32, ptr %8, align 4
  %18 = sdiv i32 %17, 3
  %19 = mul nsw i32 %18, 3
  store i32 %19, ptr %11, align 4
  store i32 0, ptr %12, align 4
  br label %20

20:                                               ; preds = %66, %4
  %21 = load i32, ptr %12, align 4
  %22 = icmp slt i32 %21, 9
  br i1 %22, label %23, label %69

23:                                               ; preds = %20
  %24 = load ptr, ptr %6, align 8
  %25 = load i32, ptr %7, align 4
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds [9 x i32], ptr %24, i64 %26
  %28 = load i32, ptr %12, align 4
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds [9 x i32], ptr %27, i64 0, i64 %29
  %31 = load i32, ptr %30, align 4
  %32 = load i32, ptr %9, align 4
  %33 = icmp eq i32 %31, %32
  br i1 %33, label %34, label %35

34:                                               ; preds = %23
  store i32 0, ptr %5, align 4
  br label %70

35:                                               ; preds = %23
  %36 = load ptr, ptr %6, align 8
  %37 = load i32, ptr %12, align 4
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds [9 x i32], ptr %36, i64 %38
  %40 = load i32, ptr %8, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds [9 x i32], ptr %39, i64 0, i64 %41
  %43 = load i32, ptr %42, align 4
  %44 = load i32, ptr %9, align 4
  %45 = icmp eq i32 %43, %44
  br i1 %45, label %46, label %47

46:                                               ; preds = %35
  store i32 0, ptr %5, align 4
  br label %70

47:                                               ; preds = %35
  %48 = load ptr, ptr %6, align 8
  %49 = load i32, ptr %10, align 4
  %50 = load i32, ptr %12, align 4
  %51 = srem i32 %50, 3
  %52 = add nsw i32 %49, %51
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds [9 x i32], ptr %48, i64 %53
  %55 = load i32, ptr %11, align 4
  %56 = load i32, ptr %12, align 4
  %57 = sdiv i32 %56, 3
  %58 = add nsw i32 %55, %57
  %59 = sext i32 %58 to i64
  %60 = getelementptr inbounds [9 x i32], ptr %54, i64 0, i64 %59
  %61 = load i32, ptr %60, align 4
  %62 = load i32, ptr %9, align 4
  %63 = icmp eq i32 %61, %62
  br i1 %63, label %64, label %65

64:                                               ; preds = %47
  store i32 0, ptr %5, align 4
  br label %70

65:                                               ; preds = %47
  br label %66

66:                                               ; preds = %65
  %67 = load i32, ptr %12, align 4
  %68 = add nsw i32 %67, 1
  store i32 %68, ptr %12, align 4
  br label %20

69:                                               ; preds = %20
  store i32 1, ptr %5, align 4
  br label %70

70:                                               ; preds = %69, %64, %46, %34
  %71 = load i32, ptr %5, align 4
  ret i32 %71
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @fillSudoku(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  %9 = load i32, ptr %6, align 4
  %10 = icmp slt i32 %9, 9
  br i1 %10, label %11, label %115

11:                                               ; preds = %3
  %12 = load i32, ptr %7, align 4
  %13 = icmp slt i32 %12, 9
  br i1 %13, label %14, label %115

14:                                               ; preds = %11
  %15 = load ptr, ptr %5, align 8
  %16 = load i32, ptr %6, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds [9 x i32], ptr %15, i64 %17
  %19 = load i32, ptr %7, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds [9 x i32], ptr %18, i64 0, i64 %20
  %22 = load i32, ptr %21, align 4
  %23 = icmp ne i32 %22, 0
  br i1 %23, label %24, label %44

24:                                               ; preds = %14
  %25 = load i32, ptr %7, align 4
  %26 = add nsw i32 %25, 1
  %27 = icmp slt i32 %26, 9
  br i1 %27, label %28, label %34

28:                                               ; preds = %24
  %29 = load ptr, ptr %5, align 8
  %30 = load i32, ptr %6, align 4
  %31 = load i32, ptr %7, align 4
  %32 = add nsw i32 %31, 1
  %33 = call i32 @fillSudoku(ptr noundef %29, i32 noundef %30, i32 noundef %32)
  store i32 %33, ptr %4, align 4
  br label %116

34:                                               ; preds = %24
  %35 = load i32, ptr %6, align 4
  %36 = add nsw i32 %35, 1
  %37 = icmp slt i32 %36, 9
  br i1 %37, label %38, label %43

38:                                               ; preds = %34
  %39 = load ptr, ptr %5, align 8
  %40 = load i32, ptr %6, align 4
  %41 = add nsw i32 %40, 1
  %42 = call i32 @fillSudoku(ptr noundef %39, i32 noundef %41, i32 noundef 0)
  store i32 %42, ptr %4, align 4
  br label %116

43:                                               ; preds = %34
  store i32 1, ptr %4, align 4
  br label %116

44:                                               ; preds = %14
  store i32 0, ptr %8, align 4
  br label %45

45:                                               ; preds = %110, %44
  %46 = load i32, ptr %8, align 4
  %47 = icmp slt i32 %46, 9
  br i1 %47, label %48, label %113

48:                                               ; preds = %45
  %49 = load ptr, ptr %5, align 8
  %50 = load i32, ptr %6, align 4
  %51 = load i32, ptr %7, align 4
  %52 = load i32, ptr %8, align 4
  %53 = add nsw i32 %52, 1
  %54 = call i32 @isAvailable(ptr noundef %49, i32 noundef %50, i32 noundef %51, i32 noundef %53)
  %55 = icmp ne i32 %54, 0
  br i1 %55, label %56, label %109

56:                                               ; preds = %48
  %57 = load i32, ptr %8, align 4
  %58 = add nsw i32 %57, 1
  %59 = load ptr, ptr %5, align 8
  %60 = load i32, ptr %6, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds [9 x i32], ptr %59, i64 %61
  %63 = load i32, ptr %7, align 4
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds [9 x i32], ptr %62, i64 0, i64 %64
  store i32 %58, ptr %65, align 4
  %66 = load i32, ptr %7, align 4
  %67 = add nsw i32 %66, 1
  %68 = icmp slt i32 %67, 9
  br i1 %68, label %69, label %86

69:                                               ; preds = %56
  %70 = load ptr, ptr %5, align 8
  %71 = load i32, ptr %6, align 4
  %72 = load i32, ptr %7, align 4
  %73 = add nsw i32 %72, 1
  %74 = call i32 @fillSudoku(ptr noundef %70, i32 noundef %71, i32 noundef %73)
  %75 = icmp ne i32 %74, 0
  br i1 %75, label %76, label %77

76:                                               ; preds = %69
  store i32 1, ptr %4, align 4
  br label %116

77:                                               ; preds = %69
  %78 = load ptr, ptr %5, align 8
  %79 = load i32, ptr %6, align 4
  %80 = sext i32 %79 to i64
  %81 = getelementptr inbounds [9 x i32], ptr %78, i64 %80
  %82 = load i32, ptr %7, align 4
  %83 = sext i32 %82 to i64
  %84 = getelementptr inbounds [9 x i32], ptr %81, i64 0, i64 %83
  store i32 0, ptr %84, align 4
  br label %85

85:                                               ; preds = %77
  br label %108

86:                                               ; preds = %56
  %87 = load i32, ptr %6, align 4
  %88 = add nsw i32 %87, 1
  %89 = icmp slt i32 %88, 9
  br i1 %89, label %90, label %106

90:                                               ; preds = %86
  %91 = load ptr, ptr %5, align 8
  %92 = load i32, ptr %6, align 4
  %93 = add nsw i32 %92, 1
  %94 = call i32 @fillSudoku(ptr noundef %91, i32 noundef %93, i32 noundef 0)
  %95 = icmp ne i32 %94, 0
  br i1 %95, label %96, label %97

96:                                               ; preds = %90
  store i32 1, ptr %4, align 4
  br label %116

97:                                               ; preds = %90
  %98 = load ptr, ptr %5, align 8
  %99 = load i32, ptr %6, align 4
  %100 = sext i32 %99 to i64
  %101 = getelementptr inbounds [9 x i32], ptr %98, i64 %100
  %102 = load i32, ptr %7, align 4
  %103 = sext i32 %102 to i64
  %104 = getelementptr inbounds [9 x i32], ptr %101, i64 0, i64 %103
  store i32 0, ptr %104, align 4
  br label %105

105:                                              ; preds = %97
  br label %107

106:                                              ; preds = %86
  store i32 1, ptr %4, align 4
  br label %116

107:                                              ; preds = %105
  br label %108

108:                                              ; preds = %107, %85
  br label %109

109:                                              ; preds = %108, %48
  br label %110

110:                                              ; preds = %109
  %111 = load i32, ptr %8, align 4
  %112 = add nsw i32 %111, 1
  store i32 %112, ptr %8, align 4
  br label %45

113:                                              ; preds = %45
  br label %114

114:                                              ; preds = %113
  store i32 0, ptr %4, align 4
  br label %116

115:                                              ; preds = %11, %3
  store i32 1, ptr %4, align 4
  br label %116

116:                                              ; preds = %115, %114, %106, %96, %76, %43, %38, %28
  %117 = load i32, ptr %4, align 4
  ret i32 %117
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca [9 x [9 x i32]], align 4
  store i32 0, ptr %1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %4, ptr align 4 @__const.main.puzzle, i64 324, i1 false)
  %5 = getelementptr inbounds [9 x [9 x i32]], ptr %4, i64 0, i64 0
  %6 = call i32 @fillSudoku(ptr noundef %5, i32 noundef 0, i32 noundef 0)
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %8, label %43

8:                                                ; preds = %0
  %9 = call i32 (ptr, ...) @printf(ptr noundef @.str)
  store i32 1, ptr %2, align 4
  br label %10

10:                                               ; preds = %39, %8
  %11 = load i32, ptr %2, align 4
  %12 = icmp slt i32 %11, 10
  br i1 %12, label %13, label %42

13:                                               ; preds = %10
  store i32 1, ptr %3, align 4
  br label %14

14:                                               ; preds = %28, %13
  %15 = load i32, ptr %3, align 4
  %16 = icmp slt i32 %15, 10
  br i1 %16, label %17, label %31

17:                                               ; preds = %14
  %18 = load i32, ptr %2, align 4
  %19 = sub nsw i32 %18, 1
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds [9 x [9 x i32]], ptr %4, i64 0, i64 %20
  %22 = load i32, ptr %3, align 4
  %23 = sub nsw i32 %22, 1
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds [9 x i32], ptr %21, i64 0, i64 %24
  %26 = load i32, ptr %25, align 4
  %27 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %26)
  br label %28

28:                                               ; preds = %17
  %29 = load i32, ptr %3, align 4
  %30 = add nsw i32 %29, 1
  store i32 %30, ptr %3, align 4
  br label %14

31:                                               ; preds = %14
  %32 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  %33 = load i32, ptr %2, align 4
  %34 = srem i32 %33, 3
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %36, label %38

36:                                               ; preds = %31
  %37 = call i32 (ptr, ...) @printf(ptr noundef @.str.3)
  br label %38

38:                                               ; preds = %36, %31
  br label %39

39:                                               ; preds = %38
  %40 = load i32, ptr %2, align 4
  %41 = add nsw i32 %40, 1
  store i32 %41, ptr %2, align 4
  br label %10

42:                                               ; preds = %10
  br label %45

43:                                               ; preds = %0
  %44 = call i32 (ptr, ...) @printf(ptr noundef @.str.4)
  br label %45

45:                                               ; preds = %43, %42
  ret i32 0
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

declare i32 @printf(ptr noundef, ...) #2

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
