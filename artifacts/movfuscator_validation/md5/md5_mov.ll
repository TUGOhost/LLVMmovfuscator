; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/md5/md5.ll'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/md5.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

%struct.md5_state_s = type { [2 x i32], [4 x i32], [64 x i8] }

@main.test = internal constant [7 x ptr] [ptr @.str, ptr @.str.1, ptr @.str.2, ptr @.str.3, ptr @.str.4, ptr @.str.5, ptr @.str.6], align 8
@.str = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.1 = private unnamed_addr constant [27 x i8] c"945399884.61923487334tuvga\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.3 = private unnamed_addr constant [15 x i8] c"message digest\00", align 1
@.str.4 = private unnamed_addr constant [27 x i8] c"abcdefghijklmnopqrstuvwxyz\00", align 1
@.str.5 = private unnamed_addr constant [63 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789\00", align 1
@.str.6 = private unnamed_addr constant [81 x i8] c"12345678901234567890123456789012345678901234567890123456789012345678901234567890\00", align 1
@.str.7 = private unnamed_addr constant [14 x i8] c"MD5 (\22%s\22) = \00", align 1
@.str.8 = private unnamed_addr constant [5 x i8] c"%02x\00", align 1
@.str.9 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@md5_finish.pad = internal constant <{ i8, [63 x i8] }> <{ i8 -128, [63 x i8] zeroinitializer }>, align 1
@arm_lite_block_table_main = private global [9 x ptr] [ptr @main, ptr blockaddress(@main, %6), ptr blockaddress(@main, %10), ptr blockaddress(@main, %27), ptr blockaddress(@main, %31), ptr blockaddress(@main, %38), ptr blockaddress(@main, %41), ptr blockaddress(@main, %43), ptr blockaddress(@main, %46)]
@arm_lite_block_table_md5_init = private global [1 x ptr] [ptr @md5_init]
@arm_lite_block_table_md5_append = private global [18 x ptr] [ptr @md5_append, ptr blockaddress(@md5_append, %25), ptr blockaddress(@md5_append, %26), ptr blockaddress(@md5_append, %47), ptr blockaddress(@md5_append, %53), ptr blockaddress(@md5_append, %57), ptr blockaddress(@md5_append, %63), ptr blockaddress(@md5_append, %66), ptr blockaddress(@md5_append, %68), ptr blockaddress(@md5_append, %91), ptr blockaddress(@md5_append, %92), ptr blockaddress(@md5_append, %104), ptr blockaddress(@md5_append, %105), ptr blockaddress(@md5_append, %109), ptr blockaddress(@md5_append, %112), ptr blockaddress(@md5_append, %117), ptr blockaddress(@md5_append, %121), ptr blockaddress(@md5_append, %133)]
@arm_lite_block_table_md5_finish = private global [9 x ptr] [ptr @md5_finish, ptr blockaddress(@md5_finish, %7), ptr blockaddress(@md5_finish, %11), ptr blockaddress(@md5_finish, %27), ptr blockaddress(@md5_finish, %30), ptr blockaddress(@md5_finish, %42), ptr blockaddress(@md5_finish, %46), ptr blockaddress(@md5_finish, %63), ptr blockaddress(@md5_finish, %66)]
@arm_lite_block_table_md5_process = private global [4 x ptr] [ptr @md5_process, ptr blockaddress(@md5_process, %35), ptr blockaddress(@md5_process, %37), ptr blockaddress(@md5_process, %41)]

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca %struct.md5_state_s, align 4
  %4 = alloca [16 x i8], align 1
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 0, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 1) #5
  br label %6

6:                                                ; preds = %43, %0
  %7 = load i32, ptr %2, align 4
  %8 = icmp slt i32 %7, 7
  %9 = zext i1 %8 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %9, i32 8, i32 2) #5
  br i1 %8, label %10, label %46

10:                                               ; preds = %6
  call void @md5_init(ptr noundef %3)
  %11 = load i32, ptr %2, align 4
  %12 = sext i32 %11 to i64
  %13 = getelementptr inbounds [7 x ptr], ptr @main.test, i64 0, i64 %12
  %14 = load ptr, ptr %13, align 8
  %15 = load i32, ptr %2, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [7 x ptr], ptr @main.test, i64 0, i64 %16
  %18 = load ptr, ptr %17, align 8
  %19 = call i64 @strlen(ptr noundef %18) #5
  %20 = trunc i64 %19 to i32
  call void @md5_append(ptr noundef %3, ptr noundef %14, i32 noundef %20)
  %21 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 0
  call void @md5_finish(ptr noundef %3, ptr noundef %21)
  %22 = load i32, ptr %2, align 4
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds [7 x ptr], ptr @main.test, i64 0, i64 %23
  %25 = load ptr, ptr %24, align 8
  %26 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, ptr noundef %25)
  store i32 0, ptr %5, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #5
  br label %27

27:                                               ; preds = %38, %10
  %28 = load i32, ptr %5, align 4
  %29 = icmp slt i32 %28, 16
  %30 = zext i1 %29 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %30, i32 6, i32 4) #5
  br i1 %29, label %31, label %41

31:                                               ; preds = %27
  %32 = load i32, ptr %5, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %33
  %35 = load i8, ptr %34, align 1
  %36 = zext i8 %35 to i32
  %37 = call i32 (ptr, ...) @printf(ptr noundef @.str.8, i32 noundef %36)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 5) #5
  br label %38

38:                                               ; preds = %31
  %39 = load i32, ptr %5, align 4
  %40 = add i32 %39, 1
  store i32 %40, ptr %5, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #5
  br label %27

41:                                               ; preds = %27
  %42 = call i32 (ptr, ...) @printf(ptr noundef @.str.9)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 7) #5
  br label %43

43:                                               ; preds = %41
  %44 = load i32, ptr %2, align 4
  %45 = add i32 %44, 1
  store i32 %45, ptr %2, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 1) #5
  br label %6

46:                                               ; preds = %6
  ret i32 0
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @md5_init(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %struct.md5_state_s, ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds [2 x i32], ptr %4, i64 0, i64 1
  store i32 0, ptr %5, align 4
  %6 = load ptr, ptr %2, align 8
  %7 = getelementptr inbounds nuw %struct.md5_state_s, ptr %6, i32 0, i32 0
  %8 = getelementptr inbounds [2 x i32], ptr %7, i64 0, i64 0
  store i32 0, ptr %8, align 4
  %9 = load ptr, ptr %2, align 8
  %10 = getelementptr inbounds nuw %struct.md5_state_s, ptr %9, i32 0, i32 1
  %11 = getelementptr inbounds [4 x i32], ptr %10, i64 0, i64 0
  store i32 1732584193, ptr %11, align 4
  %12 = load ptr, ptr %2, align 8
  %13 = getelementptr inbounds nuw %struct.md5_state_s, ptr %12, i32 0, i32 1
  %14 = getelementptr inbounds [4 x i32], ptr %13, i64 0, i64 1
  store i32 -271733879, ptr %14, align 4
  %15 = load ptr, ptr %2, align 8
  %16 = getelementptr inbounds nuw %struct.md5_state_s, ptr %15, i32 0, i32 1
  %17 = getelementptr inbounds [4 x i32], ptr %16, i64 0, i64 2
  store i32 -1732584194, ptr %17, align 4
  %18 = load ptr, ptr %2, align 8
  %19 = getelementptr inbounds nuw %struct.md5_state_s, ptr %18, i32 0, i32 1
  %20 = getelementptr inbounds [4 x i32], ptr %19, i64 0, i64 3
  store i32 271733878, ptr %20, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @md5_append(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %.reg2mem = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %12 = load ptr, ptr %5, align 8
  store ptr %12, ptr %7, align 8
  %13 = load i32, ptr %6, align 4
  store i32 %13, ptr %8, align 4
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds nuw %struct.md5_state_s, ptr %14, i32 0, i32 0
  %16 = getelementptr inbounds [2 x i32], ptr %15, i64 0, i64 0
  %17 = load i32, ptr %16, align 4
  %18 = lshr i32 %17, 3
  %19 = and i32 %18, 63
  store i32 %19, ptr %9, align 4
  %20 = load i32, ptr %6, align 4
  %21 = shl i32 %20, 3
  store i32 %21, ptr %10, align 4
  %22 = load i32, ptr %6, align 4
  %23 = icmp sle i32 %22, 0
  %24 = zext i1 %23 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 %24, i32 2, i32 1) #5
  br i1 %23, label %25, label %26

25:                                               ; preds = %3
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 17) #5
  br label %133

26:                                               ; preds = %3
  %27 = load i32, ptr %6, align 4
  %28 = ashr i32 %27, 29
  %29 = load ptr, ptr %4, align 8
  %30 = getelementptr inbounds nuw %struct.md5_state_s, ptr %29, i32 0, i32 0
  %31 = getelementptr inbounds [2 x i32], ptr %30, i64 0, i64 1
  %32 = load i32, ptr %31, align 4
  %33 = add i32 %32, %28
  store i32 %33, ptr %31, align 4
  %34 = load i32, ptr %10, align 4
  %35 = load ptr, ptr %4, align 8
  %36 = getelementptr inbounds nuw %struct.md5_state_s, ptr %35, i32 0, i32 0
  %37 = getelementptr inbounds [2 x i32], ptr %36, i64 0, i64 0
  %38 = load i32, ptr %37, align 4
  %39 = add i32 %38, %34
  store i32 %39, ptr %37, align 4
  %40 = load ptr, ptr %4, align 8
  %41 = getelementptr inbounds nuw %struct.md5_state_s, ptr %40, i32 0, i32 0
  %42 = getelementptr inbounds [2 x i32], ptr %41, i64 0, i64 0
  %43 = load i32, ptr %42, align 4
  %44 = load i32, ptr %10, align 4
  %45 = icmp ult i32 %43, %44
  %46 = zext i1 %45 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 %46, i32 4, i32 3) #5
  br i1 %45, label %47, label %53

47:                                               ; preds = %26
  %48 = load ptr, ptr %4, align 8
  %49 = getelementptr inbounds nuw %struct.md5_state_s, ptr %48, i32 0, i32 0
  %50 = getelementptr inbounds [2 x i32], ptr %49, i64 0, i64 1
  %51 = load i32, ptr %50, align 4
  %52 = add i32 %51, 1
  store i32 %52, ptr %50, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 4) #5
  br label %53

53:                                               ; preds = %47, %26
  %54 = load i32, ptr %9, align 4
  %55 = icmp ne i32 %54, 0
  %56 = zext i1 %55 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 %56, i32 11, i32 5) #5
  br i1 %55, label %57, label %104

57:                                               ; preds = %53
  %58 = load i32, ptr %9, align 4
  %59 = load i32, ptr %6, align 4
  %60 = add i32 %58, %59
  %61 = icmp sgt i32 %60, 64
  %62 = zext i1 %61 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 %62, i32 7, i32 6) #5
  br i1 %61, label %63, label %66

63:                                               ; preds = %57
  %64 = load i32, ptr %9, align 4
  %65 = sub i32 64, %64
  store i32 %65, ptr %.reg2mem, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 8) #5
  br label %68

66:                                               ; preds = %57
  %67 = load i32, ptr %6, align 4
  store i32 %67, ptr %.reg2mem, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 8) #5
  br label %68

