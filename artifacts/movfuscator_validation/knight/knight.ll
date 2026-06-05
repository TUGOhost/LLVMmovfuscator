; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/knight.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/knight.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@dx = global [8 x i32] [i32 -2, i32 -2, i32 -1, i32 1, i32 2, i32 2, i32 1, i32 -1], align 4
@dy = global [8 x i32] [i32 -1, i32 1, i32 2, i32 2, i32 1, i32 -1, i32 -2, i32 -2], align 4
@.str = private unnamed_addr constant [25 x i8] c"\1B[H\1B[J\1B[%d;%dH\1B[32m[]\1B[m\00", align 1
@.str.1 = private unnamed_addr constant [6 x i8] c"\1B[%dH\00", align 1
@.str.2 = private unnamed_addr constant [11 x i8] c"\1B[%d;%dH[]\00", align 1
@.str.3 = private unnamed_addr constant [19 x i8] c"\1B[%d;%dH\1B[31m[]\1B[m\00", align 1
@__stdoutp = external global ptr, align 8
@.str.4 = private unnamed_addr constant [10 x i8] c"Success!\0A\00", align 1
@.str.5 = private unnamed_addr constant [27 x i8] c"Failed to find a solution\0A\00", align 1
@.str.6 = private unnamed_addr constant [35 x i8] c"Any key to try next start position\00", align 1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @init_board(i32 noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  store i32 %0, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %16 = load i32, ptr %5, align 4
  %17 = add nsw i32 %16, 4
  store i32 %17, ptr %14, align 4
  %18 = load i32, ptr %6, align 4
  %19 = add nsw i32 %18, 4
  store i32 %19, ptr %15, align 4
  %20 = load ptr, ptr %7, align 8
  %21 = load i32, ptr %15, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds ptr, ptr %20, i64 %22
  %24 = load ptr, ptr %7, align 8
  %25 = getelementptr inbounds ptr, ptr %24, i64 0
  store ptr %23, ptr %25, align 8
  %26 = load ptr, ptr %7, align 8
  %27 = getelementptr inbounds ptr, ptr %26, i64 0
  %28 = load ptr, ptr %27, align 8
  %29 = getelementptr inbounds i8, ptr %28, i64 2
  %30 = load ptr, ptr %8, align 8
  %31 = getelementptr inbounds ptr, ptr %30, i64 0
  store ptr %29, ptr %31, align 8
  store i32 1, ptr %9, align 4
  br label %32

32:                                               ; preds = %60, %4
  %33 = load i32, ptr %9, align 4
  %34 = load i32, ptr %15, align 4
  %35 = icmp slt i32 %33, %34
  br i1 %35, label %36, label %63

36:                                               ; preds = %32
  %37 = load ptr, ptr %7, align 8
  %38 = load i32, ptr %9, align 4
  %39 = sub nsw i32 %38, 1
  %40 = sext i32 %39 to i64
  %41 = getelementptr inbounds ptr, ptr %37, i64 %40
  %42 = load ptr, ptr %41, align 8
  %43 = load i32, ptr %14, align 4
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds i8, ptr %42, i64 %44
  %46 = load ptr, ptr %7, align 8
  %47 = load i32, ptr %9, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds ptr, ptr %46, i64 %48
  store ptr %45, ptr %49, align 8
  %50 = load ptr, ptr %7, align 8
  %51 = load i32, ptr %9, align 4
  %52 = sext i32 %51 to i64
  %53 = getelementptr inbounds ptr, ptr %50, i64 %52
  %54 = load ptr, ptr %53, align 8
  %55 = getelementptr inbounds i8, ptr %54, i64 2
  %56 = load ptr, ptr %8, align 8
  %57 = load i32, ptr %9, align 4
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds ptr, ptr %56, i64 %58
  store ptr %55, ptr %59, align 8
  br label %60

60:                                               ; preds = %36
  %61 = load i32, ptr %9, align 4
  %62 = add nsw i32 %61, 1
  store i32 %62, ptr %9, align 4
  br label %32

63:                                               ; preds = %32
  %64 = load ptr, ptr %7, align 8
  %65 = getelementptr inbounds ptr, ptr %64, i64 0
  %66 = load ptr, ptr %65, align 8
  %67 = load i32, ptr %14, align 4
  %68 = load i32, ptr %15, align 4
  %69 = mul nsw i32 %67, %68
  %70 = sext i32 %69 to i64
  %71 = load ptr, ptr %7, align 8
  %72 = getelementptr inbounds ptr, ptr %71, i64 0
  %73 = load ptr, ptr %72, align 8
  %74 = call i64 @llvm.objectsize.i64.p0(ptr %73, i1 false, i1 true, i1 false)
  %75 = call ptr @__memset_chk(ptr noundef %66, i32 noundef 255, i64 noundef %70, i64 noundef %74) #5
  store i32 0, ptr %9, align 4
  br label %76

76:                                               ; preds = %162, %63
  %77 = load i32, ptr %9, align 4
  %78 = load i32, ptr %6, align 4
  %79 = icmp slt i32 %77, %78
  br i1 %79, label %80, label %165

80:                                               ; preds = %76
  store i32 0, ptr %10, align 4
  br label %81

81:                                               ; preds = %158, %80
  %82 = load i32, ptr %10, align 4
  %83 = load i32, ptr %5, align 4
  %84 = icmp slt i32 %82, %83
  br i1 %84, label %85, label %161

85:                                               ; preds = %81
  store i32 0, ptr %11, align 4
  br label %86

86:                                               ; preds = %154, %85
  %87 = load i32, ptr %11, align 4
  %88 = icmp slt i32 %87, 8
  br i1 %88, label %89, label %157

89:                                               ; preds = %86
  %90 = load i32, ptr %10, align 4
  %91 = load i32, ptr %11, align 4
  %92 = sext i32 %91 to i64
  %93 = getelementptr inbounds [8 x i32], ptr @dx, i64 0, i64 %92
  %94 = load i32, ptr %93, align 4
  %95 = add nsw i32 %90, %94
  store i32 %95, ptr %12, align 4
  %96 = load i32, ptr %9, align 4
  %97 = load i32, ptr %11, align 4
  %98 = sext i32 %97 to i64
  %99 = getelementptr inbounds [8 x i32], ptr @dy, i64 0, i64 %98
  %100 = load i32, ptr %99, align 4
  %101 = add nsw i32 %96, %100
  store i32 %101, ptr %13, align 4
  %102 = load ptr, ptr %8, align 8
  %103 = load i32, ptr %9, align 4
  %104 = add nsw i32 %103, 2
  %105 = sext i32 %104 to i64
  %106 = getelementptr inbounds ptr, ptr %102, i64 %105
  %107 = load ptr, ptr %106, align 8
  %108 = load i32, ptr %10, align 4
  %109 = sext i32 %108 to i64
  %110 = getelementptr inbounds i8, ptr %107, i64 %109
  %111 = load i8, ptr %110, align 1
  %112 = zext i8 %111 to i32
  %113 = icmp eq i32 %112, 255
  br i1 %113, label %114, label %124

114:                                              ; preds = %89
  %115 = load ptr, ptr %8, align 8
  %116 = load i32, ptr %9, align 4
  %117 = add nsw i32 %116, 2
  %118 = sext i32 %117 to i64
  %119 = getelementptr inbounds ptr, ptr %115, i64 %118
  %120 = load ptr, ptr %119, align 8
  %121 = load i32, ptr %10, align 4
  %122 = sext i32 %121 to i64
  %123 = getelementptr inbounds i8, ptr %120, i64 %122
  store i8 0, ptr %123, align 1
  br label %124

124:                                              ; preds = %114, %89
  %125 = load i32, ptr %12, align 4
  %126 = icmp sge i32 %125, 0
  br i1 %126, label %127, label %138

127:                                              ; preds = %124
  %128 = load i32, ptr %12, align 4
  %129 = load i32, ptr %5, align 4
  %130 = icmp slt i32 %128, %129
  br i1 %130, label %131, label %138

131:                                              ; preds = %127
  %132 = load i32, ptr %13, align 4
  %133 = icmp sge i32 %132, 0
  br i1 %133, label %134, label %138

134:                                              ; preds = %131
  %135 = load i32, ptr %13, align 4
  %136 = load i32, ptr %6, align 4
  %137 = icmp slt i32 %135, %136
  br label %138

138:                                              ; preds = %134, %131, %127, %124
  %139 = phi i1 [ false, %131 ], [ false, %127 ], [ false, %124 ], [ %137, %134 ]
  %140 = zext i1 %139 to i32
  %141 = load ptr, ptr %8, align 8
  %142 = load i32, ptr %9, align 4
  %143 = add nsw i32 %142, 2
  %144 = sext i32 %143 to i64
  %145 = getelementptr inbounds ptr, ptr %141, i64 %144
  %146 = load ptr, ptr %145, align 8
  %147 = load i32, ptr %10, align 4
  %148 = sext i32 %147 to i64
  %149 = getelementptr inbounds i8, ptr %146, i64 %148
  %150 = load i8, ptr %149, align 1
  %151 = zext i8 %150 to i32
  %152 = add nsw i32 %151, %140
  %153 = trunc i32 %152 to i8
  store i8 %153, ptr %149, align 1
  br label %154

154:                                              ; preds = %138
  %155 = load i32, ptr %11, align 4
  %156 = add nsw i32 %155, 1
  store i32 %156, ptr %11, align 4
  br label %86

157:                                              ; preds = %86
  br label %158

158:                                              ; preds = %157
  %159 = load i32, ptr %10, align 4
  %160 = add nsw i32 %159, 1
  store i32 %160, ptr %10, align 4
  br label %81

161:                                              ; preds = %81
  br label %162

162:                                              ; preds = %161
  %163 = load i32, ptr %9, align 4
  %164 = add nsw i32 %163, 1
  store i32 %164, ptr %9, align 4
  br label %76

165:                                              ; preds = %76
  ret void
}

