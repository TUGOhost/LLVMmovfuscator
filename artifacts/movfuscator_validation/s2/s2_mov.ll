; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/s2/s2.ll'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/s2.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [6 x i8] c"%.3d\0A\00", align 1
@arm_lite_block_table_main = private global [13 x ptr] [ptr @main, ptr blockaddress(@main, %9), ptr blockaddress(@main, %14), ptr blockaddress(@main, %15), ptr blockaddress(@main, %20), ptr blockaddress(@main, %21), ptr blockaddress(@main, %26), ptr blockaddress(@main, %28), ptr blockaddress(@main, %33), ptr blockaddress(@main, %51), ptr blockaddress(@main, %63), ptr blockaddress(@main, %64), ptr blockaddress(@main, %85)]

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
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 1) #2
  br label %9

9:                                                ; preds = %15, %0
  %10 = load i32, ptr %3, align 4
  %11 = load i32, ptr %4, align 4
  %12 = icmp slt i32 %10, %11
  %13 = zext i1 %12 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %13, i32 4, i32 2) #2
  br i1 %12, label %14, label %20

14:                                               ; preds = %9
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #2
  br label %15

15:                                               ; preds = %14
  %16 = load i32, ptr %3, align 4
  %17 = add i32 %16, 1
  store i32 %17, ptr %3, align 4
  %18 = sext i32 %16 to i64
  %19 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 %18
  store i32 14, ptr %19, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 1) #2
  br label %9

20:                                               ; preds = %9
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 5) #2
  br label %21

21:                                               ; preds = %64, %20
  %22 = load i32, ptr %7, align 4
  %23 = add i32 %22, -1
  store i32 %23, ptr %7, align 4
  %24 = icmp ne i32 %22, 0
  %25 = zext i1 %24 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %25, i32 12, i32 6) #2
  br i1 %24, label %26, label %85

26:                                               ; preds = %21
  store i32 0, ptr %5, align 4
  %27 = load i32, ptr %4, align 4
  store i32 %27, ptr %8, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 7) #2
  br label %28

28:                                               ; preds = %51, %26
  %29 = load i32, ptr %8, align 4
  %30 = add i32 %29, -1
  store i32 %30, ptr %8, align 4
  %31 = icmp ne i32 %30, 0
  %32 = zext i1 %31 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %32, i32 10, i32 8) #2
  br i1 %31, label %33, label %63

33:                                               ; preds = %28
  %34 = load i32, ptr %8, align 4
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 %35
  %37 = load i32, ptr %36, align 4
  %38 = load i32, ptr %2, align 4
  %39 = mul i32 %37, %38
  %40 = load i32, ptr %5, align 4
  %41 = add i32 %40, %39
  store i32 %41, ptr %5, align 4
  %42 = load i32, ptr %8, align 4
  %43 = mul i32 100, %42
  store i32 %43, ptr %3, align 4
  %44 = icmp eq i32 %43, 0
  %45 = select i1 %44, i32 1, i32 %43
  %46 = srem i32 %41, %45
  %47 = select i1 %44, i32 0, i32 %46
  %48 = load i32, ptr %8, align 4
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 %49
  store i32 %47, ptr %50, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 9) #2
  br label %51

51:                                               ; preds = %33
  %52 = load i32, ptr %3, align 4
  %53 = load i32, ptr %5, align 4
  %54 = icmp eq i32 %52, 0
  %55 = select i1 %54, i32 1, i32 %52
  %56 = sdiv i32 %53, %55
  %57 = select i1 %54, i32 0, i32 %56
  store i32 %57, ptr %5, align 4
  %58 = load i32, ptr %8, align 4
  %59 = mul i32 2, %58
  %60 = sub i32 %59, 1
  %61 = load i32, ptr %5, align 4
  %62 = mul i32 %61, %60
  store i32 %62, ptr %5, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 7) #2
  br label %28

63:                                               ; preds = %28
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 11) #2
  br label %64

64:                                               ; preds = %63
  %65 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 0
  %66 = load i32, ptr %65, align 4
  %67 = load i32, ptr %2, align 4
  %68 = mul i32 %66, %67
  %69 = load i32, ptr %5, align 4
  %70 = add i32 %69, %68
  store i32 %70, ptr %5, align 4
  %71 = load i32, ptr %5, align 4
  %72 = load i32, ptr %2, align 4
  %73 = icmp eq i32 %72, 0
  %74 = select i1 %73, i32 1, i32 %72
  %75 = sdiv i32 %71, %74
  %76 = select i1 %73, i32 0, i32 %75
  %77 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %76)
  %78 = load i32, ptr %5, align 4
  %79 = load i32, ptr %2, align 4
  %80 = icmp eq i32 %79, 0
  %81 = select i1 %80, i32 1, i32 %79
  %82 = srem i32 %78, %81
  %83 = select i1 %80, i32 0, i32 %82
  %84 = getelementptr inbounds [1414 x i32], ptr %6, i64 0, i64 0
  store i32 %83, ptr %84, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 5) #2
  br label %21

85:                                               ; preds = %21
  %86 = load i32, ptr %1, align 4
  ret i32 %86
}

declare i32 @printf(ptr noundef, ...) #1

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #2 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