68:                                               ; preds = %66, %63
  %.reload = load i32, ptr %.reg2mem, align 4
  store i32 %.reload, ptr %11, align 4
  %69 = load ptr, ptr %4, align 8
  %70 = getelementptr inbounds nuw %struct.md5_state_s, ptr %69, i32 0, i32 2
  %71 = getelementptr inbounds [64 x i8], ptr %70, i64 0, i64 0
  %72 = load i32, ptr %9, align 4
  %73 = sext i32 %72 to i64
  %74 = getelementptr inbounds i8, ptr %71, i64 %73
  %75 = load ptr, ptr %7, align 8
  %76 = load i32, ptr %11, align 4
  %77 = sext i32 %76 to i64
  %78 = load ptr, ptr %4, align 8
  %79 = getelementptr inbounds nuw %struct.md5_state_s, ptr %78, i32 0, i32 2
  %80 = getelementptr inbounds [64 x i8], ptr %79, i64 0, i64 0
  %81 = load i32, ptr %9, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds i8, ptr %80, i64 %82
  %84 = call i64 @llvm.objectsize.i64.p0(ptr %83, i1 false, i1 true, i1 false)
  %85 = call ptr @__memcpy_chk(ptr noundef %74, ptr noundef %75, i64 noundef %77, i64 noundef %84) #5
  %86 = load i32, ptr %9, align 4
  %87 = load i32, ptr %11, align 4
  %88 = add i32 %86, %87
  %89 = icmp slt i32 %88, 64
  %90 = zext i1 %89 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 %90, i32 10, i32 9) #5
  br i1 %89, label %91, label %92

91:                                               ; preds = %68
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 17) #5
  br label %133

92:                                               ; preds = %68
  %93 = load i32, ptr %11, align 4
  %94 = load ptr, ptr %7, align 8
  %95 = sext i32 %93 to i64
  %96 = getelementptr inbounds i8, ptr %94, i64 %95
  store ptr %96, ptr %7, align 8
  %97 = load i32, ptr %11, align 4
  %98 = load i32, ptr %8, align 4
  %99 = sub i32 %98, %97
  store i32 %99, ptr %8, align 4
  %100 = load ptr, ptr %4, align 8
  %101 = load ptr, ptr %4, align 8
  %102 = getelementptr inbounds nuw %struct.md5_state_s, ptr %101, i32 0, i32 2
  %103 = getelementptr inbounds [64 x i8], ptr %102, i64 0, i64 0
  call void @md5_process(ptr noundef %100, ptr noundef %103)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 11) #5
  br label %104

104:                                              ; preds = %92, %53
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 12) #5
  br label %105

105:                                              ; preds = %112, %104
  %106 = load i32, ptr %8, align 4
  %107 = icmp sge i32 %106, 64
  %108 = zext i1 %107 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 %108, i32 15, i32 13) #5
  br i1 %107, label %109, label %117

109:                                              ; preds = %105
  %110 = load ptr, ptr %4, align 8
  %111 = load ptr, ptr %7, align 8
  call void @md5_process(ptr noundef %110, ptr noundef %111)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 14) #5
  br label %112

112:                                              ; preds = %109
  %113 = load ptr, ptr %7, align 8
  %114 = getelementptr inbounds i8, ptr %113, i64 64
  store ptr %114, ptr %7, align 8
  %115 = load i32, ptr %8, align 4
  %116 = sub i32 %115, 64
  store i32 %116, ptr %8, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 12) #5
  br label %105

117:                                              ; preds = %105
  %118 = load i32, ptr %8, align 4
  %119 = icmp ne i32 %118, 0
  %120 = zext i1 %119 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 %120, i32 17, i32 16) #5
  br i1 %119, label %121, label %133

121:                                              ; preds = %117
  %122 = load ptr, ptr %4, align 8
  %123 = getelementptr inbounds nuw %struct.md5_state_s, ptr %122, i32 0, i32 2
  %124 = getelementptr inbounds [64 x i8], ptr %123, i64 0, i64 0
  %125 = load ptr, ptr %7, align 8
  %126 = load i32, ptr %8, align 4
  %127 = sext i32 %126 to i64
  %128 = load ptr, ptr %4, align 8
  %129 = getelementptr inbounds nuw %struct.md5_state_s, ptr %128, i32 0, i32 2
  %130 = getelementptr inbounds [64 x i8], ptr %129, i64 0, i64 0
  %131 = call i64 @llvm.objectsize.i64.p0(ptr %130, i1 false, i1 true, i1 false)
  %132 = call ptr @__memcpy_chk(ptr noundef %124, ptr noundef %125, i64 noundef %127, i64 noundef %131) #5
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_append, i32 17) #5
  br label %133

133:                                              ; preds = %121, %117, %91, %25
  ret void
}

; Function Attrs: nounwind
declare i64 @strlen(ptr noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @md5_finish(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca [8 x i8], align 1
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  store i32 0, ptr %6, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_finish, i32 1) #5
  br label %7

7:                                                ; preds = %27, %2
  %8 = load i32, ptr %6, align 4
  %9 = icmp slt i32 %8, 8
  %10 = zext i1 %9 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_finish, i32 %10, i32 4, i32 2) #5
  br i1 %9, label %11, label %30

11:                                               ; preds = %7
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %struct.md5_state_s, ptr %12, i32 0, i32 0
  %14 = load i32, ptr %6, align 4
  %15 = ashr i32 %14, 2
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [2 x i32], ptr %13, i64 0, i64 %16
  %18 = load i32, ptr %17, align 4
  %19 = load i32, ptr %6, align 4
  %20 = and i32 %19, 3
  %21 = shl i32 %20, 3
  %22 = lshr i32 %18, %21
  %23 = trunc i32 %22 to i8
  %24 = load i32, ptr %6, align 4
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds [8 x i8], ptr %5, i64 0, i64 %25
  store i8 %23, ptr %26, align 1
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_finish, i32 3) #5
  br label %27

27:                                               ; preds = %11
  %28 = load i32, ptr %6, align 4
  %29 = add i32 %28, 1
  store i32 %29, ptr %6, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_finish, i32 1) #5
  br label %7

30:                                               ; preds = %7
  %31 = load ptr, ptr %3, align 8
  %32 = load ptr, ptr %3, align 8
  %33 = getelementptr inbounds nuw %struct.md5_state_s, ptr %32, i32 0, i32 0
  %34 = getelementptr inbounds [2 x i32], ptr %33, i64 0, i64 0
  %35 = load i32, ptr %34, align 4
  %36 = lshr i32 %35, 3
  %37 = sub i32 55, %36
  %38 = and i32 %37, 63
  %39 = add i32 %38, 1
  call void @md5_append(ptr noundef %31, ptr noundef @md5_finish.pad, i32 noundef %39)
  %40 = load ptr, ptr %3, align 8
  %41 = getelementptr inbounds [8 x i8], ptr %5, i64 0, i64 0
  call void @md5_append(ptr noundef %40, ptr noundef %41, i32 noundef 8)
  store i32 0, ptr %6, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_finish, i32 5) #5
  br label %42

42:                                               ; preds = %63, %30
  %43 = load i32, ptr %6, align 4
  %44 = icmp slt i32 %43, 16
  %45 = zext i1 %44 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_finish, i32 %45, i32 8, i32 6) #5
  br i1 %44, label %46, label %66

46:                                               ; preds = %42
  %47 = load ptr, ptr %3, align 8
  %48 = getelementptr inbounds nuw %struct.md5_state_s, ptr %47, i32 0, i32 1
  %49 = load i32, ptr %6, align 4
  %50 = ashr i32 %49, 2
  %51 = sext i32 %50 to i64
  %52 = getelementptr inbounds [4 x i32], ptr %48, i64 0, i64 %51
  %53 = load i32, ptr %52, align 4
  %54 = load i32, ptr %6, align 4
  %55 = and i32 %54, 3
  %56 = shl i32 %55, 3
  %57 = lshr i32 %53, %56
  %58 = trunc i32 %57 to i8
  %59 = load ptr, ptr %4, align 8
  %60 = load i32, ptr %6, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds i8, ptr %59, i64 %61
  store i8 %58, ptr %62, align 1
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_finish, i32 7) #5
  br label %63

63:                                               ; preds = %46
  %64 = load i32, ptr %6, align 4
  %65 = add i32 %64, 1
  store i32 %65, ptr %6, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_finish, i32 5) #5
  br label %42

66:                                               ; preds = %42
  ret void
}

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: nounwind
declare ptr @__memcpy_chk(ptr noundef, ptr noundef, i64 noundef, i64 noundef) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.objectsize.i64.p0(ptr, i1 immarg, i1 immarg, i1 immarg) #3

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @md5_process(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca [16 x i32], align 4
  %11 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %struct.md5_state_s, ptr %12, i32 0, i32 1
  %14 = getelementptr inbounds [4 x i32], ptr %13, i64 0, i64 0
  %15 = load i32, ptr %14, align 4
  store i32 %15, ptr %5, align 4
  %16 = load ptr, ptr %3, align 8
  %17 = getelementptr inbounds nuw %struct.md5_state_s, ptr %16, i32 0, i32 1
  %18 = getelementptr inbounds [4 x i32], ptr %17, i64 0, i64 1
  %19 = load i32, ptr %18, align 4
  store i32 %19, ptr %6, align 4
  %20 = load ptr, ptr %3, align 8
  %21 = getelementptr inbounds nuw %struct.md5_state_s, ptr %20, i32 0, i32 1
  %22 = getelementptr inbounds [4 x i32], ptr %21, i64 0, i64 2
  %23 = load i32, ptr %22, align 4
  store i32 %23, ptr %7, align 4
  %24 = load ptr, ptr %3, align 8
  %25 = getelementptr inbounds nuw %struct.md5_state_s, ptr %24, i32 0, i32 1
  %26 = getelementptr inbounds [4 x i32], ptr %25, i64 0, i64 3
  %27 = load i32, ptr %26, align 4
  store i32 %27, ptr %8, align 4
  %28 = load ptr, ptr %4, align 8
  %29 = ptrtoint ptr %28 to i64
  %30 = sub i64 %29, 0
  %31 = and i64 %30, 3
  %32 = trunc i64 %31 to i32
  %33 = icmp ne i32 %32, 0
  %34 = zext i1 %33 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_process, i32 %34, i32 1, i32 2) #5
  br i1 %33, label %37, label %35

35:                                               ; preds = %2
  %36 = load ptr, ptr %4, align 8
  store ptr %36, ptr %11, align 8
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_process, i32 3) #5
  br label %41

37:                                               ; preds = %2
  %38 = getelementptr inbounds [16 x i32], ptr %10, i64 0, i64 0
  %39 = load ptr, ptr %4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %38, ptr align 1 %39, i64 64, i1 false)
  %40 = getelementptr inbounds [16 x i32], ptr %10, i64 0, i64 0
  store ptr %40, ptr %11, align 8
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_md5_process, i32 3) #5
  br label %41