; Function Attrs: nounwind
declare ptr @__memset_chk(ptr noundef, i32 noundef, i64 noundef, i64 noundef) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.objectsize.i64.p0(ptr, i1 immarg, i1 immarg, i1 immarg) #2

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @walk_board(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4) #0 {
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  store i32 %0, ptr %6, align 4
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store ptr %4, ptr %10, align 8
  store i32 0, ptr %15, align 4
  %16 = load i32, ptr %9, align 4
  %17 = add nsw i32 %16, 1
  %18 = load i32, ptr %8, align 4
  %19 = mul nsw i32 2, %18
  %20 = add nsw i32 1, %19
  %21 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %17, i32 noundef %20)
  br label %22

22:                                               ; preds = %5, %137
  %23 = load ptr, ptr %10, align 8
  %24 = load i32, ptr %9, align 4
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds ptr, ptr %23, i64 %25
  %27 = load ptr, ptr %26, align 8
  %28 = load i32, ptr %8, align 4
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds i8, ptr %27, i64 %29
  store i8 -1, ptr %30, align 1
  store i32 0, ptr %11, align 4
  br label %31

31:                                               ; preds = %55, %22
  %32 = load i32, ptr %11, align 4
  %33 = icmp slt i32 %32, 8
  br i1 %33, label %34, label %58

