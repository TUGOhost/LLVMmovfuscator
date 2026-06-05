; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/ray3.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/ray3.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

%union.anon = type { i32 }
%struct.vector = type { float, float, float }
%struct.ray = type { %struct.vector, %struct.vector }
%struct.sphere = type { %struct.vector, float, i32 }
%struct.light = type { %struct.vector, %struct.colour }
%struct.colour = type { float, float, float }
%struct.material = type { %struct.colour, float }

@.str = private unnamed_addr constant [2 x i8] c"w\00", align 1
@.str.1 = private unnamed_addr constant [13 x i8] c"P6 %d %d %d\0A\00", align 1
@.str.2 = private unnamed_addr constant [11 x i8] c" %d %%...\0D\00", align 1
@.str.3 = private unnamed_addr constant [10 x i8] c"image.ppm\00", align 1
@.str.4 = private unnamed_addr constant [30 x i8] c"complete! image in image.ppm\0A\00", align 1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define float @sqrt1(float noundef %0) #0 {
  %2 = alloca float, align 4
  %3 = alloca %union.anon, align 4
  store float %0, ptr %2, align 4
  %4 = load float, ptr %2, align 4
  store float %4, ptr %3, align 4
  %5 = load i32, ptr %3, align 4
  %6 = ashr i32 %5, 1
  %7 = add nsw i32 536870912, %6
  %8 = sub nsw i32 %7, 4194304
  store i32 %8, ptr %3, align 4
  %9 = load float, ptr %3, align 4
  %10 = load float, ptr %2, align 4
  %11 = load float, ptr %3, align 4
  %12 = fdiv float %10, %11
  %13 = fadd float %9, %12
  store float %13, ptr %3, align 4
  %14 = load float, ptr %3, align 4
  %15 = fmul float 2.500000e-01, %14
  %16 = load float, ptr %2, align 4
  %17 = load float, ptr %3, align 4
  %18 = fdiv float %16, %17
  %19 = fadd float %15, %18
  store float %19, ptr %3, align 4
  %20 = load float, ptr %3, align 4
  ret float %20
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define %struct.vector @vectorSub(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca %struct.vector, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds nuw %struct.vector, ptr %6, i32 0, i32 0
  %8 = load float, ptr %7, align 4
  %9 = load ptr, ptr %5, align 8
  %10 = getelementptr inbounds nuw %struct.vector, ptr %9, i32 0, i32 0
  %11 = load float, ptr %10, align 4
  %12 = fsub float %8, %11
  %13 = getelementptr inbounds nuw %struct.vector, ptr %3, i32 0, i32 0
  store float %12, ptr %13, align 4
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds nuw %struct.vector, ptr %14, i32 0, i32 1
  %16 = load float, ptr %15, align 4
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds nuw %struct.vector, ptr %17, i32 0, i32 1
  %19 = load float, ptr %18, align 4
  %20 = fsub float %16, %19
  %21 = getelementptr inbounds nuw %struct.vector, ptr %3, i32 0, i32 1
  store float %20, ptr %21, align 4
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds nuw %struct.vector, ptr %22, i32 0, i32 2
  %24 = load float, ptr %23, align 4
  %25 = load ptr, ptr %5, align 8
  %26 = getelementptr inbounds nuw %struct.vector, ptr %25, i32 0, i32 2
  %27 = load float, ptr %26, align 4
  %28 = fsub float %24, %27
  %29 = getelementptr inbounds nuw %struct.vector, ptr %3, i32 0, i32 2
  store float %28, ptr %29, align 4
  %30 = load %struct.vector, ptr %3, align 4
  ret %struct.vector %30
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define float @vectorDot(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %struct.vector, ptr %5, i32 0, i32 0
  %7 = load float, ptr %6, align 4
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds nuw %struct.vector, ptr %8, i32 0, i32 0
  %10 = load float, ptr %9, align 4
  %11 = fmul float %7, %10
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %struct.vector, ptr %12, i32 0, i32 1
  %14 = load float, ptr %13, align 4
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds nuw %struct.vector, ptr %15, i32 0, i32 1
  %17 = load float, ptr %16, align 4
  %18 = fmul float %14, %17
  %19 = fadd float %11, %18
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds nuw %struct.vector, ptr %20, i32 0, i32 2
  %22 = load float, ptr %21, align 4
  %23 = load ptr, ptr %4, align 8
  %24 = getelementptr inbounds nuw %struct.vector, ptr %23, i32 0, i32 2
  %25 = load float, ptr %24, align 4
  %26 = fmul float %22, %25
  %27 = fadd float %19, %26
  ret float %27
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define %struct.vector @vectorScale(float noundef %0, ptr noundef %1) #0 {
  %3 = alloca %struct.vector, align 4
  %4 = alloca float, align 4
  %5 = alloca ptr, align 8
  store float %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %struct.vector, ptr %6, i32 0, i32 0
  %8 = load float, ptr %7, align 4
  %9 = load float, ptr %4, align 4
  %10 = fmul float %8, %9
  %11 = getelementptr inbounds nuw %struct.vector, ptr %3, i32 0, i32 0
  store float %10, ptr %11, align 4
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds nuw %struct.vector, ptr %12, i32 0, i32 1
  %14 = load float, ptr %13, align 4
  %15 = load float, ptr %4, align 4
  %16 = fmul float %14, %15
  %17 = getelementptr inbounds nuw %struct.vector, ptr %3, i32 0, i32 1
  store float %16, ptr %17, align 4
  %18 = load ptr, ptr %5, align 8
  %19 = getelementptr inbounds nuw %struct.vector, ptr %18, i32 0, i32 2
  %20 = load float, ptr %19, align 4
  %21 = load float, ptr %4, align 4
  %22 = fmul float %20, %21
  %23 = getelementptr inbounds nuw %struct.vector, ptr %3, i32 0, i32 2
  store float %22, ptr %23, align 4
  %24 = load %struct.vector, ptr %3, align 4
  ret %struct.vector %24
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define %struct.vector @vectorAdd(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca %struct.vector, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds nuw %struct.vector, ptr %6, i32 0, i32 0
  %8 = load float, ptr %7, align 4
  %9 = load ptr, ptr %5, align 8
  %10 = getelementptr inbounds nuw %struct.vector, ptr %9, i32 0, i32 0
  %11 = load float, ptr %10, align 4
  %12 = fadd float %8, %11
  %13 = getelementptr inbounds nuw %struct.vector, ptr %3, i32 0, i32 0
  store float %12, ptr %13, align 4
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds nuw %struct.vector, ptr %14, i32 0, i32 1
  %16 = load float, ptr %15, align 4
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds nuw %struct.vector, ptr %17, i32 0, i32 1
  %19 = load float, ptr %18, align 4
  %20 = fadd float %16, %19
  %21 = getelementptr inbounds nuw %struct.vector, ptr %3, i32 0, i32 1
  store float %20, ptr %21, align 4
  %22 = load ptr, ptr %4, align 8
  %23 = getelementptr inbounds nuw %struct.vector, ptr %22, i32 0, i32 2
  %24 = load float, ptr %23, align 4
  %25 = load ptr, ptr %5, align 8
  %26 = getelementptr inbounds nuw %struct.vector, ptr %25, i32 0, i32 2
  %27 = load float, ptr %26, align 4
  %28 = fadd float %24, %27
  %29 = getelementptr inbounds nuw %struct.vector, ptr %3, i32 0, i32 2
  store float %28, ptr %29, align 4
  %30 = load %struct.vector, ptr %3, align 4
  ret %struct.vector %30
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define signext i8 @intersectRaySphere(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i8, align 1
  %8 = alloca float, align 4
  %9 = alloca %struct.vector, align 4
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i8 0, ptr %7, align 1
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds nuw %struct.ray, ptr %16, i32 0, i32 1
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds nuw %struct.ray, ptr %18, i32 0, i32 1
  %20 = call float @vectorDot(ptr noundef %17, ptr noundef %19)
  store float %20, ptr %8, align 4
  %21 = load ptr, ptr %4, align 8
  %22 = getelementptr inbounds nuw %struct.ray, ptr %21, i32 0, i32 0
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds nuw %struct.sphere, ptr %23, i32 0, i32 0
  %25 = call %struct.vector @vectorSub(ptr noundef %22, ptr noundef %24)
  %26 = getelementptr inbounds nuw %struct.vector, ptr %9, i32 0, i32 0
  %27 = extractvalue %struct.vector %25, 0
  store float %27, ptr %26, align 4
  %28 = getelementptr inbounds nuw %struct.vector, ptr %9, i32 0, i32 1
  %29 = extractvalue %struct.vector %25, 1
  store float %29, ptr %28, align 4
  %30 = getelementptr inbounds nuw %struct.vector, ptr %9, i32 0, i32 2
  %31 = extractvalue %struct.vector %25, 2
  store float %31, ptr %30, align 4
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds nuw %struct.ray, ptr %32, i32 0, i32 1
  %34 = call float @vectorDot(ptr noundef %33, ptr noundef %9)
  %35 = fmul float 2.000000e+00, %34
  store float %35, ptr %10, align 4
  %36 = call float @vectorDot(ptr noundef %9, ptr noundef %9)
  %37 = load ptr, ptr %5, align 8
  %38 = getelementptr inbounds nuw %struct.sphere, ptr %37, i32 0, i32 1
  %39 = load float, ptr %38, align 4
  %40 = load ptr, ptr %5, align 8
  %41 = getelementptr inbounds nuw %struct.sphere, ptr %40, i32 0, i32 1
  %42 = load float, ptr %41, align 4
  %43 = fmul float %39, %42
  %44 = fsub float %36, %43
  store float %44, ptr %11, align 4
  %45 = load float, ptr %10, align 4
  %46 = load float, ptr %10, align 4
  %47 = fmul float %45, %46
  %48 = load float, ptr %8, align 4
  %49 = fmul float 4.000000e+00, %48
  %50 = load float, ptr %11, align 4
  %51 = fmul float %49, %50
  %52 = fsub float %47, %51
  store float %52, ptr %12, align 4
  %53 = load float, ptr %12, align 4
  %54 = fcmp olt float %53, 0.000000e+00
  br i1 %54, label %55, label %56

55:                                               ; preds = %3
  store i8 0, ptr %7, align 1
  br label %87

56:                                               ; preds = %3
  %57 = load float, ptr %12, align 4
  %58 = call float @sqrt1(float noundef %57)
  store float %58, ptr %13, align 4
  %59 = load float, ptr %10, align 4
  %60 = fneg float %59
  %61 = load float, ptr %13, align 4
  %62 = fadd float %60, %61
  %63 = fdiv float %62, 2.000000e+00
  store float %63, ptr %14, align 4
  %64 = load float, ptr %10, align 4
  %65 = fneg float %64
  %66 = load float, ptr %13, align 4
  %67 = fsub float %65, %66
  %68 = fdiv float %67, 2.000000e+00
  store float %68, ptr %15, align 4
  %69 = load float, ptr %14, align 4
  %70 = load float, ptr %15, align 4
  %71 = fcmp ogt float %69, %70
  br i1 %71, label %72, label %74

72:                                               ; preds = %56
  %73 = load float, ptr %15, align 4
  store float %73, ptr %14, align 4
  br label %74

74:                                               ; preds = %72, %56
  %75 = load float, ptr %14, align 4
  %76 = fcmp ogt float %75, 0x3F50624DE0000000
  br i1 %76, label %77, label %85

77:                                               ; preds = %74
  %78 = load float, ptr %14, align 4
  %79 = load ptr, ptr %6, align 8
  %80 = load float, ptr %79, align 4
  %81 = fcmp olt float %78, %80
  br i1 %81, label %82, label %85

82:                                               ; preds = %77
  %83 = load float, ptr %14, align 4
  %84 = load ptr, ptr %6, align 8
  store float %83, ptr %84, align 4
  store i8 1, ptr %7, align 1
  br label %86

85:                                               ; preds = %77, %74
  store i8 0, ptr %7, align 1
  br label %86

86:                                               ; preds = %85, %82
  br label %87

87:                                               ; preds = %86, %55
  %88 = load i8, ptr %7, align 1
  ret i8 %88
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @saveppm(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i32 %2, ptr %7, align 4
  store i32 %3, ptr %8, align 4
  %10 = load ptr, ptr %5, align 8
  %11 = call ptr @"\01_fopen"(ptr noundef %10, ptr noundef @.str)
  store ptr %11, ptr %9, align 8
  %12 = load ptr, ptr %9, align 8
  %13 = load i32, ptr %7, align 4
  %14 = load i32, ptr %8, align 4
  %15 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %12, ptr noundef @.str.1, i32 noundef %13, i32 noundef %14, i32 noundef 255) #4
  %16 = load ptr, ptr %6, align 8
  %17 = load i32, ptr %7, align 4
  %18 = load i32, ptr %8, align 4
  %19 = mul nsw i32 %17, %18
  %20 = sext i32 %19 to i64
  %21 = load ptr, ptr %9, align 8
  %22 = call i64 @"\01_fwrite"(ptr noundef %16, i64 noundef 3, i64 noundef %20, ptr noundef %21)
  %23 = load ptr, ptr %9, align 8
  %24 = call i32 @fclose(ptr noundef %23)
  ret void
}

declare ptr @"\01_fopen"(ptr noundef, ptr noundef) #1

; Function Attrs: nounwind
declare i32 @fprintf(ptr noundef, ptr noundef, ...) #2

declare i64 @"\01_fwrite"(ptr noundef, i64 noundef, i64 noundef, ptr noundef) #1

declare i32 @fclose(ptr noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca %struct.ray, align 4
  %8 = alloca [14400 x i8], align 1
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca [3 x %struct.light], align 4
  %12 = alloca [3 x %struct.sphere], align 4
  %13 = alloca [3 x %struct.material], align 4
  %14 = alloca float, align 4
  %15 = alloca float, align 4
  %16 = alloca float, align 4
  %17 = alloca i32, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca %struct.vector, align 4
  %21 = alloca float, align 4
  %22 = alloca i32, align 4
  %23 = alloca %struct.vector, align 4
  %24 = alloca %struct.vector, align 4
  %25 = alloca %struct.vector, align 4
  %26 = alloca float, align 4
  %27 = alloca %struct.material, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca %struct.vector, align 4
  %31 = alloca %struct.vector, align 4
  %32 = alloca %struct.vector, align 4
  %33 = alloca %struct.vector, align 4
  %34 = alloca float, align 4
  %35 = alloca i8, align 1
  %36 = alloca i32, align 4
  %37 = alloca %struct.ray, align 4
  %38 = alloca %struct.light, align 4
  %39 = alloca %struct.vector, align 4
  %40 = alloca %struct.vector, align 4
  %41 = alloca float, align 4
  %42 = alloca %struct.vector, align 4
  %43 = alloca %struct.vector, align 4
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  store i32 0, ptr %6, align 4
  %44 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 0
  %45 = getelementptr inbounds nuw %struct.material, ptr %44, i32 0, i32 0
  %46 = getelementptr inbounds nuw %struct.colour, ptr %45, i32 0, i32 0
  store float 1.000000e+00, ptr %46, align 4
  %47 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 0
  %48 = getelementptr inbounds nuw %struct.material, ptr %47, i32 0, i32 0
  %49 = getelementptr inbounds nuw %struct.colour, ptr %48, i32 0, i32 1
  store float 0.000000e+00, ptr %49, align 4
  %50 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 0
  %51 = getelementptr inbounds nuw %struct.material, ptr %50, i32 0, i32 0
  %52 = getelementptr inbounds nuw %struct.colour, ptr %51, i32 0, i32 2
  store float 0.000000e+00, ptr %52, align 4
  %53 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 0
  %54 = getelementptr inbounds nuw %struct.material, ptr %53, i32 0, i32 1
  store float 0x3FC99999A0000000, ptr %54, align 4
  %55 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 1
  %56 = getelementptr inbounds nuw %struct.material, ptr %55, i32 0, i32 0
  %57 = getelementptr inbounds nuw %struct.colour, ptr %56, i32 0, i32 0
  store float 0.000000e+00, ptr %57, align 4
  %58 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 1
  %59 = getelementptr inbounds nuw %struct.material, ptr %58, i32 0, i32 0
  %60 = getelementptr inbounds nuw %struct.colour, ptr %59, i32 0, i32 1
  store float 1.000000e+00, ptr %60, align 4
  %61 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 1
  %62 = getelementptr inbounds nuw %struct.material, ptr %61, i32 0, i32 0
  %63 = getelementptr inbounds nuw %struct.colour, ptr %62, i32 0, i32 2
  store float 0.000000e+00, ptr %63, align 4
  %64 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 1
  %65 = getelementptr inbounds nuw %struct.material, ptr %64, i32 0, i32 1
  store float 5.000000e-01, ptr %65, align 4
  %66 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 2
  %67 = getelementptr inbounds nuw %struct.material, ptr %66, i32 0, i32 0
  %68 = getelementptr inbounds nuw %struct.colour, ptr %67, i32 0, i32 0
  store float 0.000000e+00, ptr %68, align 4
  %69 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 2
  %70 = getelementptr inbounds nuw %struct.material, ptr %69, i32 0, i32 0
  %71 = getelementptr inbounds nuw %struct.colour, ptr %70, i32 0, i32 1
  store float 0.000000e+00, ptr %71, align 4
  %72 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 2
  %73 = getelementptr inbounds nuw %struct.material, ptr %72, i32 0, i32 0
  %74 = getelementptr inbounds nuw %struct.colour, ptr %73, i32 0, i32 2
  store float 1.000000e+00, ptr %74, align 4
  %75 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 2
  %76 = getelementptr inbounds nuw %struct.material, ptr %75, i32 0, i32 1
  store float 0x3FECCCCCC0000000, ptr %76, align 4
  %77 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 0
  %78 = getelementptr inbounds nuw %struct.sphere, ptr %77, i32 0, i32 0
  %79 = getelementptr inbounds nuw %struct.vector, ptr %78, i32 0, i32 0
  store float 2.000000e+01, ptr %79, align 4
  %80 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 0
  %81 = getelementptr inbounds nuw %struct.sphere, ptr %80, i32 0, i32 0
  %82 = getelementptr inbounds nuw %struct.vector, ptr %81, i32 0, i32 1
  store float 3.000000e+01, ptr %82, align 4
  %83 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 0
  %84 = getelementptr inbounds nuw %struct.sphere, ptr %83, i32 0, i32 0
  %85 = getelementptr inbounds nuw %struct.vector, ptr %84, i32 0, i32 2
  store float 0.000000e+00, ptr %85, align 4
  %86 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 0
  %87 = getelementptr inbounds nuw %struct.sphere, ptr %86, i32 0, i32 1
  store float 1.000000e+01, ptr %87, align 4
  %88 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 0
  %89 = getelementptr inbounds nuw %struct.sphere, ptr %88, i32 0, i32 2
  store i32 0, ptr %89, align 4
  %90 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 1
  %91 = getelementptr inbounds nuw %struct.sphere, ptr %90, i32 0, i32 0
  %92 = getelementptr inbounds nuw %struct.vector, ptr %91, i32 0, i32 0
  store float 4.000000e+01, ptr %92, align 4
  %93 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 1
  %94 = getelementptr inbounds nuw %struct.sphere, ptr %93, i32 0, i32 0
  %95 = getelementptr inbounds nuw %struct.vector, ptr %94, i32 0, i32 1
  store float 4.000000e+01, ptr %95, align 4
  %96 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 1
  %97 = getelementptr inbounds nuw %struct.sphere, ptr %96, i32 0, i32 0
  %98 = getelementptr inbounds nuw %struct.vector, ptr %97, i32 0, i32 2
  store float 0.000000e+00, ptr %98, align 4
  %99 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 1
  %100 = getelementptr inbounds nuw %struct.sphere, ptr %99, i32 0, i32 1
  store float 1.000000e+01, ptr %100, align 4
  %101 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 1
  %102 = getelementptr inbounds nuw %struct.sphere, ptr %101, i32 0, i32 2
  store i32 1, ptr %102, align 4
  %103 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 2
  %104 = getelementptr inbounds nuw %struct.sphere, ptr %103, i32 0, i32 0
  %105 = getelementptr inbounds nuw %struct.vector, ptr %104, i32 0, i32 0
  store float 5.000000e+01, ptr %105, align 4
  %106 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 2
  %107 = getelementptr inbounds nuw %struct.sphere, ptr %106, i32 0, i32 0
  %108 = getelementptr inbounds nuw %struct.vector, ptr %107, i32 0, i32 1
  store float 1.400000e+01, ptr %108, align 4
  %109 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 2
  %110 = getelementptr inbounds nuw %struct.sphere, ptr %109, i32 0, i32 0
  %111 = getelementptr inbounds nuw %struct.vector, ptr %110, i32 0, i32 2
  store float 0.000000e+00, ptr %111, align 4
  %112 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 2
  %113 = getelementptr inbounds nuw %struct.sphere, ptr %112, i32 0, i32 1
  store float 1.000000e+01, ptr %113, align 4
  %114 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 2
  %115 = getelementptr inbounds nuw %struct.sphere, ptr %114, i32 0, i32 2
  store i32 2, ptr %115, align 4
  %116 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 0
  %117 = getelementptr inbounds nuw %struct.light, ptr %116, i32 0, i32 0
  %118 = getelementptr inbounds nuw %struct.vector, ptr %117, i32 0, i32 0
  store float 0.000000e+00, ptr %118, align 4
  %119 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 0
  %120 = getelementptr inbounds nuw %struct.light, ptr %119, i32 0, i32 0
  %121 = getelementptr inbounds nuw %struct.vector, ptr %120, i32 0, i32 1
  store float 2.400000e+01, ptr %121, align 4
  %122 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 0
  %123 = getelementptr inbounds nuw %struct.light, ptr %122, i32 0, i32 0
  %124 = getelementptr inbounds nuw %struct.vector, ptr %123, i32 0, i32 2
  store float -1.000000e+01, ptr %124, align 4
  %125 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 0
  %126 = getelementptr inbounds nuw %struct.light, ptr %125, i32 0, i32 1
  %127 = getelementptr inbounds nuw %struct.colour, ptr %126, i32 0, i32 0
  store float 1.000000e+00, ptr %127, align 4
  %128 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 0
  %129 = getelementptr inbounds nuw %struct.light, ptr %128, i32 0, i32 1
  %130 = getelementptr inbounds nuw %struct.colour, ptr %129, i32 0, i32 1
  store float 1.000000e+00, ptr %130, align 4
  %131 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 0
  %132 = getelementptr inbounds nuw %struct.light, ptr %131, i32 0, i32 1
  %133 = getelementptr inbounds nuw %struct.colour, ptr %132, i32 0, i32 2
  store float 1.000000e+00, ptr %133, align 4
  %134 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 1
  %135 = getelementptr inbounds nuw %struct.light, ptr %134, i32 0, i32 0
  %136 = getelementptr inbounds nuw %struct.vector, ptr %135, i32 0, i32 0
  store float 3.200000e+02, ptr %136, align 4
  %137 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 1
  %138 = getelementptr inbounds nuw %struct.light, ptr %137, i32 0, i32 0
  %139 = getelementptr inbounds nuw %struct.vector, ptr %138, i32 0, i32 1
  store float 3.000000e+02, ptr %139, align 4
  %140 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 1
  %141 = getelementptr inbounds nuw %struct.light, ptr %140, i32 0, i32 0
  %142 = getelementptr inbounds nuw %struct.vector, ptr %141, i32 0, i32 2
  store float -1.000000e+02, ptr %142, align 4
  %143 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 1
  %144 = getelementptr inbounds nuw %struct.light, ptr %143, i32 0, i32 1
  %145 = getelementptr inbounds nuw %struct.colour, ptr %144, i32 0, i32 0
  store float 0x3FE3333340000000, ptr %145, align 4
  %146 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 1
  %147 = getelementptr inbounds nuw %struct.light, ptr %146, i32 0, i32 1
  %148 = getelementptr inbounds nuw %struct.colour, ptr %147, i32 0, i32 1
  store float 0x3FE6666660000000, ptr %148, align 4
  %149 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 1
  %150 = getelementptr inbounds nuw %struct.light, ptr %149, i32 0, i32 1
  %151 = getelementptr inbounds nuw %struct.colour, ptr %150, i32 0, i32 2
  store float 1.000000e+00, ptr %151, align 4
  %152 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 2
  %153 = getelementptr inbounds nuw %struct.light, ptr %152, i32 0, i32 0
  %154 = getelementptr inbounds nuw %struct.vector, ptr %153, i32 0, i32 0
  store float 6.000000e+01, ptr %154, align 4
  %155 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 2
  %156 = getelementptr inbounds nuw %struct.light, ptr %155, i32 0, i32 0
  %157 = getelementptr inbounds nuw %struct.vector, ptr %156, i32 0, i32 1
  store float 0.000000e+00, ptr %157, align 4
  %158 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 2
  %159 = getelementptr inbounds nuw %struct.light, ptr %158, i32 0, i32 0
  %160 = getelementptr inbounds nuw %struct.vector, ptr %159, i32 0, i32 2
  store float -1.000000e+01, ptr %160, align 4
  %161 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 2
  %162 = getelementptr inbounds nuw %struct.light, ptr %161, i32 0, i32 1
  %163 = getelementptr inbounds nuw %struct.colour, ptr %162, i32 0, i32 0
  store float 0x3FD3333340000000, ptr %163, align 4
  %164 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 2
  %165 = getelementptr inbounds nuw %struct.light, ptr %164, i32 0, i32 1
  %166 = getelementptr inbounds nuw %struct.colour, ptr %165, i32 0, i32 1
  store float 5.000000e-01, ptr %166, align 4
  %167 = getelementptr inbounds [3 x %struct.light], ptr %11, i64 0, i64 2
  %168 = getelementptr inbounds nuw %struct.light, ptr %167, i32 0, i32 1
  %169 = getelementptr inbounds nuw %struct.colour, ptr %168, i32 0, i32 2
  store float 1.000000e+00, ptr %169, align 4
  store i32 0, ptr %10, align 4
  br label %170

170:                                              ; preds = %461, %2
  %171 = load i32, ptr %10, align 4
  %172 = icmp slt i32 %171, 60
  br i1 %172, label %173, label %464

173:                                              ; preds = %170
  store i32 0, ptr %9, align 4
  br label %174

174:                                              ; preds = %457, %173
  %175 = load i32, ptr %9, align 4
  %176 = icmp slt i32 %175, 80
  br i1 %176, label %177, label %460

177:                                              ; preds = %174
  store float 0.000000e+00, ptr %14, align 4
  store float 0.000000e+00, ptr %15, align 4
  store float 0.000000e+00, ptr %16, align 4
  store i32 0, ptr %17, align 4
  store float 1.000000e+00, ptr %18, align 4
  %178 = load i32, ptr %6, align 4
  %179 = add nsw i32 %178, 1
  store i32 %179, ptr %6, align 4
  %180 = mul nsw i32 %179, 100
  %181 = sdiv i32 %180, 4800
  %182 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef %181)
  %183 = load i32, ptr %9, align 4
  %184 = sitofp i32 %183 to float
  %185 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 0
  %186 = getelementptr inbounds nuw %struct.vector, ptr %185, i32 0, i32 0
  store float %184, ptr %186, align 4
  %187 = load i32, ptr %10, align 4
  %188 = sitofp i32 %187 to float
  %189 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 0
  %190 = getelementptr inbounds nuw %struct.vector, ptr %189, i32 0, i32 1
  store float %188, ptr %190, align 4
  %191 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 0
  %192 = getelementptr inbounds nuw %struct.vector, ptr %191, i32 0, i32 2
  store float -2.000000e+03, ptr %192, align 4
  %193 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %194 = getelementptr inbounds nuw %struct.vector, ptr %193, i32 0, i32 0
  store float 0.000000e+00, ptr %194, align 4
  %195 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %196 = getelementptr inbounds nuw %struct.vector, ptr %195, i32 0, i32 1
  store float 0.000000e+00, ptr %196, align 4
  %197 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %198 = getelementptr inbounds nuw %struct.vector, ptr %197, i32 0, i32 2
  store float 1.000000e+00, ptr %198, align 4
  br label %199

199:                                              ; preds = %400, %177
  store float 2.000000e+04, ptr %21, align 4
  store i32 -1, ptr %22, align 4
  store i32 0, ptr %29, align 4
  br label %200

200:                                              ; preds = %212, %199
  %201 = load i32, ptr %29, align 4
  %202 = icmp ult i32 %201, 3
  br i1 %202, label %203, label %215

203:                                              ; preds = %200
  %204 = load i32, ptr %29, align 4
  %205 = zext i32 %204 to i64
  %206 = getelementptr inbounds nuw [3 x %struct.sphere], ptr %12, i64 0, i64 %205
  %207 = call signext i8 @intersectRaySphere(ptr noundef %7, ptr noundef %206, ptr noundef %21)
  %208 = icmp ne i8 %207, 0
  br i1 %208, label %209, label %211

209:                                              ; preds = %203
  %210 = load i32, ptr %29, align 4
  store i32 %210, ptr %22, align 4
  br label %211

211:                                              ; preds = %209, %203
  br label %212

212:                                              ; preds = %211
  %213 = load i32, ptr %29, align 4
  %214 = add i32 %213, 1
  store i32 %214, ptr %29, align 4
  br label %200

215:                                              ; preds = %200
  %216 = load i32, ptr %22, align 4
  %217 = icmp eq i32 %216, -1
  br i1 %217, label %218, label %219

218:                                              ; preds = %215
  br label %402

219:                                              ; preds = %215
  %220 = load float, ptr %21, align 4
  %221 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %222 = call %struct.vector @vectorScale(float noundef %220, ptr noundef %221)
  %223 = getelementptr inbounds nuw %struct.vector, ptr %30, i32 0, i32 0
  %224 = extractvalue %struct.vector %222, 0
  store float %224, ptr %223, align 4
  %225 = getelementptr inbounds nuw %struct.vector, ptr %30, i32 0, i32 1
  %226 = extractvalue %struct.vector %222, 1
  store float %226, ptr %225, align 4
  %227 = getelementptr inbounds nuw %struct.vector, ptr %30, i32 0, i32 2
  %228 = extractvalue %struct.vector %222, 2
  store float %228, ptr %227, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %23, ptr align 4 %30, i64 12, i1 false)
  %229 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 0
  %230 = call %struct.vector @vectorAdd(ptr noundef %229, ptr noundef %23)
  %231 = getelementptr inbounds nuw %struct.vector, ptr %31, i32 0, i32 0
  %232 = extractvalue %struct.vector %230, 0
  store float %232, ptr %231, align 4
  %233 = getelementptr inbounds nuw %struct.vector, ptr %31, i32 0, i32 1
  %234 = extractvalue %struct.vector %230, 1
  store float %234, ptr %233, align 4
  %235 = getelementptr inbounds nuw %struct.vector, ptr %31, i32 0, i32 2
  %236 = extractvalue %struct.vector %230, 2
  store float %236, ptr %235, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %24, ptr align 4 %31, i64 12, i1 false)
  %237 = load i32, ptr %22, align 4
  %238 = sext i32 %237 to i64
  %239 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 %238
  %240 = getelementptr inbounds nuw %struct.sphere, ptr %239, i32 0, i32 0
  %241 = call %struct.vector @vectorSub(ptr noundef %24, ptr noundef %240)
  %242 = getelementptr inbounds nuw %struct.vector, ptr %32, i32 0, i32 0
  %243 = extractvalue %struct.vector %241, 0
  store float %243, ptr %242, align 4
  %244 = getelementptr inbounds nuw %struct.vector, ptr %32, i32 0, i32 1
  %245 = extractvalue %struct.vector %241, 1
  store float %245, ptr %244, align 4
  %246 = getelementptr inbounds nuw %struct.vector, ptr %32, i32 0, i32 2
  %247 = extractvalue %struct.vector %241, 2
  store float %247, ptr %246, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %25, ptr align 4 %32, i64 12, i1 false)
  %248 = call float @vectorDot(ptr noundef %25, ptr noundef %25)
  store float %248, ptr %26, align 4
  %249 = load float, ptr %26, align 4
  %250 = fcmp oeq float %249, 0.000000e+00
  br i1 %250, label %251, label %252

