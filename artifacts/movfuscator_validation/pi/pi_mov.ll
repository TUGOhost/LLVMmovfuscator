; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/pi/pi.ll'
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
@arm_lite_block_table_main = private global [12 x ptr] [ptr @main, ptr blockaddress(@main, %2), ptr blockaddress(@main, %8), ptr blockaddress(@main, %16), ptr blockaddress(@main, %17), ptr blockaddress(@main, %22), ptr blockaddress(@main, %24), ptr blockaddress(@main, %54), ptr blockaddress(@main, %55), ptr blockaddress(@main, %59), ptr blockaddress(@main, %60), ptr blockaddress(@main, %78)]

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 1) #2
  br label %2

2:                                                ; preds = %8, %0
  %3 = load i32, ptr @b, align 4
  %4 = load i32, ptr @c, align 4
  %5 = sub i32 %3, %4
  %6 = icmp ne i32 %5, 0
  %7 = zext i1 %6 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %7, i32 3, i32 2) #2
  br i1 %6, label %8, label %16

8:                                                ; preds = %2
  %9 = load i32, ptr @a, align 4
  %10 = sdiv i32 %9, 5
  %11 = select i1 false, i32 0, i32 %10
  %12 = load i32, ptr @b, align 4
  %13 = add i32 %12, 1
  store i32 %13, ptr @b, align 4
  %14 = sext i32 %12 to i64
  %15 = getelementptr inbounds [8401 x i32], ptr @f, i64 0, i64 %14
  store i32 %11, ptr %15, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 1) #2
  br label %2

16:                                               ; preds = %2
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 4) #2
  br label %17

17:                                               ; preds = %60, %16
  store i32 0, ptr @d, align 4
  %18 = load i32, ptr @c, align 4
  %19 = mul i32 %18, 2
  store i32 %19, ptr @g, align 4
  %20 = icmp ne i32 %19, 0
  %21 = zext i1 %20 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %21, i32 11, i32 5) #2
  br i1 %20, label %22, label %78

22:                                               ; preds = %17
  %23 = load i32, ptr @c, align 4
  store i32 %23, ptr @b, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 6) #2
  br label %24

24:                                               ; preds = %55, %22
  %25 = load i32, ptr @b, align 4
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds [8401 x i32], ptr @f, i64 0, i64 %26
  %28 = load i32, ptr %27, align 4
  %29 = load i32, ptr @a, align 4
  %30 = mul i32 %28, %29
  %31 = load i32, ptr @d, align 4
  %32 = add i32 %31, %30
  store i32 %32, ptr @d, align 4
  %33 = load i32, ptr @d, align 4
  %34 = load i32, ptr @g, align 4
  %35 = add i32 %34, -1
  store i32 %35, ptr @g, align 4
  %36 = icmp eq i32 %35, 0
  %37 = select i1 %36, i32 1, i32 %35
  %38 = srem i32 %33, %37
  %39 = select i1 %36, i32 0, i32 %38
  %40 = load i32, ptr @b, align 4
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds [8401 x i32], ptr @f, i64 0, i64 %41
  store i32 %39, ptr %42, align 4
  %43 = load i32, ptr @g, align 4
  %44 = add i32 %43, -1
  store i32 %44, ptr @g, align 4
  %45 = load i32, ptr @d, align 4
  %46 = icmp eq i32 %43, 0
  %47 = select i1 %46, i32 1, i32 %43
  %48 = sdiv i32 %45, %47
  %49 = select i1 %46, i32 0, i32 %48
  store i32 %49, ptr @d, align 4
  %50 = load i32, ptr @b, align 4
  %51 = add i32 %50, -1
  store i32 %51, ptr @b, align 4
  %52 = icmp ne i32 %51, 0
  %53 = zext i1 %52 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %53, i32 9, i32 7) #2
  br i1 %52, label %54, label %59

54:                                               ; preds = %24
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 8) #2
  br label %55

55:                                               ; preds = %54
  %56 = load i32, ptr @b, align 4
  %57 = load i32, ptr @d, align 4
  %58 = mul i32 %57, %56
  store i32 %58, ptr @d, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 6) #2
  br label %24

59:                                               ; preds = %24
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 10) #2
  br label %60

60:                                               ; preds = %59
  %61 = load i32, ptr @c, align 4
  %62 = sub i32 %61, 14
  store i32 %62, ptr @c, align 4
  %63 = load i32, ptr @e, align 4
  %64 = load i32, ptr @d, align 4
  %65 = load i32, ptr @a, align 4
  %66 = icmp eq i32 %65, 0
  %67 = select i1 %66, i32 1, i32 %65
  %68 = sdiv i32 %64, %67
  %69 = select i1 %66, i32 0, i32 %68
  %70 = add i32 %63, %69
  %71 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %70)
  %72 = load i32, ptr @d, align 4
  %73 = load i32, ptr @a, align 4
  %74 = icmp eq i32 %73, 0
  %75 = select i1 %74, i32 1, i32 %73
  %76 = srem i32 %72, %75
  %77 = select i1 %74, i32 0, i32 %76
  store i32 %77, ptr @e, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 4) #2
  br label %17

78:                                               ; preds = %17
  %79 = load i32, ptr %1, align 4
  ret i32 %79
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