34:                                               ; preds = %31
  %35 = load ptr, ptr %10, align 8
  %36 = load i32, ptr %9, align 4
  %37 = load i32, ptr %11, align 4
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds [8 x i32], ptr @dy, i64 0, i64 %38
  %40 = load i32, ptr %39, align 4
  %41 = add nsw i32 %36, %40
  %42 = sext i32 %41 to i64
  %43 = getelementptr inbounds ptr, ptr %35, i64 %42
  %44 = load ptr, ptr %43, align 8
  %45 = load i32, ptr %8, align 4
  %46 = load i32, ptr %11, align 4
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds [8 x i32], ptr @dx, i64 0, i64 %47
  %49 = load i32, ptr %48, align 4
  %50 = add nsw i32 %45, %49
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds i8, ptr %44, i64 %51
  %53 = load i8, ptr %52, align 1
  %54 = add i8 %53, -1
  store i8 %54, ptr %52, align 1
  br label %55

55:                                               ; preds = %34
  %56 = load i32, ptr %11, align 4
  %57 = add nsw i32 %56, 1
  store i32 %57, ptr %11, align 4
  br label %31

58:                                               ; preds = %31
  store i32 255, ptr %14, align 4
  store i32 0, ptr %11, align 4
  br label %59

59:                                               ; preds = %109, %58
  %60 = load i32, ptr %11, align 4
  %61 = icmp slt i32 %60, 8
  br i1 %61, label %62, label %112

62:                                               ; preds = %59
  %63 = load ptr, ptr %10, align 8
  %64 = load i32, ptr %9, align 4
  %65 = load i32, ptr %11, align 4
  %66 = sext i32 %65 to i64
  %67 = getelementptr inbounds [8 x i32], ptr @dy, i64 0, i64 %66
  %68 = load i32, ptr %67, align 4
  %69 = add nsw i32 %64, %68
  %70 = sext i32 %69 to i64
  %71 = getelementptr inbounds ptr, ptr %63, i64 %70
  %72 = load ptr, ptr %71, align 8
  %73 = load i32, ptr %8, align 4
  %74 = load i32, ptr %11, align 4
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds [8 x i32], ptr @dx, i64 0, i64 %75
  %77 = load i32, ptr %76, align 4
  %78 = add nsw i32 %73, %77
  %79 = sext i32 %78 to i64
  %80 = getelementptr inbounds i8, ptr %72, i64 %79
  %81 = load i8, ptr %80, align 1
  %82 = zext i8 %81 to i32
  %83 = load i32, ptr %14, align 4
  %84 = icmp slt i32 %82, %83
  br i1 %84, label %85, label %108

