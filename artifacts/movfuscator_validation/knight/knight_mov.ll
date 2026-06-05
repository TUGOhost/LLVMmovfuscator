; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/knight/knight.ll'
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
@arm_lite_block_table_init_board = private global [23 x ptr] [ptr @init_board, ptr blockaddress(@init_board, %32), ptr blockaddress(@init_board, %37), ptr blockaddress(@init_board, %61), ptr blockaddress(@init_board, %64), ptr blockaddress(@init_board, %77), ptr blockaddress(@init_board, %82), ptr blockaddress(@init_board, %83), ptr blockaddress(@init_board, %88), ptr blockaddress(@init_board, %89), ptr blockaddress(@init_board, %93), ptr blockaddress(@init_board, %119), ptr blockaddress(@init_board, %129), ptr blockaddress(@init_board, %133), ptr blockaddress(@init_board, %138), ptr blockaddress(@init_board, %142), ptr blockaddress(@init_board, %146), ptr blockaddress(@init_board, %161), ptr blockaddress(@init_board, %164), ptr blockaddress(@init_board, %165), ptr blockaddress(@init_board, %168), ptr blockaddress(@init_board, %169), ptr blockaddress(@init_board, %172)]
@arm_lite_block_table_walk_board = private global [16 x ptr] [ptr @walk_board, ptr blockaddress(@walk_board, %22), ptr blockaddress(@walk_board, %31), ptr blockaddress(@walk_board, %35), ptr blockaddress(@walk_board, %56), ptr blockaddress(@walk_board, %59), ptr blockaddress(@walk_board, %60), ptr blockaddress(@walk_board, %64), ptr blockaddress(@walk_board, %88), ptr blockaddress(@walk_board, %111), ptr blockaddress(@walk_board, %112), ptr blockaddress(@walk_board, %115), ptr blockaddress(@walk_board, %119), ptr blockaddress(@walk_board, %130), ptr blockaddress(@walk_board, %135), ptr blockaddress(@walk_board, %142)]
@arm_lite_block_table_solve = private global [9 x ptr] [ptr @solve, ptr blockaddress(@solve, %27), ptr blockaddress(@solve, %41), ptr blockaddress(@solve, %43), ptr blockaddress(@solve, %49), ptr blockaddress(@solve, %52), ptr blockaddress(@solve, %57), ptr blockaddress(@solve, %59), ptr blockaddress(@solve, %62)]
@arm_lite_block_table_main = private global [7 x ptr] [ptr @main, ptr blockaddress(@main, %11), ptr blockaddress(@main, %18), ptr blockaddress(@main, %19), ptr blockaddress(@main, %23), ptr blockaddress(@main, %30), ptr blockaddress(@main, %32)]

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @init_board(i32 noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %.reg2mem = alloca i1, align 1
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
  %17 = add i32 %16, 4
  store i32 %17, ptr %14, align 4
  %18 = load i32, ptr %6, align 4
  %19 = add i32 %18, 4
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
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 1) #5
  br label %32

32:                                               ; preds = %61, %4
  %33 = load i32, ptr %9, align 4
  %34 = load i32, ptr %15, align 4
  %35 = icmp slt i32 %33, %34
  %36 = zext i1 %35 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 %36, i32 4, i32 2) #5
  br i1 %35, label %37, label %64

37:                                               ; preds = %32
  %38 = load ptr, ptr %7, align 8
  %39 = load i32, ptr %9, align 4
  %40 = sub i32 %39, 1
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds ptr, ptr %38, i64 %41
  %43 = load ptr, ptr %42, align 8
  %44 = load i32, ptr %14, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds i8, ptr %43, i64 %45
  %47 = load ptr, ptr %7, align 8
  %48 = load i32, ptr %9, align 4
  %49 = sext i32 %48 to i64
  %50 = getelementptr inbounds ptr, ptr %47, i64 %49
  store ptr %46, ptr %50, align 8
  %51 = load ptr, ptr %7, align 8
  %52 = load i32, ptr %9, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds ptr, ptr %51, i64 %53
  %55 = load ptr, ptr %54, align 8
  %56 = getelementptr inbounds i8, ptr %55, i64 2
  %57 = load ptr, ptr %8, align 8
  %58 = load i32, ptr %9, align 4
  %59 = sext i32 %58 to i64
  %60 = getelementptr inbounds ptr, ptr %57, i64 %59
  store ptr %56, ptr %60, align 8
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 3) #5
  br label %61

61:                                               ; preds = %37
  %62 = load i32, ptr %9, align 4
  %63 = add i32 %62, 1
  store i32 %63, ptr %9, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 1) #5
  br label %32

