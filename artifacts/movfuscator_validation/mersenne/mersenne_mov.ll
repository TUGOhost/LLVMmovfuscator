; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/mersenne/mersenne.ll'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/mersenne.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [23 x i8] c"2^%d - 1 = 0 (mod %d)\0A\00", align 1
@arm_lite_block_table_isPrime = private global [13 x ptr] [ptr @isPrime, ptr blockaddress(@isPrime, %10), ptr blockaddress(@isPrime, %14), ptr blockaddress(@isPrime, %20), ptr blockaddress(@isPrime, %24), ptr blockaddress(@isPrime, %25), ptr blockaddress(@isPrime, %32), ptr blockaddress(@isPrime, %41), ptr blockaddress(@isPrime, %42), ptr blockaddress(@isPrime, %53), ptr blockaddress(@isPrime, %54), ptr blockaddress(@isPrime, %57), ptr blockaddress(@isPrime, %58)]
@arm_lite_block_table_main = private global [21 x ptr] [ptr @main, ptr blockaddress(@main, %11), ptr blockaddress(@main, %12), ptr blockaddress(@main, %14), ptr blockaddress(@main, %18), ptr blockaddress(@main, %21), ptr blockaddress(@main, %25), ptr blockaddress(@main, %27), ptr blockaddress(@main, %31), ptr blockaddress(@main, %44), ptr blockaddress(@main, %47), ptr blockaddress(@main, %52), ptr blockaddress(@main, %56), ptr blockaddress(@main, %57), ptr blockaddress(@main, %60), ptr blockaddress(@main, %64), ptr blockaddress(@main, %69), ptr blockaddress(@main, %70), ptr blockaddress(@main, %71), ptr blockaddress(@main, %72), ptr blockaddress(@main, %76)]

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @isPrime(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 5, ptr %4, align 4
  %5 = load i32, ptr %3, align 4
  %6 = srem i32 %5, 2
  %7 = select i1 false, i32 0, i32 %6
  %8 = icmp eq i32 %7, 0
  %9 = zext i1 %8 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 %9, i32 2, i32 1) #2
  br i1 %8, label %10, label %14

10:                                               ; preds = %1
  %11 = load i32, ptr %3, align 4
  %12 = icmp eq i32 %11, 2
  %13 = zext i1 %12 to i32
  store i32 %13, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 12) #2
  br label %58

14:                                               ; preds = %1
  %15 = load i32, ptr %3, align 4
  %16 = srem i32 %15, 3
  %17 = select i1 false, i32 0, i32 %16
  %18 = icmp eq i32 %17, 0
  %19 = zext i1 %18 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 %19, i32 4, i32 3) #2
  br i1 %18, label %20, label %24

20:                                               ; preds = %14
  %21 = load i32, ptr %3, align 4
  %22 = icmp eq i32 %21, 3
  %23 = zext i1 %22 to i32
  store i32 %23, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 12) #2
  br label %58

24:                                               ; preds = %14
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 5) #2
  br label %25

25:                                               ; preds = %54, %24
  %26 = load i32, ptr %4, align 4
  %27 = load i32, ptr %4, align 4
  %28 = mul i32 %26, %27
  %29 = load i32, ptr %3, align 4
  %30 = icmp sle i32 %28, %29
  %31 = zext i1 %30 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 %31, i32 11, i32 6) #2
  br i1 %30, label %32, label %57

32:                                               ; preds = %25
  %33 = load i32, ptr %3, align 4
  %34 = load i32, ptr %4, align 4
  %35 = icmp eq i32 %34, 0
  %36 = select i1 %35, i32 1, i32 %34
  %37 = srem i32 %33, %36
  %38 = select i1 %35, i32 0, i32 %37
  %39 = icmp eq i32 %38, 0
  %40 = zext i1 %39 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 %40, i32 8, i32 7) #2
  br i1 %39, label %41, label %42

41:                                               ; preds = %32
  store i32 0, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 12) #2
  br label %58

42:                                               ; preds = %32
  %43 = load i32, ptr %4, align 4
  %44 = add i32 %43, 2
  store i32 %44, ptr %4, align 4
  %45 = load i32, ptr %3, align 4
  %46 = load i32, ptr %4, align 4
  %47 = icmp eq i32 %46, 0
  %48 = select i1 %47, i32 1, i32 %46
  %49 = srem i32 %45, %48
  %50 = select i1 %47, i32 0, i32 %49
  %51 = icmp eq i32 %50, 0
  %52 = zext i1 %51 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 %52, i32 10, i32 9) #2
  br i1 %51, label %53, label %54

53:                                               ; preds = %42
  store i32 0, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 12) #2
  br label %58