251:                                              ; preds = %219
  br label %402

252:                                              ; preds = %219
  %253 = load float, ptr %26, align 4
  %254 = call float @sqrt1(float noundef %253)
  %255 = fdiv float 1.000000e+00, %254
  store float %255, ptr %26, align 4
  %256 = load float, ptr %26, align 4
  %257 = call %struct.vector @vectorScale(float noundef %256, ptr noundef %25)
  %258 = getelementptr inbounds nuw %struct.vector, ptr %33, i32 0, i32 0
  %259 = extractvalue %struct.vector %257, 0
  store float %259, ptr %258, align 4
  %260 = getelementptr inbounds nuw %struct.vector, ptr %33, i32 0, i32 1
  %261 = extractvalue %struct.vector %257, 1
  store float %261, ptr %260, align 4
  %262 = getelementptr inbounds nuw %struct.vector, ptr %33, i32 0, i32 2
  %263 = extractvalue %struct.vector %257, 2
  store float %263, ptr %262, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %25, ptr align 4 %33, i64 12, i1 false)
  %264 = load i32, ptr %22, align 4
  %265 = sext i32 %264 to i64
  %266 = getelementptr inbounds [3 x %struct.sphere], ptr %12, i64 0, i64 %265
  %267 = getelementptr inbounds nuw %struct.sphere, ptr %266, i32 0, i32 2
  %268 = load i32, ptr %267, align 4
  %269 = sext i32 %268 to i64
  %270 = getelementptr inbounds [3 x %struct.material], ptr %13, i64 0, i64 %269
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %27, ptr align 4 %270, i64 16, i1 false)
  store i32 0, ptr %28, align 4
  br label %271