64:                                               ; preds = %32
  %65 = load ptr, ptr %7, align 8
  %66 = getelementptr inbounds ptr, ptr %65, i64 0
  %67 = load ptr, ptr %66, align 8
  %68 = load i32, ptr %14, align 4
  %69 = load i32, ptr %15, align 4
  %70 = mul i32 %68, %69
  %71 = sext i32 %70 to i64
  %72 = load ptr, ptr %7, align 8
  %73 = getelementptr inbounds ptr, ptr %72, i64 0
  %74 = load ptr, ptr %73, align 8
  %75 = call i64 @llvm.objectsize.i64.p0(ptr %74, i1 false, i1 true, i1 false)
  %76 = call ptr @__memset_chk(ptr noundef %67, i32 noundef 255, i64 noundef %71, i64 noundef %75) #5
  store i32 0, ptr %9, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 5) #5
  br label %77

77:                                               ; preds = %169, %64
  %78 = load i32, ptr %9, align 4
  %79 = load i32, ptr %6, align 4
  %80 = icmp slt i32 %78, %79
  %81 = zext i1 %80 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 %81, i32 22, i32 6) #5
  br i1 %80, label %82, label %172

82:                                               ; preds = %77
  store i32 0, ptr %10, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 7) #5
  br label %83

83:                                               ; preds = %165, %82
  %84 = load i32, ptr %10, align 4
  %85 = load i32, ptr %5, align 4
  %86 = icmp slt i32 %84, %85
  %87 = zext i1 %86 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 %87, i32 20, i32 8) #5
  br i1 %86, label %88, label %168

88:                                               ; preds = %83
  store i32 0, ptr %11, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 9) #5
  br label %89

89:                                               ; preds = %161, %88
  %90 = load i32, ptr %11, align 4
  %91 = icmp slt i32 %90, 8
  %92 = zext i1 %91 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 %92, i32 18, i32 10) #5
  br i1 %91, label %93, label %164

93:                                               ; preds = %89
  %94 = load i32, ptr %10, align 4
  %95 = load i32, ptr %11, align 4
  %96 = sext i32 %95 to i64
  %97 = getelementptr inbounds [8 x i32], ptr @dx, i64 0, i64 %96
  %98 = load i32, ptr %97, align 4
  %99 = add i32 %94, %98
  store i32 %99, ptr %12, align 4
  %100 = load i32, ptr %9, align 4
  %101 = load i32, ptr %11, align 4
  %102 = sext i32 %101 to i64
  %103 = getelementptr inbounds [8 x i32], ptr @dy, i64 0, i64 %102
  %104 = load i32, ptr %103, align 4
  %105 = add i32 %100, %104
  store i32 %105, ptr %13, align 4
  %106 = load ptr, ptr %8, align 8
  %107 = load i32, ptr %9, align 4
  %108 = add i32 %107, 2
  %109 = sext i32 %108 to i64
  %110 = getelementptr inbounds ptr, ptr %106, i64 %109
  %111 = load ptr, ptr %110, align 8
  %112 = load i32, ptr %10, align 4
  %113 = sext i32 %112 to i64
  %114 = getelementptr inbounds i8, ptr %111, i64 %113
  %115 = load i8, ptr %114, align 1
  %116 = zext i8 %115 to i32
  %117 = icmp eq i32 %116, 255
  %118 = zext i1 %117 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 %118, i32 12, i32 11) #5
  br i1 %117, label %119, label %129

119:                                              ; preds = %93
  %120 = load ptr, ptr %8, align 8
  %121 = load i32, ptr %9, align 4
  %122 = add i32 %121, 2
  %123 = sext i32 %122 to i64
  %124 = getelementptr inbounds ptr, ptr %120, i64 %123
  %125 = load ptr, ptr %124, align 8
  %126 = load i32, ptr %10, align 4
  %127 = sext i32 %126 to i64
  %128 = getelementptr inbounds i8, ptr %125, i64 %127
  store i8 0, ptr %128, align 1
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 12) #5
  br label %129

129:                                              ; preds = %119, %93
  %130 = load i32, ptr %12, align 4
  %131 = icmp sge i32 %130, 0
  store i1 false, ptr %.reg2mem, align 1
  %132 = zext i1 %131 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 %132, i32 16, i32 13) #5
  br i1 %131, label %133, label %146