54:                                               ; preds = %42
  %55 = load i32, ptr %4, align 4
  %56 = add i32 %55, 4
  store i32 %56, ptr %4, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 5) #2
  br label %25

57:                                               ; preds = %25
  store i32 1, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_isPrime, i32 12) #2
  br label %58

58:                                               ; preds = %57, %53, %41, %20, %10
  %59 = load i32, ptr %2, align 4
  ret i32 %59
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
  %10 = zext i1 %9 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %10, i32 1, i32 2) #2
  br i1 %9, label %12, label %11

11:                                               ; preds = %0
  store i32 1, ptr %1, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 20) #2
  br label %76

12:                                               ; preds = %0
  %13 = load i32, ptr %6, align 4
  store i32 %13, ptr %5, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #2
  br label %14

14:                                               ; preds = %18, %12
  %15 = load i32, ptr %5, align 4
  %16 = icmp sgt i32 %15, 0
  %17 = zext i1 %16 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %17, i32 5, i32 4) #2
  br i1 %16, label %18, label %21

18:                                               ; preds = %14
  %19 = load i32, ptr %5, align 4
  %20 = shl i32 %19, 1
  store i32 %20, ptr %5, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #2
  br label %14

21:                                               ; preds = %14
  %22 = load i32, ptr %6, align 4
  %23 = mul i32 2, %22
  %24 = add i32 %23, 1
  store i32 %24, ptr %3, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 6) #2
  br label %25

25:                                               ; preds = %71, %21
  %26 = load i32, ptr %5, align 4
  store i32 %26, ptr %4, align 4
  store i32 1, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 7) #2
  br label %27

27:                                               ; preds = %57, %25
  %28 = load i32, ptr %4, align 4
  %29 = icmp ne i32 %28, 0
  %30 = zext i1 %29 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %30, i32 14, i32 8) #2
  br i1 %29, label %31, label %60

31:                                               ; preds = %27
  %32 = load i32, ptr %2, align 4
  %33 = sext i32 %32 to i64
  %34 = load i32, ptr %2, align 4
  %35 = sext i32 %34 to i64
  %36 = mul nsw i64 %33, %35
  %37 = load i32, ptr %3, align 4
  %38 = sext i32 %37 to i64
  %39 = srem i64 %36, %38
  %40 = trunc i64 %39 to i32
  store i32 %40, ptr %2, align 4
  %41 = load i32, ptr %4, align 4
  %42 = icmp slt i32 %41, 0
  %43 = zext i1 %42 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %43, i32 10, i32 9) #2
  br i1 %42, label %44, label %47

44:                                               ; preds = %31
  %45 = load i32, ptr %2, align 4
  %46 = mul i32 %45, 2
  store i32 %46, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 10) #2
  br label %47

47:                                               ; preds = %44, %31
  %48 = load i32, ptr %2, align 4
  %49 = load i32, ptr %3, align 4
  %50 = icmp sgt i32 %48, %49
  %51 = zext i1 %50 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %51, i32 12, i32 11) #2
  br i1 %50, label %52, label %56

52:                                               ; preds = %47
  %53 = load i32, ptr %3, align 4
  %54 = load i32, ptr %2, align 4
  %55 = sub i32 %54, %53
  store i32 %55, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 12) #2
  br label %56

56:                                               ; preds = %52, %47
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 13) #2
  br label %57

57:                                               ; preds = %56
  %58 = load i32, ptr %4, align 4
  %59 = shl i32 %58, 1
  store i32 %59, ptr %4, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 7) #2
  br label %27

60:                                               ; preds = %27
  %61 = load i32, ptr %2, align 4
  %62 = icmp ne i32 %61, 1
  %63 = zext i1 %62 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %63, i32 16, i32 15) #2
  br i1 %62, label %64, label %69

64:                                               ; preds = %60
  %65 = load i32, ptr %6, align 4
  %66 = mul i32 2, %65
  %67 = load i32, ptr %3, align 4
  %68 = add i32 %67, %66
  store i32 %68, ptr %3, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 17) #2
  br label %70

69:                                               ; preds = %60
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 19) #2
  br label %72

70:                                               ; preds = %64
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 18) #2
  br label %71

71:                                               ; preds = %70
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 1, i32 19, i32 6) #2
  br i1 true, label %25, label %72

72:                                               ; preds = %71, %69
  %73 = load i32, ptr %6, align 4
  %74 = load i32, ptr %3, align 4
  %75 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %73, i32 noundef %74)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 20) #2
  br label %76

76:                                               ; preds = %72, %11
  %77 = load i32, ptr %1, align 4
  ret i32 %77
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
