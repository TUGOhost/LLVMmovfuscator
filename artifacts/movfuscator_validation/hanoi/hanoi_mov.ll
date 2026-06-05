; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/hanoi/hanoi.ll'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/hanoi.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

%struct.tower = type { ptr, i32 }

@.str = private unnamed_addr constant [9 x i8] c"\1B[%d;%dH\00", align 1
@height = global i32 0, align 4
@.str.1 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@t = global [3 x ptr] zeroinitializer, align 8
@.str.2 = private unnamed_addr constant [3 x i8] c"==\00", align 1
@__stdoutp = external global ptr, align 8
@.str.3 = private unnamed_addr constant [3 x i8] c"  \00", align 1
@.str.4 = private unnamed_addr constant [7 x i8] c"\1B[H\1B[J\00", align 1
@.str.5 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@arm_lite_block_table_new_tower = private global [1 x ptr] [ptr @new_tower]
@arm_lite_block_table_text = private global [4 x ptr] [ptr @text, ptr blockaddress(@text, %22), ptr blockaddress(@text, %27), ptr blockaddress(@text, %30)]
@arm_lite_block_table_add_disk = private global [1 x ptr] [ptr @add_disk]
@arm_lite_block_table_remove_disk = private global [1 x ptr] [ptr @remove_disk]
@arm_lite_block_table_move = private global [4 x ptr] [ptr @move, ptr blockaddress(@move, %12), ptr blockaddress(@move, %13), ptr blockaddress(@move, %27)]
@arm_lite_block_table_main = private global [12 x ptr] [ptr @main, ptr blockaddress(@main, %10), ptr blockaddress(@main, %17), ptr blockaddress(@main, %18), ptr blockaddress(@main, %19), ptr blockaddress(@main, %23), ptr blockaddress(@main, %29), ptr blockaddress(@main, %32), ptr blockaddress(@main, %34), ptr blockaddress(@main, %38), ptr blockaddress(@main, %40), ptr blockaddress(@main, %43)]

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define ptr @new_tower(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  store i32 %0, ptr %2, align 4
  %4 = load i32, ptr %2, align 4
  %5 = sext i32 %4 to i64
  %6 = mul i64 4, %5
  %7 = add i64 16, %6
  %8 = call ptr @calloc(i64 noundef 1, i64 noundef %7) #3
  store ptr %8, ptr %3, align 8
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds %struct.tower, ptr %9, i64 1
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds nuw %struct.tower, ptr %11, i32 0, i32 0
  store ptr %10, ptr %12, align 8
  %13 = load ptr, ptr %3, align 8
  ret ptr %13
}

; Function Attrs: allocsize(0,1)
declare ptr @calloc(i64 noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @text(i32 noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  store i32 %0, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  store ptr %3, ptr %8, align 8
  %9 = load i32, ptr @height, align 4
  %10 = load i32, ptr %5, align 4
  %11 = sub i32 %9, %10
  %12 = add i32 %11, 1
  %13 = load i32, ptr @height, align 4
  %14 = add i32 %13, 1
  %15 = load i32, ptr %6, align 4
  %16 = mul i32 2, %15
  %17 = add i32 %16, 1
  %18 = mul i32 %14, %17
  %19 = load i32, ptr %7, align 4
  %20 = sub i32 %18, %19
  %21 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %12, i32 noundef %20)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_text, i32 1) #4
  br label %22

22:                                               ; preds = %27, %4
  %23 = load i32, ptr %7, align 4
  %24 = add i32 %23, -1
  store i32 %24, ptr %7, align 4
  %25 = icmp ne i32 %23, 0
  %26 = zext i1 %25 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_text, i32 %26, i32 3, i32 2) #4
  br i1 %25, label %27, label %30

27:                                               ; preds = %22
  %28 = load ptr, ptr %8, align 8
  %29 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, ptr noundef %28)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_text, i32 1) #4
  br label %22

30:                                               ; preds = %22
  ret void
}

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @add_disk(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load i32, ptr %3, align 4
  %7 = sext i32 %6 to i64
  %8 = getelementptr inbounds [3 x ptr], ptr @t, i64 0, i64 %7
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %struct.tower, ptr %9, i32 0, i32 0
  %11 = load ptr, ptr %10, align 8
  %12 = load i32, ptr %3, align 4
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds [3 x ptr], ptr @t, i64 0, i64 %13
  %15 = load ptr, ptr %14, align 8
  %16 = getelementptr inbounds nuw %struct.tower, ptr %15, i32 0, i32 1
  %17 = load i32, ptr %16, align 8
  %18 = add i32 %17, 1
  store i32 %18, ptr %16, align 8
  %19 = sext i32 %17 to i64
  %20 = getelementptr inbounds i32, ptr %11, i64 %19
  store i32 %5, ptr %20, align 4
  %21 = load i32, ptr %3, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds [3 x ptr], ptr @t, i64 0, i64 %22
  %24 = load ptr, ptr %23, align 8
  %25 = getelementptr inbounds nuw %struct.tower, ptr %24, i32 0, i32 1
  %26 = load i32, ptr %25, align 8
  %27 = load i32, ptr %3, align 4
  %28 = load i32, ptr %4, align 4
  call void @text(i32 noundef %26, i32 noundef %27, i32 noundef %28, ptr noundef @.str.2)
  %29 = call i32 @"\01_usleep"(i32 noundef 100000)
  %30 = load ptr, ptr @__stdoutp, align 8
  %31 = call i32 @fflush(ptr noundef %30)
  ret void
}

declare i32 @"\01_usleep"(i32 noundef) #2