41:                                               ; preds = %37, %35
  %42 = load i32, ptr %5, align 4
  %43 = load i32, ptr %6, align 4
  %44 = load i32, ptr %7, align 4
  %45 = and i32 %43, %44
  %46 = load i32, ptr %6, align 4
  %47 = xor i32 %46, -1
  %48 = load i32, ptr %8, align 4
  %49 = and i32 %47, %48
  %50 = or i32 %45, %49
  %51 = add i32 %42, %50
  %52 = load ptr, ptr %11, align 8
  %53 = getelementptr inbounds i32, ptr %52, i64 0
  %54 = load i32, ptr %53, align 4
  %55 = add i32 %51, %54
  %56 = add i32 %55, -680876936
  store i32 %56, ptr %9, align 4
  %57 = load i32, ptr %9, align 4
  %58 = shl i32 %57, 7
  %59 = load i32, ptr %9, align 4
  %60 = lshr i32 %59, 25
  %61 = or i32 %58, %60
  %62 = load i32, ptr %6, align 4
  %63 = add i32 %61, %62
  store i32 %63, ptr %5, align 4
  %64 = load i32, ptr %8, align 4
  %65 = load i32, ptr %5, align 4
  %66 = load i32, ptr %6, align 4
  %67 = and i32 %65, %66
  %68 = load i32, ptr %5, align 4
  %69 = xor i32 %68, -1
  %70 = load i32, ptr %7, align 4
  %71 = and i32 %69, %70
  %72 = or i32 %67, %71
  %73 = add i32 %64, %72
  %74 = load ptr, ptr %11, align 8
  %75 = getelementptr inbounds i32, ptr %74, i64 1
  %76 = load i32, ptr %75, align 4
  %77 = add i32 %73, %76
  %78 = add i32 %77, -389564586
  store i32 %78, ptr %9, align 4
  %79 = load i32, ptr %9, align 4
  %80 = shl i32 %79, 12
  %81 = load i32, ptr %9, align 4
  %82 = lshr i32 %81, 20
  %83 = or i32 %80, %82
  %84 = load i32, ptr %5, align 4
  %85 = add i32 %83, %84
  store i32 %85, ptr %8, align 4
  %86 = load i32, ptr %7, align 4
  %87 = load i32, ptr %8, align 4
  %88 = load i32, ptr %5, align 4
  %89 = and i32 %87, %88
  %90 = load i32, ptr %8, align 4
  %91 = xor i32 %90, -1
  %92 = load i32, ptr %6, align 4
  %93 = and i32 %91, %92
  %94 = or i32 %89, %93
  %95 = add i32 %86, %94
  %96 = load ptr, ptr %11, align 8
  %97 = getelementptr inbounds i32, ptr %96, i64 2
  %98 = load i32, ptr %97, align 4
  %99 = add i32 %95, %98
  %100 = add i32 %99, 606105819
  store i32 %100, ptr %9, align 4
  %101 = load i32, ptr %9, align 4
  %102 = shl i32 %101, 17
  %103 = load i32, ptr %9, align 4
  %104 = lshr i32 %103, 15
  %105 = or i32 %102, %104
  %106 = load i32, ptr %8, align 4
  %107 = add i32 %105, %106
  store i32 %107, ptr %7, align 4
  %108 = load i32, ptr %6, align 4
  %109 = load i32, ptr %7, align 4
  %110 = load i32, ptr %8, align 4
  %111 = and i32 %109, %110
  %112 = load i32, ptr %7, align 4
  %113 = xor i32 %112, -1
  %114 = load i32, ptr %5, align 4
  %115 = and i32 %113, %114
  %116 = or i32 %111, %115
  %117 = add i32 %108, %116
  %118 = load ptr, ptr %11, align 8
  %119 = getelementptr inbounds i32, ptr %118, i64 3
  %120 = load i32, ptr %119, align 4
  %121 = add i32 %117, %120
  %122 = add i32 %121, -1044525330
  store i32 %122, ptr %9, align 4
  %123 = load i32, ptr %9, align 4
  %124 = shl i32 %123, 22
  %125 = load i32, ptr %9, align 4
  %126 = lshr i32 %125, 10
  %127 = or i32 %124, %126
  %128 = load i32, ptr %7, align 4
  %129 = add i32 %127, %128
  store i32 %129, ptr %6, align 4
  %130 = load i32, ptr %5, align 4
  %131 = load i32, ptr %6, align 4
  %132 = load i32, ptr %7, align 4
  %133 = and i32 %131, %132
  %134 = load i32, ptr %6, align 4
  %135 = xor i32 %134, -1
  %136 = load i32, ptr %8, align 4
  %137 = and i32 %135, %136
  %138 = or i32 %133, %137
  %139 = add i32 %130, %138
  %140 = load ptr, ptr %11, align 8
  %141 = getelementptr inbounds i32, ptr %140, i64 4
  %142 = load i32, ptr %141, align 4
  %143 = add i32 %139, %142
  %144 = add i32 %143, -176418897
  store i32 %144, ptr %9, align 4
  %145 = load i32, ptr %9, align 4
  %146 = shl i32 %145, 7
  %147 = load i32, ptr %9, align 4
  %148 = lshr i32 %147, 25
  %149 = or i32 %146, %148
  %150 = load i32, ptr %6, align 4
  %151 = add i32 %149, %150
  store i32 %151, ptr %5, align 4
  %152 = load i32, ptr %8, align 4
  %153 = load i32, ptr %5, align 4
  %154 = load i32, ptr %6, align 4
  %155 = and i32 %153, %154
  %156 = load i32, ptr %5, align 4
  %157 = xor i32 %156, -1
  %158 = load i32, ptr %7, align 4
  %159 = and i32 %157, %158
  %160 = or i32 %155, %159
  %161 = add i32 %152, %160
  %162 = load ptr, ptr %11, align 8
  %163 = getelementptr inbounds i32, ptr %162, i64 5
  %164 = load i32, ptr %163, align 4
  %165 = add i32 %161, %164
  %166 = add i32 %165, 1200080426
  store i32 %166, ptr %9, align 4
  %167 = load i32, ptr %9, align 4
  %168 = shl i32 %167, 12
  %169 = load i32, ptr %9, align 4
  %170 = lshr i32 %169, 20
  %171 = or i32 %168, %170
  %172 = load i32, ptr %5, align 4
  %173 = add i32 %171, %172
  store i32 %173, ptr %8, align 4
  %174 = load i32, ptr %7, align 4
  %175 = load i32, ptr %8, align 4
  %176 = load i32, ptr %5, align 4
  %177 = and i32 %175, %176
  %178 = load i32, ptr %8, align 4
  %179 = xor i32 %178, -1
  %180 = load i32, ptr %6, align 4
  %181 = and i32 %179, %180
  %182 = or i32 %177, %181
  %183 = add i32 %174, %182
  %184 = load ptr, ptr %11, align 8
  %185 = getelementptr inbounds i32, ptr %184, i64 6
  %186 = load i32, ptr %185, align 4
  %187 = add i32 %183, %186
  %188 = add i32 %187, -1473231341
  store i32 %188, ptr %9, align 4
  %189 = load i32, ptr %9, align 4
  %190 = shl i32 %189, 17
  %191 = load i32, ptr %9, align 4
  %192 = lshr i32 %191, 15
  %193 = or i32 %190, %192
  %194 = load i32, ptr %8, align 4
  %195 = add i32 %193, %194
  store i32 %195, ptr %7, align 4
  %196 = load i32, ptr %6, align 4
  %197 = load i32, ptr %7, align 4
  %198 = load i32, ptr %8, align 4
  %199 = and i32 %197, %198
  %200 = load i32, ptr %7, align 4
  %201 = xor i32 %200, -1
  %202 = load i32, ptr %5, align 4
  %203 = and i32 %201, %202
  %204 = or i32 %199, %203
  %205 = add i32 %196, %204
  %206 = load ptr, ptr %11, align 8
  %207 = getelementptr inbounds i32, ptr %206, i64 7
  %208 = load i32, ptr %207, align 4
  %209 = add i32 %205, %208
  %210 = add i32 %209, -45705983
  store i32 %210, ptr %9, align 4
  %211 = load i32, ptr %9, align 4
  %212 = shl i32 %211, 22
  %213 = load i32, ptr %9, align 4
  %214 = lshr i32 %213, 10
  %215 = or i32 %212, %214
  %216 = load i32, ptr %7, align 4
  %217 = add i32 %215, %216
  store i32 %217, ptr %6, align 4
  %218 = load i32, ptr %5, align 4
  %219 = load i32, ptr %6, align 4
  %220 = load i32, ptr %7, align 4
  %221 = and i32 %219, %220
  %222 = load i32, ptr %6, align 4
  %223 = xor i32 %222, -1
  %224 = load i32, ptr %8, align 4
  %225 = and i32 %223, %224
  %226 = or i32 %221, %225
  %227 = add i32 %218, %226
  %228 = load ptr, ptr %11, align 8
  %229 = getelementptr inbounds i32, ptr %228, i64 8
  %230 = load i32, ptr %229, align 4
  %231 = add i32 %227, %230
  %232 = add i32 %231, 1770035416
  store i32 %232, ptr %9, align 4
  %233 = load i32, ptr %9, align 4
  %234 = shl i32 %233, 7
  %235 = load i32, ptr %9, align 4
  %236 = lshr i32 %235, 25
  %237 = or i32 %234, %236
  %238 = load i32, ptr %6, align 4
  %239 = add i32 %237, %238
  store i32 %239, ptr %5, align 4
  %240 = load i32, ptr %8, align 4
  %241 = load i32, ptr %5, align 4
  %242 = load i32, ptr %6, align 4
  %243 = and i32 %241, %242
  %244 = load i32, ptr %5, align 4
  %245 = xor i32 %244, -1
  %246 = load i32, ptr %7, align 4
  %247 = and i32 %245, %246
  %248 = or i32 %243, %247
  %249 = add i32 %240, %248
  %250 = load ptr, ptr %11, align 8
  %251 = getelementptr inbounds i32, ptr %250, i64 9
  %252 = load i32, ptr %251, align 4
  %253 = add i32 %249, %252
  %254 = add i32 %253, -1958414417
  store i32 %254, ptr %9, align 4
  %255 = load i32, ptr %9, align 4
  %256 = shl i32 %255, 12
  %257 = load i32, ptr %9, align 4
  %258 = lshr i32 %257, 20
  %259 = or i32 %256, %258
  %260 = load i32, ptr %5, align 4
  %261 = add i32 %259, %260
  store i32 %261, ptr %8, align 4
  %262 = load i32, ptr %7, align 4
  %263 = load i32, ptr %8, align 4
  %264 = load i32, ptr %5, align 4
  %265 = and i32 %263, %264
  %266 = load i32, ptr %8, align 4
  %267 = xor i32 %266, -1
  %268 = load i32, ptr %6, align 4
  %269 = and i32 %267, %268
  %270 = or i32 %265, %269
  %271 = add i32 %262, %270
  %272 = load ptr, ptr %11, align 8
  %273 = getelementptr inbounds i32, ptr %272, i64 10
  %274 = load i32, ptr %273, align 4
  %275 = add i32 %271, %274
  %276 = add i32 %275, -42063
  store i32 %276, ptr %9, align 4
  %277 = load i32, ptr %9, align 4
  %278 = shl i32 %277, 17
  %279 = load i32, ptr %9, align 4
  %280 = lshr i32 %279, 15
  %281 = or i32 %278, %280
  %282 = load i32, ptr %8, align 4
  %283 = add i32 %281, %282
  store i32 %283, ptr %7, align 4
  %284 = load i32, ptr %6, align 4
  %285 = load i32, ptr %7, align 4
  %286 = load i32, ptr %8, align 4
  %287 = and i32 %285, %286
  %288 = load i32, ptr %7, align 4
  %289 = xor i32 %288, -1
  %290 = load i32, ptr %5, align 4
  %291 = and i32 %289, %290
  %292 = or i32 %287, %291
  %293 = add i32 %284, %292
  %294 = load ptr, ptr %11, align 8
  %295 = getelementptr inbounds i32, ptr %294, i64 11
  %296 = load i32, ptr %295, align 4
  %297 = add i32 %293, %296
  %298 = add i32 %297, -1990404162
  store i32 %298, ptr %9, align 4
  %299 = load i32, ptr %9, align 4
  %300 = shl i32 %299, 22
  %301 = load i32, ptr %9, align 4
  %302 = lshr i32 %301, 10
  %303 = or i32 %300, %302
  %304 = load i32, ptr %7, align 4
  %305 = add i32 %303, %304
  store i32 %305, ptr %6, align 4
  %306 = load i32, ptr %5, align 4
  %307 = load i32, ptr %6, align 4
  %308 = load i32, ptr %7, align 4
  %309 = and i32 %307, %308
  %310 = load i32, ptr %6, align 4
  %311 = xor i32 %310, -1
  %312 = load i32, ptr %8, align 4
  %313 = and i32 %311, %312
  %314 = or i32 %309, %313
  %315 = add i32 %306, %314
  %316 = load ptr, ptr %11, align 8
  %317 = getelementptr inbounds i32, ptr %316, i64 12
  %318 = load i32, ptr %317, align 4
  %319 = add i32 %315, %318
  %320 = add i32 %319, 1804603682
  store i32 %320, ptr %9, align 4
  %321 = load i32, ptr %9, align 4
  %322 = shl i32 %321, 7
  %323 = load i32, ptr %9, align 4
  %324 = lshr i32 %323, 25
  %325 = or i32 %322, %324
  %326 = load i32, ptr %6, align 4
  %327 = add i32 %325, %326
  store i32 %327, ptr %5, align 4
  %328 = load i32, ptr %8, align 4
  %329 = load i32, ptr %5, align 4
  %330 = load i32, ptr %6, align 4
  %331 = and i32 %329, %330
  %332 = load i32, ptr %5, align 4
  %333 = xor i32 %332, -1
  %334 = load i32, ptr %7, align 4
  %335 = and i32 %333, %334
  %336 = or i32 %331, %335
  %337 = add i32 %328, %336
  %338 = load ptr, ptr %11, align 8
  %339 = getelementptr inbounds i32, ptr %338, i64 13
  %340 = load i32, ptr %339, align 4
  %341 = add i32 %337, %340
  %342 = add i32 %341, -40341101
  store i32 %342, ptr %9, align 4
  %343 = load i32, ptr %9, align 4
  %344 = shl i32 %343, 12
  %345 = load i32, ptr %9, align 4
  %346 = lshr i32 %345, 20
  %347 = or i32 %344, %346
  %348 = load i32, ptr %5, align 4
  %349 = add i32 %347, %348
  store i32 %349, ptr %8, align 4
  %350 = load i32, ptr %7, align 4
  %351 = load i32, ptr %8, align 4
  %352 = load i32, ptr %5, align 4
  %353 = and i32 %351, %352
  %354 = load i32, ptr %8, align 4
  %355 = xor i32 %354, -1
  %356 = load i32, ptr %6, align 4
  %357 = and i32 %355, %356
  %358 = or i32 %353, %357
  %359 = add i32 %350, %358
  %360 = load ptr, ptr %11, align 8
  %361 = getelementptr inbounds i32, ptr %360, i64 14
  %362 = load i32, ptr %361, align 4
  %363 = add i32 %359, %362
  %364 = add i32 %363, -1502002290
  store i32 %364, ptr %9, align 4
  %365 = load i32, ptr %9, align 4
  %366 = shl i32 %365, 17
  %367 = load i32, ptr %9, align 4
  %368 = lshr i32 %367, 15
  %369 = or i32 %366, %368
  %370 = load i32, ptr %8, align 4
  %371 = add i32 %369, %370
  store i32 %371, ptr %7, align 4
  %372 = load i32, ptr %6, align 4
  %373 = load i32, ptr %7, align 4
  %374 = load i32, ptr %8, align 4
  %375 = and i32 %373, %374
  %376 = load i32, ptr %7, align 4
  %377 = xor i32 %376, -1
  %378 = load i32, ptr %5, align 4
  %379 = and i32 %377, %378
  %380 = or i32 %375, %379
  %381 = add i32 %372, %380
  %382 = load ptr, ptr %11, align 8
  %383 = getelementptr inbounds i32, ptr %382, i64 15
  %384 = load i32, ptr %383, align 4
  %385 = add i32 %381, %384
  %386 = add i32 %385, 1236535329
  store i32 %386, ptr %9, align 4
  %387 = load i32, ptr %9, align 4
  %388 = shl i32 %387, 22
  %389 = load i32, ptr %9, align 4
  %390 = lshr i32 %389, 10
  %391 = or i32 %388, %390
  %392 = load i32, ptr %7, align 4
  %393 = add i32 %391, %392
  store i32 %393, ptr %6, align 4
  %394 = load i32, ptr %5, align 4
  %395 = load i32, ptr %6, align 4
  %396 = load i32, ptr %8, align 4
  %397 = and i32 %395, %396
  %398 = load i32, ptr %7, align 4
  %399 = load i32, ptr %8, align 4
  %400 = xor i32 %399, -1
  %401 = and i32 %398, %400
  %402 = or i32 %397, %401
  %403 = add i32 %394, %402
  %404 = load ptr, ptr %11, align 8
  %405 = getelementptr inbounds i32, ptr %404, i64 1
  %406 = load i32, ptr %405, align 4
  %407 = add i32 %403, %406
  %408 = add i32 %407, -165796510
  store i32 %408, ptr %9, align 4
  %409 = load i32, ptr %9, align 4
  %410 = shl i32 %409, 5
  %411 = load i32, ptr %9, align 4
  %412 = lshr i32 %411, 27
  %413 = or i32 %410, %412
  %414 = load i32, ptr %6, align 4
  %415 = add i32 %413, %414
  store i32 %415, ptr %5, align 4
  %416 = load i32, ptr %8, align 4
  %417 = load i32, ptr %5, align 4
  %418 = load i32, ptr %7, align 4
  %419 = and i32 %417, %418
  %420 = load i32, ptr %6, align 4
  %421 = load i32, ptr %7, align 4
  %422 = xor i32 %421, -1
  %423 = and i32 %420, %422
  %424 = or i32 %419, %423
  %425 = add i32 %416, %424
  %426 = load ptr, ptr %11, align 8
  %427 = getelementptr inbounds i32, ptr %426, i64 6
  %428 = load i32, ptr %427, align 4
  %429 = add i32 %425, %428
  %430 = add i32 %429, -1069501632
  store i32 %430, ptr %9, align 4
  %431 = load i32, ptr %9, align 4
  %432 = shl i32 %431, 9
  %433 = load i32, ptr %9, align 4
  %434 = lshr i32 %433, 23
  %435 = or i32 %432, %434
  %436 = load i32, ptr %5, align 4
  %437 = add i32 %435, %436
  store i32 %437, ptr %8, align 4
  %438 = load i32, ptr %7, align 4
  %439 = load i32, ptr %8, align 4
  %440 = load i32, ptr %6, align 4
  %441 = and i32 %439, %440
  %442 = load i32, ptr %5, align 4
  %443 = load i32, ptr %6, align 4
  %444 = xor i32 %443, -1
  %445 = and i32 %442, %444
  %446 = or i32 %441, %445
  %447 = add i32 %438, %446
  %448 = load ptr, ptr %11, align 8
  %449 = getelementptr inbounds i32, ptr %448, i64 11
  %450 = load i32, ptr %449, align 4
  %451 = add i32 %447, %450
  %452 = add i32 %451, 643717713
  store i32 %452, ptr %9, align 4
  %453 = load i32, ptr %9, align 4
  %454 = shl i32 %453, 14
  %455 = load i32, ptr %9, align 4
  %456 = lshr i32 %455, 18
  %457 = or i32 %454, %456
  %458 = load i32, ptr %8, align 4
  %459 = add i32 %457, %458
  store i32 %459, ptr %7, align 4
  %460 = load i32, ptr %6, align 4
  %461 = load i32, ptr %7, align 4
  %462 = load i32, ptr %5, align 4
  %463 = and i32 %461, %462
  %464 = load i32, ptr %8, align 4
  %465 = load i32, ptr %5, align 4
  %466 = xor i32 %465, -1
  %467 = and i32 %464, %466
  %468 = or i32 %463, %467
  %469 = add i32 %460, %468
  %470 = load ptr, ptr %11, align 8
  %471 = getelementptr inbounds i32, ptr %470, i64 0
  %472 = load i32, ptr %471, align 4
  %473 = add i32 %469, %472
  %474 = add i32 %473, -373897302
  store i32 %474, ptr %9, align 4
  %475 = load i32, ptr %9, align 4
  %476 = shl i32 %475, 20
  %477 = load i32, ptr %9, align 4
  %478 = lshr i32 %477, 12
  %479 = or i32 %476, %478
  %480 = load i32, ptr %7, align 4
  %481 = add i32 %479, %480
  store i32 %481, ptr %6, align 4
  %482 = load i32, ptr %5, align 4
  %483 = load i32, ptr %6, align 4
  %484 = load i32, ptr %8, align 4
  %485 = and i32 %483, %484
  %486 = load i32, ptr %7, align 4
  %487 = load i32, ptr %8, align 4
  %488 = xor i32 %487, -1
  %489 = and i32 %486, %488
  %490 = or i32 %485, %489
  %491 = add i32 %482, %490
  %492 = load ptr, ptr %11, align 8
  %493 = getelementptr inbounds i32, ptr %492, i64 5
  %494 = load i32, ptr %493, align 4
  %495 = add i32 %491, %494
  %496 = add i32 %495, -701558691
  store i32 %496, ptr %9, align 4
  %497 = load i32, ptr %9, align 4
  %498 = shl i32 %497, 5
  %499 = load i32, ptr %9, align 4
  %500 = lshr i32 %499, 27
  %501 = or i32 %498, %500
  %502 = load i32, ptr %6, align 4
  %503 = add i32 %501, %502
  store i32 %503, ptr %5, align 4
  %504 = load i32, ptr %8, align 4
  %505 = load i32, ptr %5, align 4
  %506 = load i32, ptr %7, align 4
  %507 = and i32 %505, %506
  %508 = load i32, ptr %6, align 4
  %509 = load i32, ptr %7, align 4
  %510 = xor i32 %509, -1
  %511 = and i32 %508, %510
  %512 = or i32 %507, %511
  %513 = add i32 %504, %512
  %514 = load ptr, ptr %11, align 8
  %515 = getelementptr inbounds i32, ptr %514, i64 10
  %516 = load i32, ptr %515, align 4
  %517 = add i32 %513, %516
  %518 = add i32 %517, 38016083
  store i32 %518, ptr %9, align 4
  %519 = load i32, ptr %9, align 4
  %520 = shl i32 %519, 9
  %521 = load i32, ptr %9, align 4
  %522 = lshr i32 %521, 23
  %523 = or i32 %520, %522
  %524 = load i32, ptr %5, align 4
  %525 = add i32 %523, %524
  store i32 %525, ptr %8, align 4
  %526 = load i32, ptr %7, align 4
  %527 = load i32, ptr %8, align 4
  %528 = load i32, ptr %6, align 4
  %529 = and i32 %527, %528
  %530 = load i32, ptr %5, align 4
  %531 = load i32, ptr %6, align 4
  %532 = xor i32 %531, -1
  %533 = and i32 %530, %532
  %534 = or i32 %529, %533
  %535 = add i32 %526, %534
  %536 = load ptr, ptr %11, align 8
  %537 = getelementptr inbounds i32, ptr %536, i64 15
  %538 = load i32, ptr %537, align 4
  %539 = add i32 %535, %538
  %540 = add i32 %539, -660478335
  store i32 %540, ptr %9, align 4
  %541 = load i32, ptr %9, align 4
  %542 = shl i32 %541, 14
  %543 = load i32, ptr %9, align 4
  %544 = lshr i32 %543, 18
  %545 = or i32 %542, %544
  %546 = load i32, ptr %8, align 4
  %547 = add i32 %545, %546
  store i32 %547, ptr %7, align 4
  %548 = load i32, ptr %6, align 4
  %549 = load i32, ptr %7, align 4
  %550 = load i32, ptr %5, align 4
  %551 = and i32 %549, %550
  %552 = load i32, ptr %8, align 4
  %553 = load i32, ptr %5, align 4
  %554 = xor i32 %553, -1
  %555 = and i32 %552, %554
  %556 = or i32 %551, %555
  %557 = add i32 %548, %556
  %558 = load ptr, ptr %11, align 8
  %559 = getelementptr inbounds i32, ptr %558, i64 4
  %560 = load i32, ptr %559, align 4
  %561 = add i32 %557, %560
  %562 = add i32 %561, -405537848
  store i32 %562, ptr %9, align 4
  %563 = load i32, ptr %9, align 4
  %564 = shl i32 %563, 20
  %565 = load i32, ptr %9, align 4
  %566 = lshr i32 %565, 12
  %567 = or i32 %564, %566
  %568 = load i32, ptr %7, align 4
  %569 = add i32 %567, %568
  store i32 %569, ptr %6, align 4
  %570 = load i32, ptr %5, align 4
  %571 = load i32, ptr %6, align 4
  %572 = load i32, ptr %8, align 4
  %573 = and i32 %571, %572
  %574 = load i32, ptr %7, align 4
  %575 = load i32, ptr %8, align 4
  %576 = xor i32 %575, -1
  %577 = and i32 %574, %576
  %578 = or i32 %573, %577
  %579 = add i32 %570, %578
  %580 = load ptr, ptr %11, align 8
  %581 = getelementptr inbounds i32, ptr %580, i64 9
  %582 = load i32, ptr %581, align 4
  %583 = add i32 %579, %582
  %584 = add i32 %583, 568446438
  store i32 %584, ptr %9, align 4
  %585 = load i32, ptr %9, align 4
  %586 = shl i32 %585, 5
  %587 = load i32, ptr %9, align 4
  %588 = lshr i32 %587, 27
  %589 = or i32 %586, %588
  %590 = load i32, ptr %6, align 4
  %591 = add i32 %589, %590
  store i32 %591, ptr %5, align 4
  %592 = load i32, ptr %8, align 4
  %593 = load i32, ptr %5, align 4
  %594 = load i32, ptr %7, align 4
  %595 = and i32 %593, %594
  %596 = load i32, ptr %6, align 4
  %597 = load i32, ptr %7, align 4
  %598 = xor i32 %597, -1
  %599 = and i32 %596, %598
  %600 = or i32 %595, %599
  %601 = add i32 %592, %600
  %602 = load ptr, ptr %11, align 8
  %603 = getelementptr inbounds i32, ptr %602, i64 14
  %604 = load i32, ptr %603, align 4
  %605 = add i32 %601, %604
  %606 = add i32 %605, -1019803690
  store i32 %606, ptr %9, align 4
  %607 = load i32, ptr %9, align 4
  %608 = shl i32 %607, 9
  %609 = load i32, ptr %9, align 4
  %610 = lshr i32 %609, 23
  %611 = or i32 %608, %610
  %612 = load i32, ptr %5, align 4
  %613 = add i32 %611, %612
  store i32 %613, ptr %8, align 4
  %614 = load i32, ptr %7, align 4
  %615 = load i32, ptr %8, align 4
  %616 = load i32, ptr %6, align 4
  %617 = and i32 %615, %616
  %618 = load i32, ptr %5, align 4
  %619 = load i32, ptr %6, align 4
  %620 = xor i32 %619, -1
  %621 = and i32 %618, %620
  %622 = or i32 %617, %621
  %623 = add i32 %614, %622
  %624 = load ptr, ptr %11, align 8
  %625 = getelementptr inbounds i32, ptr %624, i64 3
  %626 = load i32, ptr %625, align 4
  %627 = add i32 %623, %626
  %628 = add i32 %627, -187363961
  store i32 %628, ptr %9, align 4
  %629 = load i32, ptr %9, align 4
  %630 = shl i32 %629, 14
  %631 = load i32, ptr %9, align 4
  %632 = lshr i32 %631, 18
  %633 = or i32 %630, %632
  %634 = load i32, ptr %8, align 4
  %635 = add i32 %633, %634
  store i32 %635, ptr %7, align 4
  %636 = load i32, ptr %6, align 4
  %637 = load i32, ptr %7, align 4
  %638 = load i32, ptr %5, align 4
  %639 = and i32 %637, %638
  %640 = load i32, ptr %8, align 4
  %641 = load i32, ptr %5, align 4
  %642 = xor i32 %641, -1
  %643 = and i32 %640, %642
  %644 = or i32 %639, %643
  %645 = add i32 %636, %644
  %646 = load ptr, ptr %11, align 8
  %647 = getelementptr inbounds i32, ptr %646, i64 8
  %648 = load i32, ptr %647, align 4
  %649 = add i32 %645, %648
  %650 = add i32 %649, 1163531501
  store i32 %650, ptr %9, align 4
  %651 = load i32, ptr %9, align 4
  %652 = shl i32 %651, 20
  %653 = load i32, ptr %9, align 4
  %654 = lshr i32 %653, 12
  %655 = or i32 %652, %654
  %656 = load i32, ptr %7, align 4
  %657 = add i32 %655, %656
  store i32 %657, ptr %6, align 4
  %658 = load i32, ptr %5, align 4
  %659 = load i32, ptr %6, align 4
  %660 = load i32, ptr %8, align 4
  %661 = and i32 %659, %660
  %662 = load i32, ptr %7, align 4
  %663 = load i32, ptr %8, align 4
  %664 = xor i32 %663, -1
  %665 = and i32 %662, %664
  %666 = or i32 %661, %665
  %667 = add i32 %658, %666
  %668 = load ptr, ptr %11, align 8
  %669 = getelementptr inbounds i32, ptr %668, i64 13
  %670 = load i32, ptr %669, align 4
  %671 = add i32 %667, %670
  %672 = add i32 %671, -1444681467
  store i32 %672, ptr %9, align 4
  %673 = load i32, ptr %9, align 4
  %674 = shl i32 %673, 5
  %675 = load i32, ptr %9, align 4
  %676 = lshr i32 %675, 27
  %677 = or i32 %674, %676
  %678 = load i32, ptr %6, align 4
  %679 = add i32 %677, %678
  store i32 %679, ptr %5, align 4
  %680 = load i32, ptr %8, align 4
  %681 = load i32, ptr %5, align 4
  %682 = load i32, ptr %7, align 4
  %683 = and i32 %681, %682
  %684 = load i32, ptr %6, align 4
  %685 = load i32, ptr %7, align 4
  %686 = xor i32 %685, -1
  %687 = and i32 %684, %686
  %688 = or i32 %683, %687
  %689 = add i32 %680, %688
  %690 = load ptr, ptr %11, align 8
  %691 = getelementptr inbounds i32, ptr %690, i64 2
  %692 = load i32, ptr %691, align 4
  %693 = add i32 %689, %692
  %694 = add i32 %693, -51403784
  store i32 %694, ptr %9, align 4
  %695 = load i32, ptr %9, align 4
  %696 = shl i32 %695, 9
  %697 = load i32, ptr %9, align 4
  %698 = lshr i32 %697, 23
  %699 = or i32 %696, %698
  %700 = load i32, ptr %5, align 4
  %701 = add i32 %699, %700
  store i32 %701, ptr %8, align 4
  %702 = load i32, ptr %7, align 4
  %703 = load i32, ptr %8, align 4
  %704 = load i32, ptr %6, align 4
  %705 = and i32 %703, %704
  %706 = load i32, ptr %5, align 4
  %707 = load i32, ptr %6, align 4
  %708 = xor i32 %707, -1
  %709 = and i32 %706, %708
  %710 = or i32 %705, %709
  %711 = add i32 %702, %710
  %712 = load ptr, ptr %11, align 8
  %713 = getelementptr inbounds i32, ptr %712, i64 7
  %714 = load i32, ptr %713, align 4
  %715 = add i32 %711, %714
  %716 = add i32 %715, 1735328473
  store i32 %716, ptr %9, align 4
  %717 = load i32, ptr %9, align 4
  %718 = shl i32 %717, 14
  %719 = load i32, ptr %9, align 4
  %720 = lshr i32 %719, 18
  %721 = or i32 %718, %720
  %722 = load i32, ptr %8, align 4
  %723 = add i32 %721, %722
  store i32 %723, ptr %7, align 4
  %724 = load i32, ptr %6, align 4
  %725 = load i32, ptr %7, align 4
  %726 = load i32, ptr %5, align 4
  %727 = and i32 %725, %726
  %728 = load i32, ptr %8, align 4
  %729 = load i32, ptr %5, align 4
  %730 = xor i32 %729, -1
  %731 = and i32 %728, %730
  %732 = or i32 %727, %731
  %733 = add i32 %724, %732
  %734 = load ptr, ptr %11, align 8
  %735 = getelementptr inbounds i32, ptr %734, i64 12
  %736 = load i32, ptr %735, align 4
  %737 = add i32 %733, %736
  %738 = add i32 %737, -1926607734
  store i32 %738, ptr %9, align 4
  %739 = load i32, ptr %9, align 4
  %740 = shl i32 %739, 20
  %741 = load i32, ptr %9, align 4
  %742 = lshr i32 %741, 12
  %743 = or i32 %740, %742
  %744 = load i32, ptr %7, align 4
  %745 = add i32 %743, %744
  store i32 %745, ptr %6, align 4
  %746 = load i32, ptr %5, align 4
  %747 = load i32, ptr %6, align 4
  %748 = load i32, ptr %7, align 4
  %749 = xor i32 %747, %748
  %750 = load i32, ptr %8, align 4
  %751 = xor i32 %749, %750
  %752 = add i32 %746, %751
  %753 = load ptr, ptr %11, align 8
  %754 = getelementptr inbounds i32, ptr %753, i64 5
  %755 = load i32, ptr %754, align 4
  %756 = add i32 %752, %755
  %757 = add i32 %756, -378558
  store i32 %757, ptr %9, align 4
  %758 = load i32, ptr %9, align 4
  %759 = shl i32 %758, 4
  %760 = load i32, ptr %9, align 4
  %761 = lshr i32 %760, 28
  %762 = or i32 %759, %761
  %763 = load i32, ptr %6, align 4
  %764 = add i32 %762, %763
  store i32 %764, ptr %5, align 4
  %765 = load i32, ptr %8, align 4
  %766 = load i32, ptr %5, align 4
  %767 = load i32, ptr %6, align 4
  %768 = xor i32 %766, %767
  %769 = load i32, ptr %7, align 4
  %770 = xor i32 %768, %769
  %771 = add i32 %765, %770
  %772 = load ptr, ptr %11, align 8
  %773 = getelementptr inbounds i32, ptr %772, i64 8
  %774 = load i32, ptr %773, align 4
  %775 = add i32 %771, %774
  %776 = add i32 %775, -2022574463
  store i32 %776, ptr %9, align 4
  %777 = load i32, ptr %9, align 4
  %778 = shl i32 %777, 11
  %779 = load i32, ptr %9, align 4
  %780 = lshr i32 %779, 21
  %781 = or i32 %778, %780
  %782 = load i32, ptr %5, align 4
  %783 = add i32 %781, %782
  store i32 %783, ptr %8, align 4
  %784 = load i32, ptr %7, align 4
  %785 = load i32, ptr %8, align 4
  %786 = load i32, ptr %5, align 4
  %787 = xor i32 %785, %786
  %788 = load i32, ptr %6, align 4
  %789 = xor i32 %787, %788
  %790 = add i32 %784, %789
  %791 = load ptr, ptr %11, align 8
  %792 = getelementptr inbounds i32, ptr %791, i64 11
  %793 = load i32, ptr %792, align 4
  %794 = add i32 %790, %793
  %795 = add i32 %794, 1839030562
  store i32 %795, ptr %9, align 4
  %796 = load i32, ptr %9, align 4
  %797 = shl i32 %796, 16
  %798 = load i32, ptr %9, align 4
  %799 = lshr i32 %798, 16
  %800 = or i32 %797, %799
  %801 = load i32, ptr %8, align 4
  %802 = add i32 %800, %801
  store i32 %802, ptr %7, align 4
  %803 = load i32, ptr %6, align 4
  %804 = load i32, ptr %7, align 4
  %805 = load i32, ptr %8, align 4
  %806 = xor i32 %804, %805
  %807 = load i32, ptr %5, align 4
  %808 = xor i32 %806, %807
  %809 = add i32 %803, %808
  %810 = load ptr, ptr %11, align 8
  %811 = getelementptr inbounds i32, ptr %810, i64 14
  %812 = load i32, ptr %811, align 4
  %813 = add i32 %809, %812
  %814 = add i32 %813, -35309556
  store i32 %814, ptr %9, align 4
  %815 = load i32, ptr %9, align 4
  %816 = shl i32 %815, 23
  %817 = load i32, ptr %9, align 4
  %818 = lshr i32 %817, 9
  %819 = or i32 %816, %818
  %820 = load i32, ptr %7, align 4
  %821 = add i32 %819, %820
  store i32 %821, ptr %6, align 4
  %822 = load i32, ptr %5, align 4
  %823 = load i32, ptr %6, align 4
  %824 = load i32, ptr %7, align 4
  %825 = xor i32 %823, %824
  %826 = load i32, ptr %8, align 4
  %827 = xor i32 %825, %826
  %828 = add i32 %822, %827
  %829 = load ptr, ptr %11, align 8
  %830 = getelementptr inbounds i32, ptr %829, i64 1
  %831 = load i32, ptr %830, align 4
  %832 = add i32 %828, %831
  %833 = add i32 %832, -1530992060
  store i32 %833, ptr %9, align 4
  %834 = load i32, ptr %9, align 4
  %835 = shl i32 %834, 4
  %836 = load i32, ptr %9, align 4
  %837 = lshr i32 %836, 28
  %838 = or i32 %835, %837
  %839 = load i32, ptr %6, align 4
  %840 = add i32 %838, %839
  store i32 %840, ptr %5, align 4
  %841 = load i32, ptr %8, align 4
  %842 = load i32, ptr %5, align 4
  %843 = load i32, ptr %6, align 4
  %844 = xor i32 %842, %843
  %845 = load i32, ptr %7, align 4
  %846 = xor i32 %844, %845
  %847 = add i32 %841, %846
  %848 = load ptr, ptr %11, align 8
  %849 = getelementptr inbounds i32, ptr %848, i64 4
  %850 = load i32, ptr %849, align 4
  %851 = add i32 %847, %850
  %852 = add i32 %851, 1272893353
  store i32 %852, ptr %9, align 4
  %853 = load i32, ptr %9, align 4
  %854 = shl i32 %853, 11
  %855 = load i32, ptr %9, align 4
  %856 = lshr i32 %855, 21
  %857 = or i32 %854, %856
  %858 = load i32, ptr %5, align 4
  %859 = add i32 %857, %858
  store i32 %859, ptr %8, align 4
  %860 = load i32, ptr %7, align 4
  %861 = load i32, ptr %8, align 4
  %862 = load i32, ptr %5, align 4
  %863 = xor i32 %861, %862
  %864 = load i32, ptr %6, align 4
  %865 = xor i32 %863, %864
  %866 = add i32 %860, %865
  %867 = load ptr, ptr %11, align 8
  %868 = getelementptr inbounds i32, ptr %867, i64 7
  %869 = load i32, ptr %868, align 4
  %870 = add i32 %866, %869
  %871 = add i32 %870, -155497632
  store i32 %871, ptr %9, align 4
  %872 = load i32, ptr %9, align 4
  %873 = shl i32 %872, 16
  %874 = load i32, ptr %9, align 4
  %875 = lshr i32 %874, 16
  %876 = or i32 %873, %875
  %877 = load i32, ptr %8, align 4
  %878 = add i32 %876, %877
  store i32 %878, ptr %7, align 4
  %879 = load i32, ptr %6, align 4
  %880 = load i32, ptr %7, align 4
  %881 = load i32, ptr %8, align 4
  %882 = xor i32 %880, %881
  %883 = load i32, ptr %5, align 4
  %884 = xor i32 %882, %883
  %885 = add i32 %879, %884
  %886 = load ptr, ptr %11, align 8
  %887 = getelementptr inbounds i32, ptr %886, i64 10
  %888 = load i32, ptr %887, align 4
  %889 = add i32 %885, %888
  %890 = add i32 %889, -1094730640
  store i32 %890, ptr %9, align 4
  %891 = load i32, ptr %9, align 4
  %892 = shl i32 %891, 23
  %893 = load i32, ptr %9, align 4
  %894 = lshr i32 %893, 9
  %895 = or i32 %892, %894
  %896 = load i32, ptr %7, align 4
  %897 = add i32 %895, %896
  store i32 %897, ptr %6, align 4
  %898 = load i32, ptr %5, align 4
  %899 = load i32, ptr %6, align 4
  %900 = load i32, ptr %7, align 4
  %901 = xor i32 %899, %900
  %902 = load i32, ptr %8, align 4
  %903 = xor i32 %901, %902
  %904 = add i32 %898, %903
  %905 = load ptr, ptr %11, align 8
  %906 = getelementptr inbounds i32, ptr %905, i64 13
  %907 = load i32, ptr %906, align 4
  %908 = add i32 %904, %907
  %909 = add i32 %908, 681279174
  store i32 %909, ptr %9, align 4
  %910 = load i32, ptr %9, align 4
  %911 = shl i32 %910, 4
  %912 = load i32, ptr %9, align 4
  %913 = lshr i32 %912, 28
  %914 = or i32 %911, %913
  %915 = load i32, ptr %6, align 4
  %916 = add i32 %914, %915
  store i32 %916, ptr %5, align 4
  %917 = load i32, ptr %8, align 4
  %918 = load i32, ptr %5, align 4
  %919 = load i32, ptr %6, align 4
  %920 = xor i32 %918, %919
  %921 = load i32, ptr %7, align 4
  %922 = xor i32 %920, %921
  %923 = add i32 %917, %922
  %924 = load ptr, ptr %11, align 8
  %925 = getelementptr inbounds i32, ptr %924, i64 0
  %926 = load i32, ptr %925, align 4
  %927 = add i32 %923, %926
  %928 = add i32 %927, -358537222
  store i32 %928, ptr %9, align 4
  %929 = load i32, ptr %9, align 4
  %930 = shl i32 %929, 11
  %931 = load i32, ptr %9, align 4
  %932 = lshr i32 %931, 21
  %933 = or i32 %930, %932
  %934 = load i32, ptr %5, align 4
  %935 = add i32 %933, %934
  store i32 %935, ptr %8, align 4
  %936 = load i32, ptr %7, align 4
  %937 = load i32, ptr %8, align 4
  %938 = load i32, ptr %5, align 4
  %939 = xor i32 %937, %938
  %940 = load i32, ptr %6, align 4
  %941 = xor i32 %939, %940
  %942 = add i32 %936, %941
  %943 = load ptr, ptr %11, align 8
  %944 = getelementptr inbounds i32, ptr %943, i64 3
  %945 = load i32, ptr %944, align 4
  %946 = add i32 %942, %945
  %947 = add i32 %946, -722521979
  store i32 %947, ptr %9, align 4
  %948 = load i32, ptr %9, align 4
  %949 = shl i32 %948, 16
  %950 = load i32, ptr %9, align 4
  %951 = lshr i32 %950, 16
  %952 = or i32 %949, %951
  %953 = load i32, ptr %8, align 4
  %954 = add i32 %952, %953
  store i32 %954, ptr %7, align 4
  %955 = load i32, ptr %6, align 4
  %956 = load i32, ptr %7, align 4
  %957 = load i32, ptr %8, align 4
  %958 = xor i32 %956, %957
  %959 = load i32, ptr %5, align 4
  %960 = xor i32 %958, %959
  %961 = add i32 %955, %960
  %962 = load ptr, ptr %11, align 8
  %963 = getelementptr inbounds i32, ptr %962, i64 6
  %964 = load i32, ptr %963, align 4
  %965 = add i32 %961, %964
  %966 = add i32 %965, 76029189
  store i32 %966, ptr %9, align 4
  %967 = load i32, ptr %9, align 4
  %968 = shl i32 %967, 23
  %969 = load i32, ptr %9, align 4
  %970 = lshr i32 %969, 9
  %971 = or i32 %968, %970
  %972 = load i32, ptr %7, align 4
  %973 = add i32 %971, %972
  store i32 %973, ptr %6, align 4
  %974 = load i32, ptr %5, align 4
  %975 = load i32, ptr %6, align 4
  %976 = load i32, ptr %7, align 4
  %977 = xor i32 %975, %976
  %978 = load i32, ptr %8, align 4
  %979 = xor i32 %977, %978
  %980 = add i32 %974, %979
  %981 = load ptr, ptr %11, align 8
  %982 = getelementptr inbounds i32, ptr %981, i64 9
  %983 = load i32, ptr %982, align 4
  %984 = add i32 %980, %983
  %985 = add i32 %984, -640364487
  store i32 %985, ptr %9, align 4
  %986 = load i32, ptr %9, align 4
  %987 = shl i32 %986, 4
  %988 = load i32, ptr %9, align 4
  %989 = lshr i32 %988, 28
  %990 = or i32 %987, %989
  %991 = load i32, ptr %6, align 4
  %992 = add i32 %990, %991
  store i32 %992, ptr %5, align 4
  %993 = load i32, ptr %8, align 4
  %994 = load i32, ptr %5, align 4
  %995 = load i32, ptr %6, align 4
  %996 = xor i32 %994, %995
  %997 = load i32, ptr %7, align 4
  %998 = xor i32 %996, %997
  %999 = add i32 %993, %998
  %1000 = load ptr, ptr %11, align 8
  %1001 = getelementptr inbounds i32, ptr %1000, i64 12
  %1002 = load i32, ptr %1001, align 4
  %1003 = add i32 %999, %1002
  %1004 = add i32 %1003, -421815835
  store i32 %1004, ptr %9, align 4
  %1005 = load i32, ptr %9, align 4
  %1006 = shl i32 %1005, 11
  %1007 = load i32, ptr %9, align 4
  %1008 = lshr i32 %1007, 21
  %1009 = or i32 %1006, %1008
  %1010 = load i32, ptr %5, align 4
  %1011 = add i32 %1009, %1010
  store i32 %1011, ptr %8, align 4
  %1012 = load i32, ptr %7, align 4
  %1013 = load i32, ptr %8, align 4
  %1014 = load i32, ptr %5, align 4
  %1015 = xor i32 %1013, %1014
  %1016 = load i32, ptr %6, align 4
  %1017 = xor i32 %1015, %1016
  %1018 = add i32 %1012, %1017
  %1019 = load ptr, ptr %11, align 8
  %1020 = getelementptr inbounds i32, ptr %1019, i64 15
  %1021 = load i32, ptr %1020, align 4
  %1022 = add i32 %1018, %1021
  %1023 = add i32 %1022, 530742520
  store i32 %1023, ptr %9, align 4
  %1024 = load i32, ptr %9, align 4
  %1025 = shl i32 %1024, 16
  %1026 = load i32, ptr %9, align 4
  %1027 = lshr i32 %1026, 16
  %1028 = or i32 %1025, %1027
  %1029 = load i32, ptr %8, align 4
  %1030 = add i32 %1028, %1029
  store i32 %1030, ptr %7, align 4
  %1031 = load i32, ptr %6, align 4
  %1032 = load i32, ptr %7, align 4
  %1033 = load i32, ptr %8, align 4
  %1034 = xor i32 %1032, %1033
  %1035 = load i32, ptr %5, align 4
  %1036 = xor i32 %1034, %1035
  %1037 = add i32 %1031, %1036
  %1038 = load ptr, ptr %11, align 8
  %1039 = getelementptr inbounds i32, ptr %1038, i64 2
  %1040 = load i32, ptr %1039, align 4
  %1041 = add i32 %1037, %1040
  %1042 = add i32 %1041, -995338651
  store i32 %1042, ptr %9, align 4
  %1043 = load i32, ptr %9, align 4
  %1044 = shl i32 %1043, 23
  %1045 = load i32, ptr %9, align 4
  %1046 = lshr i32 %1045, 9
  %1047 = or i32 %1044, %1046
  %1048 = load i32, ptr %7, align 4
  %1049 = add i32 %1047, %1048
  store i32 %1049, ptr %6, align 4
  %1050 = load i32, ptr %5, align 4
  %1051 = load i32, ptr %7, align 4
  %1052 = load i32, ptr %6, align 4
  %1053 = load i32, ptr %8, align 4
  %1054 = xor i32 %1053, -1
  %1055 = or i32 %1052, %1054
  %1056 = xor i32 %1051, %1055
  %1057 = add i32 %1050, %1056
  %1058 = load ptr, ptr %11, align 8
  %1059 = getelementptr inbounds i32, ptr %1058, i64 0
  %1060 = load i32, ptr %1059, align 4
  %1061 = add i32 %1057, %1060
  %1062 = add i32 %1061, -198630844
  store i32 %1062, ptr %9, align 4
  %1063 = load i32, ptr %9, align 4
  %1064 = shl i32 %1063, 6
  %1065 = load i32, ptr %9, align 4
  %1066 = lshr i32 %1065, 26
  %1067 = or i32 %1064, %1066
  %1068 = load i32, ptr %6, align 4
  %1069 = add i32 %1067, %1068
  store i32 %1069, ptr %5, align 4
  %1070 = load i32, ptr %8, align 4
  %1071 = load i32, ptr %6, align 4
  %1072 = load i32, ptr %5, align 4
  %1073 = load i32, ptr %7, align 4
  %1074 = xor i32 %1073, -1
  %1075 = or i32 %1072, %1074
  %1076 = xor i32 %1071, %1075
  %1077 = add i32 %1070, %1076
  %1078 = load ptr, ptr %11, align 8
  %1079 = getelementptr inbounds i32, ptr %1078, i64 7
  %1080 = load i32, ptr %1079, align 4
  %1081 = add i32 %1077, %1080
  %1082 = add i32 %1081, 1126891415
  store i32 %1082, ptr %9, align 4
  %1083 = load i32, ptr %9, align 4
  %1084 = shl i32 %1083, 10
  %1085 = load i32, ptr %9, align 4
  %1086 = lshr i32 %1085, 22
  %1087 = or i32 %1084, %1086
  %1088 = load i32, ptr %5, align 4
  %1089 = add i32 %1087, %1088
  store i32 %1089, ptr %8, align 4
  %1090 = load i32, ptr %7, align 4
  %1091 = load i32, ptr %5, align 4
  %1092 = load i32, ptr %8, align 4
  %1093 = load i32, ptr %6, align 4
  %1094 = xor i32 %1093, -1
  %1095 = or i32 %1092, %1094
  %1096 = xor i32 %1091, %1095
  %1097 = add i32 %1090, %1096
  %1098 = load ptr, ptr %11, align 8
  %1099 = getelementptr inbounds i32, ptr %1098, i64 14
  %1100 = load i32, ptr %1099, align 4
  %1101 = add i32 %1097, %1100
  %1102 = add i32 %1101, -1416354905
  store i32 %1102, ptr %9, align 4
  %1103 = load i32, ptr %9, align 4
  %1104 = shl i32 %1103, 15
  %1105 = load i32, ptr %9, align 4
  %1106 = lshr i32 %1105, 17
  %1107 = or i32 %1104, %1106
  %1108 = load i32, ptr %8, align 4
  %1109 = add i32 %1107, %1108
  store i32 %1109, ptr %7, align 4
  %1110 = load i32, ptr %6, align 4
  %1111 = load i32, ptr %8, align 4
  %1112 = load i32, ptr %7, align 4
  %1113 = load i32, ptr %5, align 4
  %1114 = xor i32 %1113, -1
  %1115 = or i32 %1112, %1114
  %1116 = xor i32 %1111, %1115
  %1117 = add i32 %1110, %1116
  %1118 = load ptr, ptr %11, align 8
  %1119 = getelementptr inbounds i32, ptr %1118, i64 5
  %1120 = load i32, ptr %1119, align 4
  %1121 = add i32 %1117, %1120
  %1122 = add i32 %1121, -57434055
  store i32 %1122, ptr %9, align 4
  %1123 = load i32, ptr %9, align 4
  %1124 = shl i32 %1123, 21
  %1125 = load i32, ptr %9, align 4
  %1126 = lshr i32 %1125, 11
  %1127 = or i32 %1124, %1126
  %1128 = load i32, ptr %7, align 4
  %1129 = add i32 %1127, %1128
  store i32 %1129, ptr %6, align 4
  %1130 = load i32, ptr %5, align 4
  %1131 = load i32, ptr %7, align 4
  %1132 = load i32, ptr %6, align 4
  %1133 = load i32, ptr %8, align 4
  %1134 = xor i32 %1133, -1
  %1135 = or i32 %1132, %1134
  %1136 = xor i32 %1131, %1135
  %1137 = add i32 %1130, %1136
  %1138 = load ptr, ptr %11, align 8
  %1139 = getelementptr inbounds i32, ptr %1138, i64 12
  %1140 = load i32, ptr %1139, align 4
  %1141 = add i32 %1137, %1140
  %1142 = add i32 %1141, 1700485571
  store i32 %1142, ptr %9, align 4
  %1143 = load i32, ptr %9, align 4
  %1144 = shl i32 %1143, 6
  %1145 = load i32, ptr %9, align 4
  %1146 = lshr i32 %1145, 26
  %1147 = or i32 %1144, %1146
  %1148 = load i32, ptr %6, align 4
  %1149 = add i32 %1147, %1148
  store i32 %1149, ptr %5, align 4
  %1150 = load i32, ptr %8, align 4
  %1151 = load i32, ptr %6, align 4
  %1152 = load i32, ptr %5, align 4
  %1153 = load i32, ptr %7, align 4
  %1154 = xor i32 %1153, -1
  %1155 = or i32 %1152, %1154
  %1156 = xor i32 %1151, %1155
  %1157 = add i32 %1150, %1156
  %1158 = load ptr, ptr %11, align 8
  %1159 = getelementptr inbounds i32, ptr %1158, i64 3
  %1160 = load i32, ptr %1159, align 4
  %1161 = add i32 %1157, %1160
  %1162 = add i32 %1161, -1894986606
  store i32 %1162, ptr %9, align 4
  %1163 = load i32, ptr %9, align 4
  %1164 = shl i32 %1163, 10
  %1165 = load i32, ptr %9, align 4
  %1166 = lshr i32 %1165, 22
  %1167 = or i32 %1164, %1166
  %1168 = load i32, ptr %5, align 4
  %1169 = add i32 %1167, %1168
  store i32 %1169, ptr %8, align 4
  %1170 = load i32, ptr %7, align 4
  %1171 = load i32, ptr %5, align 4
  %1172 = load i32, ptr %8, align 4
  %1173 = load i32, ptr %6, align 4
  %1174 = xor i32 %1173, -1
  %1175 = or i32 %1172, %1174
  %1176 = xor i32 %1171, %1175
  %1177 = add i32 %1170, %1176
  %1178 = load ptr, ptr %11, align 8
  %1179 = getelementptr inbounds i32, ptr %1178, i64 10
  %1180 = load i32, ptr %1179, align 4
  %1181 = add i32 %1177, %1180
  %1182 = add i32 %1181, -1051523
  store i32 %1182, ptr %9, align 4
  %1183 = load i32, ptr %9, align 4
  %1184 = shl i32 %1183, 15
  %1185 = load i32, ptr %9, align 4
  %1186 = lshr i32 %1185, 17
  %1187 = or i32 %1184, %1186
  %1188 = load i32, ptr %8, align 4
  %1189 = add i32 %1187, %1188
  store i32 %1189, ptr %7, align 4
  %1190 = load i32, ptr %6, align 4
  %1191 = load i32, ptr %8, align 4
  %1192 = load i32, ptr %7, align 4
  %1193 = load i32, ptr %5, align 4
  %1194 = xor i32 %1193, -1
  %1195 = or i32 %1192, %1194
  %1196 = xor i32 %1191, %1195
  %1197 = add i32 %1190, %1196
  %1198 = load ptr, ptr %11, align 8
  %1199 = getelementptr inbounds i32, ptr %1198, i64 1
  %1200 = load i32, ptr %1199, align 4
  %1201 = add i32 %1197, %1200
  %1202 = add i32 %1201, -2054922799
  store i32 %1202, ptr %9, align 4
  %1203 = load i32, ptr %9, align 4
  %1204 = shl i32 %1203, 21
  %1205 = load i32, ptr %9, align 4
  %1206 = lshr i32 %1205, 11
  %1207 = or i32 %1204, %1206
  %1208 = load i32, ptr %7, align 4
  %1209 = add i32 %1207, %1208
  store i32 %1209, ptr %6, align 4
  %1210 = load i32, ptr %5, align 4
  %1211 = load i32, ptr %7, align 4
  %1212 = load i32, ptr %6, align 4
  %1213 = load i32, ptr %8, align 4
  %1214 = xor i32 %1213, -1
  %1215 = or i32 %1212, %1214
  %1216 = xor i32 %1211, %1215
  %1217 = add i32 %1210, %1216
  %1218 = load ptr, ptr %11, align 8
  %1219 = getelementptr inbounds i32, ptr %1218, i64 8
  %1220 = load i32, ptr %1219, align 4
  %1221 = add i32 %1217, %1220
  %1222 = add i32 %1221, 1873313359
  store i32 %1222, ptr %9, align 4
  %1223 = load i32, ptr %9, align 4
  %1224 = shl i32 %1223, 6
  %1225 = load i32, ptr %9, align 4
  %1226 = lshr i32 %1225, 26
  %1227 = or i32 %1224, %1226
  %1228 = load i32, ptr %6, align 4
  %1229 = add i32 %1227, %1228
  store i32 %1229, ptr %5, align 4
  %1230 = load i32, ptr %8, align 4
  %1231 = load i32, ptr %6, align 4
  %1232 = load i32, ptr %5, align 4
  %1233 = load i32, ptr %7, align 4
  %1234 = xor i32 %1233, -1
  %1235 = or i32 %1232, %1234
  %1236 = xor i32 %1231, %1235
  %1237 = add i32 %1230, %1236
  %1238 = load ptr, ptr %11, align 8
  %1239 = getelementptr inbounds i32, ptr %1238, i64 15
  %1240 = load i32, ptr %1239, align 4
  %1241 = add i32 %1237, %1240
  %1242 = add i32 %1241, -30611744
  store i32 %1242, ptr %9, align 4
  %1243 = load i32, ptr %9, align 4
  %1244 = shl i32 %1243, 10
  %1245 = load i32, ptr %9, align 4
  %1246 = lshr i32 %1245, 22
  %1247 = or i32 %1244, %1246
  %1248 = load i32, ptr %5, align 4
  %1249 = add i32 %1247, %1248
  store i32 %1249, ptr %8, align 4
  %1250 = load i32, ptr %7, align 4
  %1251 = load i32, ptr %5, align 4
  %1252 = load i32, ptr %8, align 4
  %1253 = load i32, ptr %6, align 4
  %1254 = xor i32 %1253, -1
  %1255 = or i32 %1252, %1254
  %1256 = xor i32 %1251, %1255
  %1257 = add i32 %1250, %1256
  %1258 = load ptr, ptr %11, align 8
  %1259 = getelementptr inbounds i32, ptr %1258, i64 6
  %1260 = load i32, ptr %1259, align 4
  %1261 = add i32 %1257, %1260
  %1262 = add i32 %1261, -1560198380
  store i32 %1262, ptr %9, align 4
  %1263 = load i32, ptr %9, align 4
  %1264 = shl i32 %1263, 15
  %1265 = load i32, ptr %9, align 4
  %1266 = lshr i32 %1265, 17
  %1267 = or i32 %1264, %1266
  %1268 = load i32, ptr %8, align 4
  %1269 = add i32 %1267, %1268
  store i32 %1269, ptr %7, align 4
  %1270 = load i32, ptr %6, align 4
  %1271 = load i32, ptr %8, align 4
  %1272 = load i32, ptr %7, align 4
  %1273 = load i32, ptr %5, align 4
  %1274 = xor i32 %1273, -1
  %1275 = or i32 %1272, %1274
  %1276 = xor i32 %1271, %1275
  %1277 = add i32 %1270, %1276
  %1278 = load ptr, ptr %11, align 8
  %1279 = getelementptr inbounds i32, ptr %1278, i64 13
  %1280 = load i32, ptr %1279, align 4
  %1281 = add i32 %1277, %1280
  %1282 = add i32 %1281, 1309151649
  store i32 %1282, ptr %9, align 4
  %1283 = load i32, ptr %9, align 4
  %1284 = shl i32 %1283, 21
  %1285 = load i32, ptr %9, align 4
  %1286 = lshr i32 %1285, 11
  %1287 = or i32 %1284, %1286
  %1288 = load i32, ptr %7, align 4
  %1289 = add i32 %1287, %1288
  store i32 %1289, ptr %6, align 4
  %1290 = load i32, ptr %5, align 4
  %1291 = load i32, ptr %7, align 4
  %1292 = load i32, ptr %6, align 4
  %1293 = load i32, ptr %8, align 4
  %1294 = xor i32 %1293, -1
  %1295 = or i32 %1292, %1294
  %1296 = xor i32 %1291, %1295
  %1297 = add i32 %1290, %1296
  %1298 = load ptr, ptr %11, align 8
  %1299 = getelementptr inbounds i32, ptr %1298, i64 4
  %1300 = load i32, ptr %1299, align 4
  %1301 = add i32 %1297, %1300
  %1302 = add i32 %1301, -145523070
  store i32 %1302, ptr %9, align 4
  %1303 = load i32, ptr %9, align 4
  %1304 = shl i32 %1303, 6
  %1305 = load i32, ptr %9, align 4
  %1306 = lshr i32 %1305, 26
  %1307 = or i32 %1304, %1306
  %1308 = load i32, ptr %6, align 4
  %1309 = add i32 %1307, %1308
  store i32 %1309, ptr %5, align 4
  %1310 = load i32, ptr %8, align 4
  %1311 = load i32, ptr %6, align 4
  %1312 = load i32, ptr %5, align 4
  %1313 = load i32, ptr %7, align 4
  %1314 = xor i32 %1313, -1
  %1315 = or i32 %1312, %1314
  %1316 = xor i32 %1311, %1315
  %1317 = add i32 %1310, %1316
  %1318 = load ptr, ptr %11, align 8
  %1319 = getelementptr inbounds i32, ptr %1318, i64 11
  %1320 = load i32, ptr %1319, align 4
  %1321 = add i32 %1317, %1320
  %1322 = add i32 %1321, -1120210379
  store i32 %1322, ptr %9, align 4
  %1323 = load i32, ptr %9, align 4
  %1324 = shl i32 %1323, 10
  %1325 = load i32, ptr %9, align 4
  %1326 = lshr i32 %1325, 22
  %1327 = or i32 %1324, %1326
  %1328 = load i32, ptr %5, align 4
  %1329 = add i32 %1327, %1328
  store i32 %1329, ptr %8, align 4
  %1330 = load i32, ptr %7, align 4
  %1331 = load i32, ptr %5, align 4
  %1332 = load i32, ptr %8, align 4
  %1333 = load i32, ptr %6, align 4
  %1334 = xor i32 %1333, -1
  %1335 = or i32 %1332, %1334
  %1336 = xor i32 %1331, %1335
  %1337 = add i32 %1330, %1336
  %1338 = load ptr, ptr %11, align 8
  %1339 = getelementptr inbounds i32, ptr %1338, i64 2
  %1340 = load i32, ptr %1339, align 4
  %1341 = add i32 %1337, %1340
  %1342 = add i32 %1341, 718787259
  store i32 %1342, ptr %9, align 4
  %1343 = load i32, ptr %9, align 4
  %1344 = shl i32 %1343, 15
  %1345 = load i32, ptr %9, align 4
  %1346 = lshr i32 %1345, 17
  %1347 = or i32 %1344, %1346
  %1348 = load i32, ptr %8, align 4
  %1349 = add i32 %1347, %1348
  store i32 %1349, ptr %7, align 4
  %1350 = load i32, ptr %6, align 4
  %1351 = load i32, ptr %8, align 4
  %1352 = load i32, ptr %7, align 4
  %1353 = load i32, ptr %5, align 4
  %1354 = xor i32 %1353, -1
  %1355 = or i32 %1352, %1354
  %1356 = xor i32 %1351, %1355
  %1357 = add i32 %1350, %1356
  %1358 = load ptr, ptr %11, align 8
  %1359 = getelementptr inbounds i32, ptr %1358, i64 9
  %1360 = load i32, ptr %1359, align 4
  %1361 = add i32 %1357, %1360
  %1362 = add i32 %1361, -343485551
  store i32 %1362, ptr %9, align 4
  %1363 = load i32, ptr %9, align 4
  %1364 = shl i32 %1363, 21
  %1365 = load i32, ptr %9, align 4
  %1366 = lshr i32 %1365, 11
  %1367 = or i32 %1364, %1366
  %1368 = load i32, ptr %7, align 4
  %1369 = add i32 %1367, %1368
  store i32 %1369, ptr %6, align 4
  %1370 = load i32, ptr %5, align 4
  %1371 = load ptr, ptr %3, align 8
  %1372 = getelementptr inbounds nuw %struct.md5_state_s, ptr %1371, i32 0, i32 1
  %1373 = getelementptr inbounds [4 x i32], ptr %1372, i64 0, i64 0
  %1374 = load i32, ptr %1373, align 4
  %1375 = add i32 %1374, %1370
  store i32 %1375, ptr %1373, align 4
  %1376 = load i32, ptr %6, align 4
  %1377 = load ptr, ptr %3, align 8
  %1378 = getelementptr inbounds nuw %struct.md5_state_s, ptr %1377, i32 0, i32 1
  %1379 = getelementptr inbounds [4 x i32], ptr %1378, i64 0, i64 1
  %1380 = load i32, ptr %1379, align 4
  %1381 = add i32 %1380, %1376
  store i32 %1381, ptr %1379, align 4
  %1382 = load i32, ptr %7, align 4
  %1383 = load ptr, ptr %3, align 8
  %1384 = getelementptr inbounds nuw %struct.md5_state_s, ptr %1383, i32 0, i32 1
  %1385 = getelementptr inbounds [4 x i32], ptr %1384, i64 0, i64 2
  %1386 = load i32, ptr %1385, align 4
  %1387 = add i32 %1386, %1382
  store i32 %1387, ptr %1385, align 4
  %1388 = load i32, ptr %8, align 4
  %1389 = load ptr, ptr %3, align 8
  %1390 = getelementptr inbounds nuw %struct.md5_state_s, ptr %1389, i32 0, i32 1
  %1391 = getelementptr inbounds [4 x i32], ptr %1390, i64 0, i64 3
  %1392 = load i32, ptr %1391, align 4
  %1393 = add i32 %1392, %1388
  store i32 %1393, ptr %1391, align 4
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