271:                                              ; preds = %363, %252
  %272 = load i32, ptr %28, align 4
  %273 = icmp ult i32 %272, 3
  br i1 %273, label %274, label %366

274:                                              ; preds = %271
  %275 = load i32, ptr %28, align 4
  %276 = zext i32 %275 to i64
  %277 = getelementptr inbounds nuw [3 x %struct.light], ptr %11, i64 0, i64 %276
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %38, ptr align 4 %277, i64 24, i1 false)
  %278 = getelementptr inbounds nuw %struct.light, ptr %38, i32 0, i32 0
  %279 = call %struct.vector @vectorSub(ptr noundef %278, ptr noundef %24)
  %280 = getelementptr inbounds nuw %struct.vector, ptr %39, i32 0, i32 0
  %281 = extractvalue %struct.vector %279, 0
  store float %281, ptr %280, align 4
  %282 = getelementptr inbounds nuw %struct.vector, ptr %39, i32 0, i32 1
  %283 = extractvalue %struct.vector %279, 1
  store float %283, ptr %282, align 4
  %284 = getelementptr inbounds nuw %struct.vector, ptr %39, i32 0, i32 2
  %285 = extractvalue %struct.vector %279, 2
  store float %285, ptr %284, align 4
  %286 = call float @vectorDot(ptr noundef %25, ptr noundef %39)
  %287 = fcmp ole float %286, 0.000000e+00
  br i1 %287, label %288, label %289