declare i32 @fflush(ptr noundef) #2

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @remove_disk(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %4 = load i32, ptr %2, align 4
  %5 = sext i32 %4 to i64
  %6 = getelementptr inbounds [3 x ptr], ptr @t, i64 0, i64 %5
  %7 = load ptr, ptr %6, align 8
  %8 = getelementptr inbounds nuw %struct.tower, ptr %7, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  %10 = load i32, ptr %2, align 4
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds [3 x ptr], ptr @t, i64 0, i64 %11
  %13 = load ptr, ptr %12, align 8
  %14 = getelementptr inbounds nuw %struct.tower, ptr %13, i32 0, i32 1
  %15 = load i32, ptr %14, align 8
  %16 = add i32 %15, -1
  store i32 %16, ptr %14, align 8
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds i32, ptr %9, i64 %17
  %19 = load i32, ptr %18, align 4
  store i32 %19, ptr %3, align 4
  %20 = load i32, ptr %2, align 4
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds [3 x ptr], ptr @t, i64 0, i64 %21
  %23 = load ptr, ptr %22, align 8
  %24 = getelementptr inbounds nuw %struct.tower, ptr %23, i32 0, i32 1
  %25 = load i32, ptr %24, align 8
  %26 = add i32 %25, 1
  %27 = load i32, ptr %2, align 4
  %28 = load i32, ptr %3, align 4
  call void @text(i32 noundef %26, i32 noundef %27, i32 noundef %28, ptr noundef @.str.3)
  %29 = load i32, ptr %3, align 4
  ret i32 %29
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @move(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 %0, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  store i32 %3, ptr %8, align 4
  %9 = load i32, ptr %5, align 4
  %10 = icmp ne i32 %9, 0
  %11 = zext i1 %10 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_move, i32 %11, i32 1, i32 2) #4
  br i1 %10, label %13, label %12

12:                                               ; preds = %4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_move, i32 3) #4
  br label %27

13:                                               ; preds = %4
  %14 = load i32, ptr %5, align 4
  %15 = sub i32 %14, 1
  %16 = load i32, ptr %6, align 4
  %17 = load i32, ptr %8, align 4
  %18 = load i32, ptr %7, align 4
  call void @move(i32 noundef %15, i32 noundef %16, i32 noundef %17, i32 noundef %18)
  %19 = load i32, ptr %7, align 4
  %20 = load i32, ptr %6, align 4
  %21 = call i32 @remove_disk(i32 noundef %20)
  call void @add_disk(i32 noundef %19, i32 noundef %21)
  %22 = load i32, ptr %5, align 4
  %23 = sub i32 %22, 1
  %24 = load i32, ptr %8, align 4
  %25 = load i32, ptr %7, align 4
  %26 = load i32, ptr %6, align 4
  call void @move(i32 noundef %23, i32 noundef %24, i32 noundef %25, i32 noundef %26)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_move, i32 3) #4
  br label %27

27:                                               ; preds = %13, %12
  ret void
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  %6 = call i32 @puts(ptr noundef @.str.4)
  %7 = load i32, ptr %4, align 4
  %8 = icmp sle i32 %7, 1
  %9 = zext i1 %8 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %9, i32 1, i32 2) #4
  br i1 %8, label %17, label %10

10:                                               ; preds = %2
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds ptr, ptr %11, i64 1
  %13 = load ptr, ptr %12, align 8
  %14 = call i32 @atoi(ptr noundef %13)
  store i32 %14, ptr @height, align 4
  %15 = icmp sle i32 %14, 0
  %16 = zext i1 %15 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %16, i32 3, i32 2) #4
  br i1 %15, label %17, label %18

17:                                               ; preds = %10, %2
  store i32 8, ptr @height, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #4
  br label %18

18:                                               ; preds = %17, %10
  store i32 0, ptr %4, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 4) #4
  br label %19

19:                                               ; preds = %29, %18
  %20 = load i32, ptr %4, align 4
  %21 = icmp slt i32 %20, 3
  %22 = zext i1 %21 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %22, i32 7, i32 5) #4
  br i1 %21, label %23, label %32

23:                                               ; preds = %19
  %24 = load i32, ptr @height, align 4
  %25 = call ptr @new_tower(i32 noundef %24)
  %26 = load i32, ptr %4, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds [3 x ptr], ptr @t, i64 0, i64 %27
  store ptr %25, ptr %28, align 8
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 6) #4
  br label %29

29:                                               ; preds = %23
  %30 = load i32, ptr %4, align 4
  %31 = add i32 %30, 1
  store i32 %31, ptr %4, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 4) #4
  br label %19

32:                                               ; preds = %19
  %33 = load i32, ptr @height, align 4
  store i32 %33, ptr %4, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 8) #4
  br label %34

34:                                               ; preds = %40, %32
  %35 = load i32, ptr %4, align 4
  %36 = icmp ne i32 %35, 0
  %37 = zext i1 %36 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %37, i32 11, i32 9) #4
  br i1 %36, label %38, label %43

38:                                               ; preds = %34
  %39 = load i32, ptr %4, align 4
  call void @add_disk(i32 noundef 0, i32 noundef %39)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 10) #4
  br label %40

40:                                               ; preds = %38
  %41 = load i32, ptr %4, align 4
  %42 = add i32 %41, -1
  store i32 %42, ptr %4, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 8) #4
  br label %34

43:                                               ; preds = %34
  %44 = load i32, ptr @height, align 4
  call void @move(i32 noundef %44, i32 noundef 0, i32 noundef 2, i32 noundef 1)
  call void @text(i32 noundef 1, i32 noundef 0, i32 noundef 1, ptr noundef @.str.5)
  ret i32 0
}

declare i32 @puts(ptr noundef) #2

declare i32 @atoi(ptr noundef) #2

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { allocsize(0,1) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #3 = { allocsize(0,1) }
attributes #4 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