133:                                              ; preds = %129
  %134 = load i32, ptr %12, align 4
  %135 = load i32, ptr %5, align 4
  %136 = icmp slt i32 %134, %135
  store i1 false, ptr %.reg2mem, align 1
  %137 = zext i1 %136 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 %137, i32 16, i32 14) #5
  br i1 %136, label %138, label %146

138:                                              ; preds = %133
  %139 = load i32, ptr %13, align 4
  %140 = icmp sge i32 %139, 0
  store i1 false, ptr %.reg2mem, align 1
  %141 = zext i1 %140 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 %141, i32 16, i32 15) #5
  br i1 %140, label %142, label %146

142:                                              ; preds = %138
  %143 = load i32, ptr %13, align 4
  %144 = load i32, ptr %6, align 4
  %145 = icmp slt i32 %143, %144
  store i1 %145, ptr %.reg2mem, align 1
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 16) #5
  br label %146

146:                                              ; preds = %142, %138, %133, %129
  %.reload = load i1, ptr %.reg2mem, align 1
  %147 = zext i1 %.reload to i32
  %148 = load ptr, ptr %8, align 8
  %149 = load i32, ptr %9, align 4
  %150 = add i32 %149, 2
  %151 = sext i32 %150 to i64
  %152 = getelementptr inbounds ptr, ptr %148, i64 %151
  %153 = load ptr, ptr %152, align 8
  %154 = load i32, ptr %10, align 4
  %155 = sext i32 %154 to i64
  %156 = getelementptr inbounds i8, ptr %153, i64 %155
  %157 = load i8, ptr %156, align 1
  %158 = zext i8 %157 to i32
  %159 = add i32 %158, %147
  %160 = trunc i32 %159 to i8
  store i8 %160, ptr %156, align 1
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 17) #5
  br label %161

161:                                              ; preds = %146
  %162 = load i32, ptr %11, align 4
  %163 = add i32 %162, 1
  store i32 %163, ptr %11, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 9) #5
  br label %89

164:                                              ; preds = %89
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 19) #5
  br label %165

165:                                              ; preds = %164
  %166 = load i32, ptr %10, align 4
  %167 = add i32 %166, 1
  store i32 %167, ptr %10, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 7) #5
  br label %83

168:                                              ; preds = %83
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 21) #5
  br label %169

169:                                              ; preds = %168
  %170 = load i32, ptr %9, align 4
  %171 = add i32 %170, 1
  store i32 %171, ptr %9, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_init_board, i32 5) #5
  br label %77

172:                                              ; preds = %77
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
  %17 = add i32 %16, 1
  %18 = load i32, ptr %8, align 4
  %19 = mul i32 2, %18
  %20 = add i32 1, %19
  %21 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %17, i32 noundef %20)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 1) #5
  br label %22

22:                                               ; preds = %142, %5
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
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 2) #5
  br label %31

31:                                               ; preds = %56, %22
  %32 = load i32, ptr %11, align 4
  %33 = icmp slt i32 %32, 8
  %34 = zext i1 %33 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 %34, i32 5, i32 3) #5
  br i1 %33, label %35, label %59

35:                                               ; preds = %31
  %36 = load ptr, ptr %10, align 8
  %37 = load i32, ptr %9, align 4
  %38 = load i32, ptr %11, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds [8 x i32], ptr @dy, i64 0, i64 %39
  %41 = load i32, ptr %40, align 4
  %42 = add i32 %37, %41
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds ptr, ptr %36, i64 %43
  %45 = load ptr, ptr %44, align 8
  %46 = load i32, ptr %8, align 4
  %47 = load i32, ptr %11, align 4
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds [8 x i32], ptr @dx, i64 0, i64 %48
  %50 = load i32, ptr %49, align 4
  %51 = add i32 %46, %50
  %52 = sext i32 %51 to i64
  %53 = getelementptr inbounds i8, ptr %45, i64 %52
  %54 = load i8, ptr %53, align 1
  %55 = add i8 %54, -1
  store i8 %55, ptr %53, align 1
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 4) #5
  br label %56

56:                                               ; preds = %35
  %57 = load i32, ptr %11, align 4
  %58 = add i32 %57, 1
  store i32 %58, ptr %11, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 2) #5
  br label %31

59:                                               ; preds = %31
  store i32 255, ptr %14, align 4
  store i32 0, ptr %11, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 6) #5
  br label %60

60:                                               ; preds = %112, %59
  %61 = load i32, ptr %11, align 4
  %62 = icmp slt i32 %61, 8
  %63 = zext i1 %62 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 %63, i32 11, i32 7) #5
  br i1 %62, label %64, label %115