288:                                              ; preds = %274
  br label %363

289:                                              ; preds = %274
  %290 = call float @vectorDot(ptr noundef %39, ptr noundef %39)
  %291 = call float @sqrt1(float noundef %290)
  store float %291, ptr %34, align 4
  %292 = load float, ptr %34, align 4
  %293 = fcmp ole float %292, 0.000000e+00
  br i1 %293, label %294, label %295

294:                                              ; preds = %289
  br label %363

295:                                              ; preds = %289
  %296 = getelementptr inbounds nuw %struct.ray, ptr %37, i32 0, i32 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %296, ptr align 4 %24, i64 12, i1 false)
  %297 = getelementptr inbounds nuw %struct.ray, ptr %37, i32 0, i32 1
  %298 = load float, ptr %34, align 4
  %299 = fdiv float 1.000000e+00, %298
  %300 = call %struct.vector @vectorScale(float noundef %299, ptr noundef %39)
  %301 = getelementptr inbounds nuw %struct.vector, ptr %40, i32 0, i32 0
  %302 = extractvalue %struct.vector %300, 0
  store float %302, ptr %301, align 4
  %303 = getelementptr inbounds nuw %struct.vector, ptr %40, i32 0, i32 1
  %304 = extractvalue %struct.vector %300, 1
  store float %304, ptr %303, align 4
  %305 = getelementptr inbounds nuw %struct.vector, ptr %40, i32 0, i32 2
  %306 = extractvalue %struct.vector %300, 2
  store float %306, ptr %305, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %297, ptr align 4 %40, i64 12, i1 false)
  store i8 0, ptr %35, align 1
  store i32 0, ptr %36, align 4
  br label %307

