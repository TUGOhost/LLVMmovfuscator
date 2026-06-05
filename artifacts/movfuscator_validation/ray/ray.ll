; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/ray/ray_compat.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/ray/ray_compat.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

%struct.vector = type { float, float, float }
%struct.ray = type { %struct.vector, %struct.vector }
%struct.sphere = type { %struct.vector, float }

@.str = private unnamed_addr constant [3 x i8] c"++\00", align 1
@.str.1 = private unnamed_addr constant [3 x i8] c"--\00", align 1
@.str.2 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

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
define signext i8 @intersectRaySphere(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i8, align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca float, align 4
  %7 = alloca %struct.vector, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %11 = load ptr, ptr %4, align 8
  %12 = getelementptr inbounds nuw %struct.ray, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds nuw %struct.ray, ptr %13, i32 0, i32 1
  %15 = call float @vectorDot(ptr noundef %12, ptr noundef %14)
  store float %15, ptr %6, align 4
  %16 = load ptr, ptr %4, align 8
  %17 = getelementptr inbounds nuw %struct.ray, ptr %16, i32 0, i32 0
  %18 = load ptr, ptr %5, align 8
  %19 = getelementptr inbounds nuw %struct.sphere, ptr %18, i32 0, i32 0
  %20 = call %struct.vector @vectorSub(ptr noundef %17, ptr noundef %19)
  %21 = getelementptr inbounds nuw %struct.vector, ptr %7, i32 0, i32 0
  %22 = extractvalue %struct.vector %20, 0
  store float %22, ptr %21, align 4
  %23 = getelementptr inbounds nuw %struct.vector, ptr %7, i32 0, i32 1
  %24 = extractvalue %struct.vector %20, 1
  store float %24, ptr %23, align 4
  %25 = getelementptr inbounds nuw %struct.vector, ptr %7, i32 0, i32 2
  %26 = extractvalue %struct.vector %20, 2
  store float %26, ptr %25, align 4
  %27 = load ptr, ptr %4, align 8
  %28 = getelementptr inbounds nuw %struct.ray, ptr %27, i32 0, i32 1
  %29 = call float @vectorDot(ptr noundef %28, ptr noundef %7)
  %30 = fmul float 2.000000e+00, %29
  store float %30, ptr %8, align 4
  %31 = call float @vectorDot(ptr noundef %7, ptr noundef %7)
  %32 = load ptr, ptr %5, align 8
  %33 = getelementptr inbounds nuw %struct.sphere, ptr %32, i32 0, i32 1
  %34 = load float, ptr %33, align 4
  %35 = load ptr, ptr %5, align 8
  %36 = getelementptr inbounds nuw %struct.sphere, ptr %35, i32 0, i32 1
  %37 = load float, ptr %36, align 4
  %38 = fmul float %34, %37
  %39 = fsub float %31, %38
  store float %39, ptr %9, align 4
  %40 = load float, ptr %8, align 4
  %41 = load float, ptr %8, align 4
  %42 = fmul float %40, %41
  %43 = load float, ptr %6, align 4
  %44 = fmul float 4.000000e+00, %43
  %45 = load float, ptr %9, align 4
  %46 = fmul float %44, %45
  %47 = fsub float %42, %46
  store float %47, ptr %10, align 4
  %48 = load float, ptr %10, align 4
  %49 = fcmp olt float %48, 0.000000e+00
  br i1 %49, label %50, label %51

50:                                               ; preds = %2
  store i8 0, ptr %3, align 1
  br label %52

51:                                               ; preds = %2
  store i8 1, ptr %3, align 1
  br label %52

52:                                               ; preds = %51, %50
  %53 = load i8, ptr %3, align 1
  ret i8 %53
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca %struct.sphere, align 4
  %7 = alloca %struct.ray, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i8, align 1
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  %11 = getelementptr inbounds nuw %struct.sphere, ptr %6, i32 0, i32 0
  %12 = getelementptr inbounds nuw %struct.vector, ptr %11, i32 0, i32 0
  store float 2.000000e+01, ptr %12, align 4
  %13 = getelementptr inbounds nuw %struct.sphere, ptr %6, i32 0, i32 0
  %14 = getelementptr inbounds nuw %struct.vector, ptr %13, i32 0, i32 1
  store float 2.000000e+01, ptr %14, align 4
  %15 = getelementptr inbounds nuw %struct.sphere, ptr %6, i32 0, i32 0
  %16 = getelementptr inbounds nuw %struct.vector, ptr %15, i32 0, i32 2
  store float 2.000000e+01, ptr %16, align 4
  %17 = getelementptr inbounds nuw %struct.sphere, ptr %6, i32 0, i32 1
  store float 1.000000e+01, ptr %17, align 4
  %18 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %19 = getelementptr inbounds nuw %struct.vector, ptr %18, i32 0, i32 0
  store float 0.000000e+00, ptr %19, align 4
  %20 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %21 = getelementptr inbounds nuw %struct.vector, ptr %20, i32 0, i32 1
  store float 0.000000e+00, ptr %21, align 4
  %22 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 1
  %23 = getelementptr inbounds nuw %struct.vector, ptr %22, i32 0, i32 2
  store float 1.000000e+00, ptr %23, align 4
  %24 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 0
  %25 = getelementptr inbounds nuw %struct.vector, ptr %24, i32 0, i32 2
  store float 0.000000e+00, ptr %25, align 4
  store i32 0, ptr %9, align 4
  br label %26

26:                                               ; preds = %55, %2
  %27 = load i32, ptr %9, align 4
  %28 = icmp slt i32 %27, 40
  br i1 %28, label %29, label %58

29:                                               ; preds = %26
  %30 = load i32, ptr %9, align 4
  %31 = sitofp i32 %30 to float
  %32 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 0
  %33 = getelementptr inbounds nuw %struct.vector, ptr %32, i32 0, i32 1
  store float %31, ptr %33, align 4
  store i32 0, ptr %8, align 4
  br label %34

34:                                               ; preds = %50, %29
  %35 = load i32, ptr %8, align 4
  %36 = icmp slt i32 %35, 40
  br i1 %36, label %37, label %53

37:                                               ; preds = %34
  %38 = load i32, ptr %8, align 4
  %39 = sitofp i32 %38 to float
  %40 = getelementptr inbounds nuw %struct.ray, ptr %7, i32 0, i32 0
  %41 = getelementptr inbounds nuw %struct.vector, ptr %40, i32 0, i32 0
  store float %39, ptr %41, align 4
  %42 = call signext i8 @intersectRaySphere(ptr noundef %7, ptr noundef %6)
  store i8 %42, ptr %10, align 1
  %43 = load i8, ptr %10, align 1
  %44 = icmp ne i8 %43, 0
  br i1 %44, label %45, label %47

45:                                               ; preds = %37
  %46 = call i32 (ptr, ...) @printf(ptr noundef @.str)
  br label %49

47:                                               ; preds = %37
  %48 = call i32 (ptr, ...) @printf(ptr noundef @.str.1)
  br label %49

49:                                               ; preds = %47, %45
  br label %50

50:                                               ; preds = %49
  %51 = load i32, ptr %8, align 4
  %52 = add nsw i32 %51, 1
  store i32 %52, ptr %8, align 4
  br label %34

53:                                               ; preds = %34
  %54 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  br label %55

55:                                               ; preds = %53
  %56 = load i32, ptr %9, align 4
  %57 = add nsw i32 %56, 1
  store i32 %57, ptr %9, align 4
  br label %26

58:                                               ; preds = %26
  %59 = load i32, ptr %3, align 4
  ret i32 %59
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