64:                                               ; preds = %60
  %65 = load ptr, ptr %10, align 8
  %66 = load i32, ptr %9, align 4
  %67 = load i32, ptr %11, align 4
  %68 = sext i32 %67 to i64
  %69 = getelementptr inbounds [8 x i32], ptr @dy, i64 0, i64 %68
  %70 = load i32, ptr %69, align 4
  %71 = add i32 %66, %70
  %72 = sext i32 %71 to i64
  %73 = getelementptr inbounds ptr, ptr %65, i64 %72
  %74 = load ptr, ptr %73, align 8
  %75 = load i32, ptr %8, align 4
  %76 = load i32, ptr %11, align 4
  %77 = sext i32 %76 to i64
  %78 = getelementptr inbounds [8 x i32], ptr @dx, i64 0, i64 %77
  %79 = load i32, ptr %78, align 4
  %80 = add i32 %75, %79
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds i8, ptr %74, i64 %81
  %83 = load i8, ptr %82, align 1
  %84 = zext i8 %83 to i32
  %85 = load i32, ptr %14, align 4
  %86 = icmp slt i32 %84, %85
  %87 = zext i1 %86 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 %87, i32 9, i32 8) #5
  br i1 %86, label %88, label %111

88:                                               ; preds = %64
  %89 = load i32, ptr %8, align 4
  %90 = load i32, ptr %11, align 4
  %91 = sext i32 %90 to i64
  %92 = getelementptr inbounds [8 x i32], ptr @dx, i64 0, i64 %91
  %93 = load i32, ptr %92, align 4
  %94 = add i32 %89, %93
  store i32 %94, ptr %12, align 4
  %95 = load i32, ptr %9, align 4
  %96 = load i32, ptr %11, align 4
  %97 = sext i32 %96 to i64
  %98 = getelementptr inbounds [8 x i32], ptr @dy, i64 0, i64 %97
  %99 = load i32, ptr %98, align 4
  %100 = add i32 %95, %99
  store i32 %100, ptr %13, align 4
  %101 = load ptr, ptr %10, align 8
  %102 = load i32, ptr %13, align 4
  %103 = sext i32 %102 to i64
  %104 = getelementptr inbounds ptr, ptr %101, i64 %103
  %105 = load ptr, ptr %104, align 8
  %106 = load i32, ptr %12, align 4
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds i8, ptr %105, i64 %107
  %109 = load i8, ptr %108, align 1
  %110 = zext i8 %109 to i32
  store i32 %110, ptr %14, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 9) #5
  br label %111

111:                                              ; preds = %88, %64
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 10) #5
  br label %112

112:                                              ; preds = %111
  %113 = load i32, ptr %11, align 4
  %114 = add i32 %113, 1
  store i32 %114, ptr %11, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 6) #5
  br label %60

115:                                              ; preds = %60
  %116 = load i32, ptr %14, align 4
  %117 = icmp sgt i32 %116, 7
  %118 = zext i1 %117 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 %118, i32 13, i32 12) #5
  br i1 %117, label %119, label %130

119:                                              ; preds = %115
  %120 = load i32, ptr %7, align 4
  %121 = add i32 %120, 2
  %122 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %121)
  %123 = load i32, ptr %15, align 4
  %124 = load i32, ptr %6, align 4
  %125 = load i32, ptr %7, align 4
  %126 = mul i32 %124, %125
  %127 = sub i32 %126, 1
  %128 = icmp eq i32 %123, %127
  %129 = zext i1 %128 to i32
  ret i32 %129

130:                                              ; preds = %115
  %131 = load i32, ptr %15, align 4
  %132 = add i32 %131, 1
  store i32 %132, ptr %15, align 4
  %133 = icmp ne i32 %131, 0
  %134 = zext i1 %133 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 %134, i32 15, i32 14) #5
  br i1 %133, label %135, label %142

135:                                              ; preds = %130
  %136 = load i32, ptr %9, align 4
  %137 = add i32 %136, 1
  %138 = load i32, ptr %8, align 4
  %139 = mul i32 2, %138
  %140 = add i32 1, %139
  %141 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef %137, i32 noundef %140)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 15) #5
  br label %142