307:                                              ; preds = %318, %295
  %308 = load i32, ptr %36, align 4
  %309 = icmp ult i32 %308, 3
  br i1 %309, label %310, label %321

310:                                              ; preds = %307
  %311 = load i32, ptr %36, align 4
  %312 = zext i32 %311 to i64
  %313 = getelementptr inbounds nuw [3 x %struct.sphere], ptr %12, i64 0, i64 %312
  %314 = call signext i8 @intersectRaySphere(ptr noundef %37, ptr noundef %313, ptr noundef %34)
  %315 = icmp ne i8 %314, 0
  br i1 %315, label %316, label %317

316:                                              ; preds = %310
  store i8 1, ptr %35, align 1
  br label %321

317:                                              ; preds = %310
  br label %318

318:                                              ; preds = %317
  %319 = load i32, ptr %36, align 4
  %320 = add i32 %319, 1
  store i32 %320, ptr %36, align 4
  br label %307

321:                                              ; preds = %316, %307
  %322 = load i8, ptr %35, align 1
  %323 = icmp ne i8 %322, 0
  br i1 %323, label %362, label %324

324:                                              ; preds = %321
  %325 = getelementptr inbounds nuw %struct.ray, ptr %37, i32 0, i32 1
  %326 = call float @vectorDot(ptr noundef %325, ptr noundef %25)
  %327 = load float, ptr %18, align 4
  %328 = fmul float %326, %327
  store float %328, ptr %41, align 4
  %329 = load float, ptr %41, align 4
  %330 = getelementptr inbounds nuw %struct.light, ptr %38, i32 0, i32 1
  %331 = getelementptr inbounds nuw %struct.colour, ptr %330, i32 0, i32 0
  %332 = load float, ptr %331, align 4
  %333 = fmul float %329, %332
  %334 = getelementptr inbounds nuw %struct.material, ptr %27, i32 0, i32 0
  %335 = getelementptr inbounds nuw %struct.colour, ptr %334, i32 0, i32 0
  %336 = load float, ptr %335, align 4
  %337 = fmul float %333, %336
  %338 = load float, ptr %14, align 4
  %339 = fadd float %338, %337
  store float %339, ptr %14, align 4
  %340 = load float, ptr %41, align 4
  %341 = getelementptr inbounds nuw %struct.light, ptr %38, i32 0, i32 1
  %342 = getelementptr inbounds nuw %struct.colour, ptr %341, i32 0, i32 1
  %343 = load float, ptr %342, align 4
  %344 = fmul float %340, %343
  %345 = getelementptr inbounds nuw %struct.material, ptr %27, i32 0, i32 0
  %346 = getelementptr inbounds nuw %struct.colour, ptr %345, i32 0, i32 1
  %347 = load float, ptr %346, align 4
  %348 = fmul float %344, %347
  %349 = load float, ptr %15, align 4
  %350 = fadd float %349, %348
  store float %350, ptr %15, align 4
  %351 = load float, ptr %41, align 4
  %352 = getelementptr inbounds nuw %struct.light, ptr %38, i32 0, i32 1
  %353 = getelementptr inbounds nuw %struct.colour, ptr %352, i32 0, i32 2
  %354 = load float, ptr %353, align 4
  %355 = fmul float %351, %354
  %356 = getelementptr inbounds nuw %struct.material, ptr %27, i32 0, i32 0
  %357 = getelementptr inbounds nuw %struct.colour, ptr %356, i32 0, i32 2
  %358 = load float, ptr %357, align 4
  %359 = fmul float %355, %358
  %360 = load float, ptr %16, align 4
  %361 = fadd float %360, %359
  store float %361, ptr %16, align 4
  br label %362