85:                                               ; preds = %62
  %86 = load i32, ptr %8, align 4
  %87 = load i32, ptr %11, align 4
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds [8 x i32], ptr @dx, i64 0, i64 %88
  %90 = load i32, ptr %89, align 4
  %91 = add nsw i32 %86, %90
  store i32 %91, ptr %12, align 4
  %92 = load i32, ptr %9, align 4
  %93 = load i32, ptr %11, align 4
  %94 = sext i32 %93 to i64
  %95 = getelementptr inbounds [8 x i32], ptr @dy, i64 0, i64 %94
  %96 = load i32, ptr %95, align 4
  %97 = add nsw i32 %92, %96
  store i32 %97, ptr %13, align 4
  %98 = load ptr, ptr %10, align 8
  %99 = load i32, ptr %13, align 4
  %100 = sext i32 %99 to i64
  %101 = getelementptr inbounds ptr, ptr %98, i64 %100
  %102 = load ptr, ptr %101, align 8
  %103 = load i32, ptr %12, align 4
  %104 = sext i32 %103 to i64
  %105 = getelementptr inbounds i8, ptr %102, i64 %104
  %106 = load i8, ptr %105, align 1
  %107 = zext i8 %106 to i32
  store i32 %107, ptr %14, align 4
  br label %108

108:                                              ; preds = %85, %62
  br label %109

109:                                              ; preds = %108
  %110 = load i32, ptr %11, align 4
  %111 = add nsw i32 %110, 1
  store i32 %111, ptr %11, align 4
  br label %59

112:                                              ; preds = %59
  %113 = load i32, ptr %14, align 4
  %114 = icmp sgt i32 %113, 7
  br i1 %114, label %115, label %126

115:                                              ; preds = %112
  %116 = load i32, ptr %7, align 4
  %117 = add nsw i32 %116, 2
  %118 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %117)
  %119 = load i32, ptr %15, align 4
  %120 = load i32, ptr %6, align 4
  %121 = load i32, ptr %7, align 4
  %122 = mul nsw i32 %120, %121
  %123 = sub nsw i32 %122, 1
  %124 = icmp eq i32 %119, %123
  %125 = zext i1 %124 to i32
  ret i32 %125

126:                                              ; preds = %112
  %127 = load i32, ptr %15, align 4
  %128 = add nsw i32 %127, 1
  store i32 %128, ptr %15, align 4
  %129 = icmp ne i32 %127, 0
  br i1 %129, label %130, label %137

130:                                              ; preds = %126
  %131 = load i32, ptr %9, align 4
  %132 = add nsw i32 %131, 1
  %133 = load i32, ptr %8, align 4
  %134 = mul nsw i32 2, %133
  %135 = add nsw i32 1, %134
  %136 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef %132, i32 noundef %135)
  br label %137

137:                                              ; preds = %130, %126
  %138 = load i32, ptr %12, align 4
  store i32 %138, ptr %8, align 4
  %139 = load i32, ptr %13, align 4
  store i32 %139, ptr %9, align 4
  %140 = load i32, ptr %9, align 4
  %141 = add nsw i32 %140, 1
  %142 = load i32, ptr %8, align 4
  %143 = mul nsw i32 2, %142
  %144 = add nsw i32 1, %143
  %145 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %141, i32 noundef %144)
  %146 = load ptr, ptr @__stdoutp, align 8
  %147 = call i32 @fflush(ptr noundef %146)
  %148 = call i32 @"\01_usleep"(i32 noundef 120000)
  br label %22
}

declare i32 @printf(ptr noundef, ...) #3

declare i32 @fflush(ptr noundef) #3