142:                                              ; preds = %135, %130
  %143 = load i32, ptr %12, align 4
  store i32 %143, ptr %8, align 4
  %144 = load i32, ptr %13, align 4
  store i32 %144, ptr %9, align 4
  %145 = load i32, ptr %9, align 4
  %146 = add i32 %145, 1
  %147 = load i32, ptr %8, align 4
  %148 = mul i32 2, %147
  %149 = add i32 1, %148
  %150 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %146, i32 noundef %149)
  %151 = load ptr, ptr @__stdoutp, align 8
  %152 = call i32 @fflush(ptr noundef %151)
  %153 = call i32 @"\01_usleep"(i32 noundef 120000)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_walk_board, i32 1) #5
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
  %11 = add i32 %10, 4
  %12 = load i32, ptr %5, align 4
  %13 = add i32 %12, 4
  %14 = mul i32 %11, %13
  %15 = sext i32 %14 to i64
  %16 = load i32, ptr %5, align 4
  %17 = add i32 %16, 4
  %18 = sext i32 %17 to i64
  %19 = mul i64 8, %18
  %20 = add i64 %15, %19
  %21 = call ptr @malloc(i64 noundef %20) #6
  store ptr %21, ptr %8, align 8
  %22 = load i32, ptr %5, align 4
  %23 = add i32 %22, 4
  %24 = sext i32 %23 to i64
  %25 = mul i64 %24, 8
  %26 = call ptr @malloc(i64 noundef %25) #6
  store ptr %26, ptr %9, align 8
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_solve, i32 1) #5
  br label %27

27:                                               ; preds = %59, %2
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
  %40 = zext i1 %39 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_solve, i32 %40, i32 3, i32 2) #5
  br i1 %39, label %41, label %43

41:                                               ; preds = %27
  %42 = call i32 (ptr, ...) @printf(ptr noundef @.str.4)
  store i32 1, ptr %3, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_solve, i32 8) #5
  br label %62

43:                                               ; preds = %27
  %44 = load i32, ptr %6, align 4
  %45 = add i32 %44, 1
  store i32 %45, ptr %6, align 4
  %46 = load i32, ptr %4, align 4
  %47 = icmp sge i32 %45, %46
  %48 = zext i1 %47 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_solve, i32 %48, i32 5, i32 4) #5
  br i1 %47, label %49, label %52

49:                                               ; preds = %43
  store i32 0, ptr %6, align 4
  %50 = load i32, ptr %7, align 4
  %51 = add i32 %50, 1
  store i32 %51, ptr %7, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_solve, i32 5) #5
  br label %52

52:                                               ; preds = %49, %43
  %53 = load i32, ptr %7, align 4
  %54 = load i32, ptr %5, align 4
  %55 = icmp sge i32 %53, %54
  %56 = zext i1 %55 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_solve, i32 %56, i32 7, i32 6) #5
  br i1 %55, label %57, label %59

57:                                               ; preds = %52
  %58 = call i32 (ptr, ...) @printf(ptr noundef @.str.5)
  store i32 0, ptr %3, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_solve, i32 8) #5
  br label %62

59:                                               ; preds = %52
  %60 = call i32 (ptr, ...) @printf(ptr noundef @.str.6)
  %61 = call i32 @getchar()
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_solve, i32 1) #5
  br label %27

62:                                               ; preds = %57, %41
  %63 = load i32, ptr %3, align 4
  ret i32 %63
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
  %10 = zext i1 %9 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %10, i32 1, i32 2) #5
  br i1 %9, label %18, label %11

11:                                               ; preds = %2
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds ptr, ptr %12, i64 1
  %14 = load ptr, ptr %13, align 8
  %15 = call i32 @atoi(ptr noundef %14)
  store i32 %15, ptr %6, align 4
  %16 = icmp sle i32 %15, 0
  %17 = zext i1 %16 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %17, i32 3, i32 2) #5
  br i1 %16, label %18, label %19

18:                                               ; preds = %11, %2
  store i32 8, ptr %6, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #5
  br label %19

19:                                               ; preds = %18, %11
  %20 = load i32, ptr %4, align 4
  %21 = icmp slt i32 %20, 3
  %22 = zext i1 %21 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %22, i32 4, i32 5) #5
  br i1 %21, label %30, label %23

23:                                               ; preds = %19
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds ptr, ptr %24, i64 2
  %26 = load ptr, ptr %25, align 8
  %27 = call i32 @atoi(ptr noundef %26)
  store i32 %27, ptr %7, align 4
  %28 = icmp sle i32 %27, 0
  %29 = zext i1 %28 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %29, i32 6, i32 5) #5
  br i1 %28, label %30, label %32

30:                                               ; preds = %23, %19
  %31 = load i32, ptr %6, align 4
  store i32 %31, ptr %7, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 6) #5
  br label %32

32:                                               ; preds = %30, %23
  %33 = load i32, ptr %6, align 4
  %34 = load i32, ptr %7, align 4
  %35 = call i32 @solve(i32 noundef %33, i32 noundef %34)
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