362:                                              ; preds = %324, %321
  br label %363

363:                                              ; preds = %362, %294, %288
  %364 = load i32, ptr %28, align 4
  %365 = add i32 %364, 1
  store i32 %365, ptr %28, align 4
  br label %271

366:                                              ; preds = %271
  %367 = getelementptr inbounds nuw %struct.material, ptr %27, i32 0, i32 1
  %368 = load float, ptr %367, align 4
  %369 = load float, ptr %18, align 4
  %370 = fmul float %369, %368
  store float %370, ptr %18, align 4
  %371 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %371, ptr align 4 %24, i64 12, i1 false)
  %372 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %373 = call float @vectorDot(ptr noundef %372, ptr noundef %25)
  %374 = fmul float 2.000000e+00, %373
  store float %374, ptr %19, align 4
  %375 = load float, ptr %19, align 4
  %376 = call %struct.vector @vectorScale(float noundef %375, ptr noundef %25)
  %377 = getelementptr inbounds nuw %struct.vector, ptr %42, i32 0, i32 0
  %378 = extractvalue %struct.vector %376, 0
  store float %378, ptr %377, align 4
  %379 = getelementptr inbounds nuw %struct.vector, ptr %42, i32 0, i32 1
  %380 = extractvalue %struct.vector %376, 1
  store float %380, ptr %379, align 4
  %381 = getelementptr inbounds nuw %struct.vector, ptr %42, i32 0, i32 2
  %382 = extractvalue %struct.vector %376, 2
  store float %382, ptr %381, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %20, ptr align 4 %42, i64 12, i1 false)
  %383 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %384 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %385 = call %struct.vector @vectorSub(ptr noundef %384, ptr noundef %20)
  %386 = getelementptr inbounds nuw %struct.vector, ptr %43, i32 0, i32 0
  %387 = extractvalue %struct.vector %385, 0
  store float %387, ptr %386, align 4
  %388 = getelementptr inbounds nuw %struct.vector, ptr %43, i32 0, i32 1
  %389 = extractvalue %struct.vector %385, 1
  store float %389, ptr %388, align 4
  %390 = getelementptr inbounds nuw %struct.vector, ptr %43, i32 0, i32 2
  %391 = extractvalue %struct.vector %385, 2
  store float %391, ptr %390, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %383, ptr align 4 %43, i64 12, i1 false)
  %392 = load i32, ptr %17, align 4
  %393 = add nsw i32 %392, 1
  store i32 %393, ptr %17, align 4
  br label %394