declare i32 @"\01_usleep"(i32 noundef) #3

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @solve(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  store i32 %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store i32 0, ptr %6, align 4
  store i32 0, ptr %7, align 4
  %10 = load i32, ptr %4, align 4
  %11 = add nsw i32 %10, 4
  %12 = load i32, ptr %5, align 4
  %13 = add nsw i32 %12, 4
  %14 = mul nsw i32 %11, %13
  %15 = sext i32 %14 to i64
  %16 = load i32, ptr %5, align 4
  %17 = add nsw i32 %16, 4
  %18 = sext i32 %17 to i64
  %19 = mul i64 8, %18
  %20 = add i64 %15, %19
  %21 = call ptr @malloc(i64 noundef %20) #6
  store ptr %21, ptr %8, align 8
  %22 = load i32, ptr %5, align 4
  %23 = add nsw i32 %22, 4
  %24 = sext i32 %23 to i64
  %25 = mul i64 %24, 8
  %26 = call ptr @malloc(i64 noundef %25) #6
  store ptr %26, ptr %9, align 8
  br label %27

27:                                               ; preds = %2, %56
  %28 = load i32, ptr %4, align 4
  %29 = load i32, ptr %5, align 4
  %30 = load ptr, ptr %8, align 8
  %31 = load ptr, ptr %9, align 8
  call void @init_board(i32 noundef %28, i32 noundef %29, ptr noundef %30, ptr noundef %31)
  %32 = load i32, ptr %4, align 4
  %33 = load i32, ptr %5, align 4
  %34 = load i32, ptr %6, align 4
  %35 = load i32, ptr %7, align 4
  %36 = load ptr, ptr %9, align 8
  %37 = getelementptr inbounds ptr, ptr %36, i64 2
  %38 = call i32 @walk_board(i32 noundef %32, i32 noundef %33, i32 noundef %34, i32 noundef %35, ptr noundef %37)
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %40, label %42

40:                                               ; preds = %27
  %41 = call i32 (ptr, ...) @printf(ptr noundef @.str.4)
  store i32 1, ptr %3, align 4
  br label %59

42:                                               ; preds = %27
  %43 = load i32, ptr %6, align 4
  %44 = add nsw i32 %43, 1
  store i32 %44, ptr %6, align 4
  %45 = load i32, ptr %4, align 4
  %46 = icmp sge i32 %44, %45
  br i1 %46, label %47, label %50

47:                                               ; preds = %42
  store i32 0, ptr %6, align 4
  %48 = load i32, ptr %7, align 4
  %49 = add nsw i32 %48, 1
  store i32 %49, ptr %7, align 4
  br label %50

50:                                               ; preds = %47, %42
  %51 = load i32, ptr %7, align 4
  %52 = load i32, ptr %5, align 4
  %53 = icmp sge i32 %51, %52
  br i1 %53, label %54, label %56

54:                                               ; preds = %50
  %55 = call i32 (ptr, ...) @printf(ptr noundef @.str.5)
  store i32 0, ptr %3, align 4
  br label %59

56:                                               ; preds = %50
  %57 = call i32 (ptr, ...) @printf(ptr noundef @.str.6)
  %58 = call i32 @getchar()
  br label %27

59:                                               ; preds = %54, %40
  %60 = load i32, ptr %3, align 4
  ret i32 %60
}

; Function Attrs: allocsize(0)
declare ptr @malloc(i64 noundef) #4

declare i32 @getchar() #3

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  %8 = load i32, ptr %4, align 4
  %9 = icmp slt i32 %8, 2
  br i1 %9, label %16, label %10

10:                                               ; preds = %2
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds ptr, ptr %11, i64 1
  %13 = load ptr, ptr %12, align 8
  %14 = call i32 @atoi(ptr noundef %13)
  store i32 %14, ptr %6, align 4
  %15 = icmp sle i32 %14, 0
  br i1 %15, label %16, label %17

16:                                               ; preds = %10, %2
  store i32 8, ptr %6, align 4
  br label %17

17:                                               ; preds = %16, %10
  %18 = load i32, ptr %4, align 4
  %19 = icmp slt i32 %18, 3
  br i1 %19, label %26, label %20

20:                                               ; preds = %17
  %21 = load ptr, ptr %5, align 8
  %22 = getelementptr inbounds ptr, ptr %21, i64 2
  %23 = load ptr, ptr %22, align 8
  %24 = call i32 @atoi(ptr noundef %23)
  store i32 %24, ptr %7, align 4
  %25 = icmp sle i32 %24, 0
  br i1 %25, label %26, label %28

26:                                               ; preds = %20, %17
  %27 = load i32, ptr %6, align 4
  store i32 %27, ptr %7, align 4
  br label %28

28:                                               ; preds = %26, %20
  %29 = load i32, ptr %6, align 4
  %30 = load i32, ptr %7, align 4
  %31 = call i32 @solve(i32 noundef %29, i32 noundef %30)
  ret i32 0
}

declare i32 @atoi(ptr noundef) #3

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #4 = { allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #5 = { nounwind }
attributes #6 = { allocsize(0) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