394:                                              ; preds = %366
  %395 = load float, ptr %18, align 4
  %396 = fcmp ogt float %395, 0.000000e+00
  br i1 %396, label %397, label %400

397:                                              ; preds = %394
  %398 = load i32, ptr %17, align 4
  %399 = icmp slt i32 %398, 15
  br label %400

400:                                              ; preds = %397, %394
  %401 = phi i1 [ false, %394 ], [ %399, %397 ]
  br i1 %401, label %199, label %402

402:                                              ; preds = %400, %251, %218
  %403 = load float, ptr %14, align 4
  %404 = fmul float %403, 2.550000e+02
  %405 = fcmp olt float %404, 2.550000e+02
  br i1 %405, label %406, label %409

406:                                              ; preds = %402
  %407 = load float, ptr %14, align 4
  %408 = fmul float %407, 2.550000e+02
  br label %410

409:                                              ; preds = %402
  br label %410

410:                                              ; preds = %409, %406
  %411 = phi float [ %408, %406 ], [ 2.550000e+02, %409 ]
  %412 = fptoui float %411 to i8
  %413 = load i32, ptr %9, align 4
  %414 = load i32, ptr %10, align 4
  %415 = mul nsw i32 %414, 80
  %416 = add nsw i32 %413, %415
  %417 = mul nsw i32 %416, 3
  %418 = add nsw i32 %417, 0
  %419 = sext i32 %418 to i64
  %420 = getelementptr inbounds [14400 x i8], ptr %8, i64 0, i64 %419
  store i8 %412, ptr %420, align 1
  %421 = load float, ptr %15, align 4
  %422 = fmul float %421, 2.550000e+02
  %423 = fcmp olt float %422, 2.550000e+02
  br i1 %423, label %424, label %427

424:                                              ; preds = %410
  %425 = load float, ptr %15, align 4
  %426 = fmul float %425, 2.550000e+02
  br label %428

427:                                              ; preds = %410
  br label %428

428:                                              ; preds = %427, %424
  %429 = phi float [ %426, %424 ], [ 2.550000e+02, %427 ]
  %430 = fptoui float %429 to i8
  %431 = load i32, ptr %9, align 4
  %432 = load i32, ptr %10, align 4
  %433 = mul nsw i32 %432, 80
  %434 = add nsw i32 %431, %433
  %435 = mul nsw i32 %434, 3
  %436 = add nsw i32 %435, 1
  %437 = sext i32 %436 to i64
  %438 = getelementptr inbounds [14400 x i8], ptr %8, i64 0, i64 %437
  store i8 %430, ptr %438, align 1
  %439 = load float, ptr %16, align 4
  %440 = fmul float %439, 2.550000e+02
  %441 = fcmp olt float %440, 2.550000e+02
  br i1 %441, label %442, label %445

442:                                              ; preds = %428
  %443 = load float, ptr %16, align 4
  %444 = fmul float %443, 2.550000e+02
  br label %446

445:                                              ; preds = %428
  br label %446

446:                                              ; preds = %445, %442
  %447 = phi float [ %444, %442 ], [ 2.550000e+02, %445 ]
  %448 = fptoui float %447 to i8
  %449 = load i32, ptr %9, align 4
  %450 = load i32, ptr %10, align 4
  %451 = mul nsw i32 %450, 80
  %452 = add nsw i32 %449, %451
  %453 = mul nsw i32 %452, 3
  %454 = add nsw i32 %453, 2
  %455 = sext i32 %454 to i64
  %456 = getelementptr inbounds [14400 x i8], ptr %8, i64 0, i64 %455
  store i8 %448, ptr %456, align 1
  br label %457

457:                                              ; preds = %446
  %458 = load i32, ptr %9, align 4
  %459 = add nsw i32 %458, 1
  store i32 %459, ptr %9, align 4
  br label %174

460:                                              ; preds = %174
  br label %461

461:                                              ; preds = %460
  %462 = load i32, ptr %10, align 4
  %463 = add nsw i32 %462, 1
  store i32 %463, ptr %10, align 4
  br label %170

464:                                              ; preds = %170
  %465 = getelementptr inbounds [14400 x i8], ptr %8, i64 0, i64 0
  call void @saveppm(ptr noundef @.str.3, ptr noundef %465, i32 noundef 80, i32 noundef 60)
  %466 = call i32 (ptr, ...) @printf(ptr noundef @.str.4)
  ret i32 0
}

declare i32 @printf(ptr noundef, ...) #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #3 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
