; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/timesoftfloat.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/timesoftfloat.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

%struct.anon.0 = type { i32, i32 }
%struct.anon.1 = type { i32, i32 }
%struct.anon = type { ptr, i32, i32, i32 }
%struct.float64 = type { i32, i32 }

@.str = private unnamed_addr constant [16 x i8] c"timesoftfloat: \00", align 1
@__stderrp = external global ptr, align 8
@.str.1 = private unnamed_addr constant [3 x i8] c".\0A\00", align 1
@.str.2 = private unnamed_addr constant [5 x i8] c"help\00", align 1
@.str.3 = private unnamed_addr constant [1110 x i8] c"timesoftfloat [<option>...] <function>\0A  <option>:  (* is default)\0A    -help            --Write this message and exit.\0A    -nearesteven     --Only time rounding to nearest/even.\0A    -tozero          --Only time rounding to zero.\0A    -down            --Only time rounding down.\0A    -up              --Only time rounding up.\0A    -tininessbefore  --Only time underflow tininess before rounding.\0A    -tininessafter   --Only time underflow tininess after rounding.\0A  <function>:\0A    int32_to_<float>                 <float>_add   <float>_eq\0A    <float>_to_int32                 <float>_sub   <float>_le\0A    <float>_to_int32_round_to_zero   <float>_mul   <float>_lt\0A    <float>_to_<float>               <float>_div   <float>_eq_signaling\0A    <float>_round_to_int             <float>_rem   <float>_le_quiet\0A    <float>_sqrt                                   <float>_lt_quiet\0A    -all1            --All 1-operand functions.\0A    -all2            --All 2-operand functions.\0A    -all             --All functions.\0A  <float>:\0A    float32          --32-bit single-precision.\0A    float64          --64-bit double-precision.\0A\00", align 1
@__stdoutp = external global ptr, align 8
@.str.4 = private unnamed_addr constant [12 x i8] c"nearesteven\00", align 1
@.str.5 = private unnamed_addr constant [13 x i8] c"nearest_even\00", align 1
@.str.6 = private unnamed_addr constant [7 x i8] c"tozero\00", align 1
@.str.7 = private unnamed_addr constant [8 x i8] c"to_zero\00", align 1
@.str.8 = private unnamed_addr constant [5 x i8] c"down\00", align 1
@.str.9 = private unnamed_addr constant [3 x i8] c"up\00", align 1
@.str.10 = private unnamed_addr constant [15 x i8] c"tininessbefore\00", align 1
@.str.11 = private unnamed_addr constant [14 x i8] c"tininessafter\00", align 1
@.str.12 = private unnamed_addr constant [5 x i8] c"all1\00", align 1
@.str.13 = private unnamed_addr constant [5 x i8] c"all2\00", align 1
@.str.14 = private unnamed_addr constant [4 x i8] c"all\00", align 1
@.str.15 = private unnamed_addr constant [32 x i8] c"Invalid option or function `%s'\00", align 1
@.str.16 = private unnamed_addr constant [27 x i8] c"Function argument required\00", align 1
@.str.17 = private unnamed_addr constant [17 x i8] c"int32_to_float32\00", align 1
@.str.18 = private unnamed_addr constant [17 x i8] c"int32_to_float64\00", align 1
@.str.19 = private unnamed_addr constant [17 x i8] c"float32_to_int32\00", align 1
@.str.20 = private unnamed_addr constant [31 x i8] c"float32_to_int32_round_to_zero\00", align 1
@.str.21 = private unnamed_addr constant [19 x i8] c"float32_to_float64\00", align 1
@.str.22 = private unnamed_addr constant [21 x i8] c"float32_round_to_int\00", align 1
@.str.23 = private unnamed_addr constant [12 x i8] c"float32_add\00", align 1
@.str.24 = private unnamed_addr constant [12 x i8] c"float32_sub\00", align 1
@.str.25 = private unnamed_addr constant [12 x i8] c"float32_mul\00", align 1
@.str.26 = private unnamed_addr constant [12 x i8] c"float32_div\00", align 1
@.str.27 = private unnamed_addr constant [12 x i8] c"float32_rem\00", align 1
@.str.28 = private unnamed_addr constant [13 x i8] c"float32_sqrt\00", align 1
@.str.29 = private unnamed_addr constant [11 x i8] c"float32_eq\00", align 1
@.str.30 = private unnamed_addr constant [11 x i8] c"float32_le\00", align 1
@.str.31 = private unnamed_addr constant [11 x i8] c"float32_lt\00", align 1
@.str.32 = private unnamed_addr constant [21 x i8] c"float32_eq_signaling\00", align 1
@.str.33 = private unnamed_addr constant [17 x i8] c"float32_le_quiet\00", align 1
@.str.34 = private unnamed_addr constant [17 x i8] c"float32_lt_quiet\00", align 1
@.str.35 = private unnamed_addr constant [17 x i8] c"float64_to_int32\00", align 1
@.str.36 = private unnamed_addr constant [31 x i8] c"float64_to_int32_round_to_zero\00", align 1
@.str.37 = private unnamed_addr constant [19 x i8] c"float64_to_float32\00", align 1
@.str.38 = private unnamed_addr constant [21 x i8] c"float64_round_to_int\00", align 1
@.str.39 = private unnamed_addr constant [12 x i8] c"float64_add\00", align 1
@.str.40 = private unnamed_addr constant [12 x i8] c"float64_sub\00", align 1
@.str.41 = private unnamed_addr constant [12 x i8] c"float64_mul\00", align 1
@.str.42 = private unnamed_addr constant [12 x i8] c"float64_div\00", align 1
@.str.43 = private unnamed_addr constant [12 x i8] c"float64_rem\00", align 1
@.str.44 = private unnamed_addr constant [13 x i8] c"float64_sqrt\00", align 1
@.str.45 = private unnamed_addr constant [11 x i8] c"float64_eq\00", align 1
@.str.46 = private unnamed_addr constant [11 x i8] c"float64_le\00", align 1
@.str.47 = private unnamed_addr constant [11 x i8] c"float64_lt\00", align 1
@.str.48 = private unnamed_addr constant [21 x i8] c"float64_eq_signaling\00", align 1
@.str.49 = private unnamed_addr constant [17 x i8] c"float64_le_quiet\00", align 1
@.str.50 = private unnamed_addr constant [17 x i8] c"float64_lt_quiet\00", align 1
@functions = internal global [35 x { ptr, i32, i32, i32, [4 x i8] }] [{ ptr, i32, i32, i32, [4 x i8] } zeroinitializer, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.17, i32 1, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.18, i32 1, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.19, i32 1, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.20, i32 1, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.21, i32 1, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.22, i32 1, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.23, i32 2, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.24, i32 2, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.25, i32 2, i32 1, i32 1, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.26, i32 2, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.27, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.28, i32 1, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.29, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.30, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.31, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.32, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.33, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.34, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.35, i32 1, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.36, i32 1, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.37, i32 1, i32 1, i32 1, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.38, i32 1, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.39, i32 2, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.40, i32 2, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.41, i32 2, i32 1, i32 1, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.42, i32 2, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.43, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.44, i32 1, i32 1, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.45, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.46, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.47, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.48, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.49, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }, { ptr, i32, i32, i32, [4 x i8] } { ptr @.str.50, i32 2, i32 0, i32 0, [4 x i8] zeroinitializer }], align 8
@functionName = internal global ptr null, align 8
@roundingModeName = internal global ptr null, align 8
@float_rounding_mode = external global i32, align 4
@tininessModeName = internal global ptr null, align 8
@.str.52 = private unnamed_addr constant [7 x i8] c"before\00", align 1
@.str.53 = private unnamed_addr constant [6 x i8] c"after\00", align 1
@float_detect_tininess = external global i32, align 4
@inputs_int32 = internal constant [32 x i32] [i32 -17543, i32 1079834639, i32 0, i32 -764, i32 -917502, i32 210696085, i32 -268430849, i32 1738, i32 39934, i32 -12033309, i32 -1610616834, i32 -73, i32 201293823, i32 62330, i32 1171454, i32 6, i32 -1040378, i32 -2095, i32 270532611, i32 -561121435, i32 15874, i32 6632, i32 589822, i32 -1188, i32 -2129922, i32 130297791, i32 268428287, i32 67870483, i32 -1073741832, i32 114518, i32 6134, i32 692362], align 4
@.str.54 = private unnamed_addr constant [13 x i8] c"%d ops/s: %s\00", align 1
@.str.55 = private unnamed_addr constant [12 x i8] c", rounding \00", align 1
@.str.56 = private unnamed_addr constant [12 x i8] c", tininess \00", align 1
@.str.57 = private unnamed_addr constant [10 x i8] c" rounding\00", align 1
@inputs_float32 = internal constant [32 x i32] [i32 1325006848, i32 -1043287256, i32 -2147483648, i32 1047110430, i32 -1350549761, i32 1065353216, i32 398426112, i32 -414568422, i32 1308688387, i32 2128856925, i32 -1115668512, i32 -1073807616, i32 2038560768, i32 1126170620, i32 -1056915456, i32 1032318975, i32 1090780926, i32 -1140850681, i32 -1090390017, i32 1315728220, i32 -1048051714, i32 -980705517, i32 1334313087, i32 -553631737, i32 -1207969794, i32 2122318331, i32 1190132735, i32 834732032, i32 -616397215, i32 871930655, i32 -1547702273, i32 1400635326], align 4
@inputs_float32_pos = internal constant [32 x i32] [i32 1325006848, i32 1104196392, i32 0, i32 1047110430, i32 796933887, i32 1065353216, i32 398426112, i32 1732915226, i32 1308688387, i32 2128856925, i32 1031815136, i32 1073676032, i32 2038560768, i32 1126170620, i32 1090568192, i32 1032318975, i32 1090780926, i32 1006632967, i32 1057093631, i32 1315728220, i32 1099431934, i32 1166778131, i32 1334313087, i32 1593851911, i32 939513854, i32 2122318331, i32 1190132735, i32 834732032, i32 1531086433, i32 871930655, i32 599781375, i32 1400635326], align 4
@inputs_float64 = internal constant [32 x %struct.anon.0] [%struct.anon.0 { i32 1110441920, i32 134217728 }, %struct.anon.0 { i32 -1210056700, i32 -2147483648 }, %struct.anon.0 { i32 -201513658, i32 302741813 }, %struct.anon.0 { i32 1072693248, i32 0 }, %struct.anon.0 { i32 -838338714, i32 -258635562 }, %struct.anon.0 { i32 -2147483648, i32 0 }, %struct.anon.0 { i32 1070465028, i32 0 }, %struct.anon.0 { i32 -2095860209, i32 3325656 }, %struct.anon.0 { i32 -1041235969, i32 -1073733632 }, %struct.anon.0 { i32 1068746589, i32 575613711 }, %struct.anon.0 { i32 2144337920, i32 4194559 }, %struct.anon.0 { i32 -1590689920, i32 8191 }, %struct.anon.0 { i32 1054867456, i32 16646144 }, %struct.anon.0 { i32 1048576, i32 -2147483644 }, %struct.anon.0 { i32 1104150526, i32 32 }, %struct.anon.0 { i32 1076903935, i32 -3 }, %struct.anon.0 { i32 1070596096, i32 1072693247 }, %struct.anon.0 { i32 -1076887552, i32 268435456 }, %struct.anon.0 { i32 -1208194212, i32 382358991 }, %struct.anon.0 { i32 1094642580, i32 194843393 }, %struct.anon.0 { i32 -941620736, i32 2097151 }, %struct.anon.0 { i32 1206911009, i32 -2 }, %struct.anon.0 { i32 -1073741825, i32 -134217473 }, %struct.anon.0 { i32 -1065353217, i32 -535822337 }, %struct.anon.0 { i32 1349542, i32 926991848 }, %struct.anon.0 { i32 -994050080, i32 2097151 }, %struct.anon.0 { i32 -1761615874, i32 -1 }, %struct.anon.0 { i32 1077919744, i32 510 }, %struct.anon.0 { i32 -3145728, i32 502 }, %struct.anon.0 { i32 104873984, i32 33554432 }, %struct.anon.0 { i32 1201466910, i32 1333305312 }, %struct.anon.0 { i32 -1036517377, i32 -514 }], align 4
@inputs_float64_pos = internal constant [32 x %struct.anon.1] [%struct.anon.1 { i32 1110441920, i32 134217728 }, %struct.anon.1 { i32 937426948, i32 -2147483648 }, %struct.anon.1 { i32 1945969990, i32 302741813 }, %struct.anon.1 { i32 1072693248, i32 0 }, %struct.anon.1 { i32 1309144934, i32 -258635562 }, %struct.anon.1 zeroinitializer, %struct.anon.1 { i32 1070465028, i32 0 }, %struct.anon.1 { i32 51623439, i32 3325656 }, %struct.anon.1 { i32 1106247679, i32 -1073733632 }, %struct.anon.1 { i32 1068746589, i32 575613711 }, %struct.anon.1 { i32 2144337920, i32 4194559 }, %struct.anon.1 { i32 556793728, i32 8191 }, %struct.anon.1 { i32 1054867456, i32 16646144 }, %struct.anon.1 { i32 1048576, i32 -2147483644 }, %struct.anon.1 { i32 1104150526, i32 32 }, %struct.anon.1 { i32 1076903935, i32 -3 }, %struct.anon.1 { i32 1070596096, i32 1072693247 }, %struct.anon.1 { i32 1070596096, i32 268435456 }, %struct.anon.1 { i32 939289436, i32 382358991 }, %struct.anon.1 { i32 1094642580, i32 194843393 }, %struct.anon.1 { i32 1205862912, i32 2097151 }, %struct.anon.1 { i32 1206911009, i32 -2 }, %struct.anon.1 { i32 1073741823, i32 -134217473 }, %struct.anon.1 { i32 1082130431, i32 -535822337 }, %struct.anon.1 { i32 1349542, i32 926991848 }, %struct.anon.1 { i32 1153433568, i32 2097151 }, %struct.anon.1 { i32 385867774, i32 -1 }, %struct.anon.1 { i32 1077919744, i32 510 }, %struct.anon.1 { i32 2144337920, i32 502 }, %struct.anon.1 { i32 104873984, i32 33554432 }, %struct.anon.1 { i32 1201466910, i32 1333305312 }, %struct.anon.1 { i32 1110966271, i32 -514 }], align 4

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @fail(ptr noundef %0, ...) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr @__stderrp, align 8
  %5 = call i32 @"\01_fputs"(ptr noundef @.str, ptr noundef %4)
  call void @llvm.va_start.p0(ptr %3)
  %6 = load ptr, ptr @__stderrp, align 8
  %7 = load ptr, ptr %2, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = call i32 @vfprintf(ptr noundef %6, ptr noundef %7, ptr noundef %8) #5
  call void @llvm.va_end.p0(ptr %3)
  %10 = load ptr, ptr @__stderrp, align 8
  %11 = call i32 @"\01_fputs"(ptr noundef @.str.1, ptr noundef %10)
  call void @exit(i32 noundef 1) #6
  unreachable
}

declare i32 @"\01_fputs"(ptr noundef, ptr noundef) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #2

; Function Attrs: nounwind
declare i32 @vfprintf(ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #2

; Function Attrs: noreturn
declare void @exit(i32 noundef) #4

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store i32 0, ptr %3, align 4
  store i32 %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  %12 = load i32, ptr %4, align 4
  %13 = icmp sle i32 %12, 1
  br i1 %13, label %14, label %15

14:                                               ; preds = %2
  br label %44

15:                                               ; preds = %2
  store i32 0, ptr %7, align 4
  store i32 0, ptr %8, align 4
  store i32 0, ptr %9, align 4
  store i32 0, ptr %10, align 4
  store i32 0, ptr %11, align 4
  %16 = load i32, ptr %4, align 4
  %17 = add nsw i32 %16, -1
  store i32 %17, ptr %4, align 4
  %18 = load ptr, ptr %5, align 8
  %19 = getelementptr inbounds nuw ptr, ptr %18, i32 1
  store ptr %19, ptr %5, align 8
  br label %20

20:                                               ; preds = %135, %15
  %21 = load i32, ptr %4, align 4
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %23, label %28

23:                                               ; preds = %20
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds ptr, ptr %24, i64 0
  %26 = load ptr, ptr %25, align 8
  store ptr %26, ptr %6, align 8
  %27 = icmp ne ptr %26, null
  br label %28

28:                                               ; preds = %23, %20
  %29 = phi i1 [ false, %20 ], [ %27, %23 ]
  br i1 %29, label %30, label %140

30:                                               ; preds = %28
  %31 = load ptr, ptr %6, align 8
  %32 = getelementptr inbounds i8, ptr %31, i64 0
  %33 = load i8, ptr %32, align 1
  %34 = sext i8 %33 to i32
  %35 = icmp eq i32 %34, 45
  br i1 %35, label %36, label %39

36:                                               ; preds = %30
  %37 = load ptr, ptr %6, align 8
  %38 = getelementptr inbounds nuw i8, ptr %37, i32 1
  store ptr %38, ptr %6, align 8
  br label %39

39:                                               ; preds = %36, %30
  %40 = load ptr, ptr %6, align 8
  %41 = call i32 @strcmp(ptr noundef %40, ptr noundef @.str.2) #5
  %42 = icmp eq i32 %41, 0
  br i1 %42, label %43, label %47

43:                                               ; preds = %39
  br label %44

44:                                               ; preds = %43, %14
  %45 = load ptr, ptr @__stdoutp, align 8
  %46 = call i32 @"\01_fputs"(ptr noundef @.str.3, ptr noundef %45)
  store i32 0, ptr %3, align 4
  br label %212

47:                                               ; preds = %39
  %48 = load ptr, ptr %6, align 8
  %49 = call i32 @strcmp(ptr noundef %48, ptr noundef @.str.4) #5
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %55, label %51

51:                                               ; preds = %47
  %52 = load ptr, ptr %6, align 8
  %53 = call i32 @strcmp(ptr noundef %52, ptr noundef @.str.5) #5
  %54 = icmp eq i32 %53, 0
  br i1 %54, label %55, label %56

55:                                               ; preds = %51, %47
  store i32 1, ptr %10, align 4
  br label %134

56:                                               ; preds = %51
  %57 = load ptr, ptr %6, align 8
  %58 = call i32 @strcmp(ptr noundef %57, ptr noundef @.str.6) #5
  %59 = icmp eq i32 %58, 0
  br i1 %59, label %64, label %60

60:                                               ; preds = %56
  %61 = load ptr, ptr %6, align 8
  %62 = call i32 @strcmp(ptr noundef %61, ptr noundef @.str.7) #5
  %63 = icmp eq i32 %62, 0
  br i1 %63, label %64, label %65

64:                                               ; preds = %60, %56
  store i32 2, ptr %10, align 4
  br label %133

65:                                               ; preds = %60
  %66 = load ptr, ptr %6, align 8
  %67 = call i32 @strcmp(ptr noundef %66, ptr noundef @.str.8) #5
  %68 = icmp eq i32 %67, 0
  br i1 %68, label %69, label %70

69:                                               ; preds = %65
  store i32 3, ptr %10, align 4
  br label %132

70:                                               ; preds = %65
  %71 = load ptr, ptr %6, align 8
  %72 = call i32 @strcmp(ptr noundef %71, ptr noundef @.str.9) #5
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %75

74:                                               ; preds = %70
  store i32 4, ptr %10, align 4
  br label %131

75:                                               ; preds = %70
  %76 = load ptr, ptr %6, align 8
  %77 = call i32 @strcmp(ptr noundef %76, ptr noundef @.str.10) #5
  %78 = icmp eq i32 %77, 0
  br i1 %78, label %79, label %80

79:                                               ; preds = %75
  store i32 1, ptr %11, align 4
  br label %130

80:                                               ; preds = %75
  %81 = load ptr, ptr %6, align 8
  %82 = call i32 @strcmp(ptr noundef %81, ptr noundef @.str.11) #5
  %83 = icmp eq i32 %82, 0
  br i1 %83, label %84, label %85

84:                                               ; preds = %80
  store i32 2, ptr %11, align 4
  br label %129

85:                                               ; preds = %80
  %86 = load ptr, ptr %6, align 8
  %87 = call i32 @strcmp(ptr noundef %86, ptr noundef @.str.12) #5
  %88 = icmp eq i32 %87, 0
  br i1 %88, label %89, label %90

89:                                               ; preds = %85
  store i32 1, ptr %7, align 4
  store i32 0, ptr %8, align 4
  store i32 1, ptr %9, align 4
  br label %128

90:                                               ; preds = %85
  %91 = load ptr, ptr %6, align 8
  %92 = call i32 @strcmp(ptr noundef %91, ptr noundef @.str.13) #5
  %93 = icmp eq i32 %92, 0
  br i1 %93, label %94, label %95

94:                                               ; preds = %90
  store i32 1, ptr %7, align 4
  store i32 0, ptr %8, align 4
  store i32 2, ptr %9, align 4
  br label %127

95:                                               ; preds = %90
  %96 = load ptr, ptr %6, align 8
  %97 = call i32 @strcmp(ptr noundef %96, ptr noundef @.str.14) #5
  %98 = icmp eq i32 %97, 0
  br i1 %98, label %99, label %100

99:                                               ; preds = %95
  store i32 1, ptr %7, align 4
  store i32 0, ptr %8, align 4
  store i32 0, ptr %9, align 4
  br label %126

100:                                              ; preds = %95
  store i32 1, ptr %8, align 4
  br label %101

101:                                              ; preds = %115, %100
  %102 = load i32, ptr %8, align 4
  %103 = icmp ult i32 %102, 35
  br i1 %103, label %104, label %118

104:                                              ; preds = %101
  %105 = load ptr, ptr %6, align 8
  %106 = load i32, ptr %8, align 4
  %107 = zext i32 %106 to i64
  %108 = getelementptr inbounds nuw [35 x %struct.anon], ptr @functions, i64 0, i64 %107
  %109 = getelementptr inbounds nuw %struct.anon, ptr %108, i32 0, i32 0
  %110 = load ptr, ptr %109, align 8
  %111 = call i32 @strcmp(ptr noundef %105, ptr noundef %110) #5
  %112 = icmp eq i32 %111, 0
  br i1 %112, label %113, label %114

113:                                              ; preds = %104
  br label %118

114:                                              ; preds = %104
  br label %115

115:                                              ; preds = %114
  %116 = load i32, ptr %8, align 4
  %117 = add i32 %116, 1
  store i32 %117, ptr %8, align 4
  br label %101

118:                                              ; preds = %113, %101
  %119 = load i32, ptr %8, align 4
  %120 = icmp eq i32 %119, 35
  br i1 %120, label %121, label %125

121:                                              ; preds = %118
  %122 = load ptr, ptr %5, align 8
  %123 = getelementptr inbounds ptr, ptr %122, i64 0
  %124 = load ptr, ptr %123, align 8
  call void (ptr, ...) @fail(ptr noundef @.str.15, ptr noundef %124)
  br label %125

125:                                              ; preds = %121, %118
  store i32 1, ptr %7, align 4
  br label %126

126:                                              ; preds = %125, %99
  br label %127

127:                                              ; preds = %126, %94
  br label %128

128:                                              ; preds = %127, %89
  br label %129

129:                                              ; preds = %128, %84
  br label %130

130:                                              ; preds = %129, %79
  br label %131

131:                                              ; preds = %130, %74
  br label %132

132:                                              ; preds = %131, %69
  br label %133

133:                                              ; preds = %132, %64
  br label %134

134:                                              ; preds = %133, %55
  br label %135

135:                                              ; preds = %134
  %136 = load i32, ptr %4, align 4
  %137 = add nsw i32 %136, -1
  store i32 %137, ptr %4, align 4
  %138 = load ptr, ptr %5, align 8
  %139 = getelementptr inbounds nuw ptr, ptr %138, i32 1
  store ptr %139, ptr %5, align 8
  br label %20

140:                                              ; preds = %28
  %141 = load i32, ptr %7, align 4
  %142 = icmp ne i32 %141, 0
  br i1 %142, label %144, label %143

143:                                              ; preds = %140
  call void (ptr, ...) @fail(ptr noundef @.str.16)
  br label %144

144:                                              ; preds = %143, %140
  %145 = load i32, ptr %8, align 4
  %146 = icmp ne i32 %145, 0
  br i1 %146, label %147, label %151

147:                                              ; preds = %144
  %148 = load i32, ptr %8, align 4
  %149 = load i32, ptr %10, align 4
  %150 = load i32, ptr %11, align 4
  call void @timeFunction(i32 noundef %148, i32 noundef %149, i32 noundef %150)
  br label %211

151:                                              ; preds = %144
  %152 = load i32, ptr %9, align 4
  %153 = icmp eq i32 %152, 1
  br i1 %153, label %154, label %174

154:                                              ; preds = %151
  store i32 1, ptr %8, align 4
  br label %155

155:                                              ; preds = %170, %154
  %156 = load i32, ptr %8, align 4
  %157 = icmp ult i32 %156, 35
  br i1 %157, label %158, label %173

158:                                              ; preds = %155
  %159 = load i32, ptr %8, align 4
  %160 = zext i32 %159 to i64
  %161 = getelementptr inbounds nuw [35 x %struct.anon], ptr @functions, i64 0, i64 %160
  %162 = getelementptr inbounds nuw %struct.anon, ptr %161, i32 0, i32 1
  %163 = load i32, ptr %162, align 8
  %164 = icmp eq i32 %163, 1
  br i1 %164, label %165, label %169

165:                                              ; preds = %158
  %166 = load i32, ptr %8, align 4
  %167 = load i32, ptr %10, align 4
  %168 = load i32, ptr %11, align 4
  call void @timeFunction(i32 noundef %166, i32 noundef %167, i32 noundef %168)
  br label %169

169:                                              ; preds = %165, %158
  br label %170

170:                                              ; preds = %169
  %171 = load i32, ptr %8, align 4
  %172 = add i32 %171, 1
  store i32 %172, ptr %8, align 4
  br label %155

173:                                              ; preds = %155
  br label %210

174:                                              ; preds = %151
  %175 = load i32, ptr %9, align 4
  %176 = icmp eq i32 %175, 2
  br i1 %176, label %177, label %197

177:                                              ; preds = %174
  store i32 1, ptr %8, align 4
  br label %178

178:                                              ; preds = %193, %177
  %179 = load i32, ptr %8, align 4
  %180 = icmp ult i32 %179, 35
  br i1 %180, label %181, label %196

181:                                              ; preds = %178
  %182 = load i32, ptr %8, align 4
  %183 = zext i32 %182 to i64
  %184 = getelementptr inbounds nuw [35 x %struct.anon], ptr @functions, i64 0, i64 %183
  %185 = getelementptr inbounds nuw %struct.anon, ptr %184, i32 0, i32 1
  %186 = load i32, ptr %185, align 8
  %187 = icmp eq i32 %186, 2
  br i1 %187, label %188, label %192

188:                                              ; preds = %181
  %189 = load i32, ptr %8, align 4
  %190 = load i32, ptr %10, align 4
  %191 = load i32, ptr %11, align 4
  call void @timeFunction(i32 noundef %189, i32 noundef %190, i32 noundef %191)
  br label %192

192:                                              ; preds = %188, %181
  br label %193

193:                                              ; preds = %192
  %194 = load i32, ptr %8, align 4
  %195 = add i32 %194, 1
  store i32 %195, ptr %8, align 4
  br label %178

196:                                              ; preds = %178
  br label %209

197:                                              ; preds = %174
  store i32 1, ptr %8, align 4
  br label %198

198:                                              ; preds = %205, %197
  %199 = load i32, ptr %8, align 4
  %200 = icmp ult i32 %199, 35
  br i1 %200, label %201, label %208

201:                                              ; preds = %198
  %202 = load i32, ptr %8, align 4
  %203 = load i32, ptr %10, align 4
  %204 = load i32, ptr %11, align 4
  call void @timeFunction(i32 noundef %202, i32 noundef %203, i32 noundef %204)
  br label %205

205:                                              ; preds = %201
  %206 = load i32, ptr %8, align 4
  %207 = add i32 %206, 1
  store i32 %207, ptr %8, align 4
  br label %198

208:                                              ; preds = %198
  br label %209

209:                                              ; preds = %208, %196
  br label %210

210:                                              ; preds = %209, %173
  br label %211

211:                                              ; preds = %210, %147
  store i32 0, ptr %3, align 4
  br label %212

212:                                              ; preds = %211, %44
  %213 = load i32, ptr %3, align 4
  ret i32 %213
}

; Function Attrs: nounwind
declare i32 @strcmp(ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @timeFunction(i32 noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  store i32 1, ptr %7, align 4
  br label %9

9:                                                ; preds = %66, %3
  %10 = load i32, ptr %7, align 4
  %11 = icmp slt i32 %10, 5
  br i1 %11, label %12, label %69

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4
  %14 = zext i32 %13 to i64
  %15 = getelementptr inbounds nuw [35 x %struct.anon], ptr @functions, i64 0, i64 %14
  %16 = getelementptr inbounds nuw %struct.anon, ptr %15, i32 0, i32 2
  %17 = load i32, ptr %16, align 4
  %18 = icmp ne i32 %17, 0
  br i1 %18, label %20, label %19

19:                                               ; preds = %12
  store i32 0, ptr %7, align 4
  br label %26

20:                                               ; preds = %12
  %21 = load i32, ptr %5, align 4
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %23, label %25

23:                                               ; preds = %20
  %24 = load i32, ptr %5, align 4
  store i32 %24, ptr %7, align 4
  br label %25

25:                                               ; preds = %23, %20
  br label %26

26:                                               ; preds = %25, %19
  store i32 1, ptr %8, align 4
  br label %27

27:                                               ; preds = %55, %26
  %28 = load i32, ptr %8, align 4
  %29 = icmp slt i32 %28, 3
  br i1 %29, label %30, label %58

30:                                               ; preds = %27
  %31 = load i32, ptr %4, align 4
  %32 = zext i32 %31 to i64
  %33 = getelementptr inbounds nuw [35 x %struct.anon], ptr @functions, i64 0, i64 %32
  %34 = getelementptr inbounds nuw %struct.anon, ptr %33, i32 0, i32 3
  %35 = load i32, ptr %34, align 8
  %36 = icmp ne i32 %35, 0
  br i1 %36, label %38, label %37

37:                                               ; preds = %30
  store i32 0, ptr %8, align 4
  br label %44

38:                                               ; preds = %30
  %39 = load i32, ptr %6, align 4
  %40 = icmp ne i32 %39, 0
  br i1 %40, label %41, label %43

41:                                               ; preds = %38
  %42 = load i32, ptr %6, align 4
  store i32 %42, ptr %8, align 4
  br label %43

43:                                               ; preds = %41, %38
  br label %44

44:                                               ; preds = %43, %37
  %45 = load i32, ptr %4, align 4
  %46 = load i32, ptr %7, align 4
  %47 = load i32, ptr %8, align 4
  call void @timeFunctionVariety(i32 noundef %45, i32 noundef %46, i32 noundef %47)
  %48 = load i32, ptr %6, align 4
  %49 = icmp ne i32 %48, 0
  br i1 %49, label %53, label %50

50:                                               ; preds = %44
  %51 = load i32, ptr %8, align 4
  %52 = icmp ne i32 %51, 0
  br i1 %52, label %54, label %53

53:                                               ; preds = %50, %44
  br label %58

54:                                               ; preds = %50
  br label %55

55:                                               ; preds = %54
  %56 = load i32, ptr %8, align 4
  %57 = add nsw i32 %56, 1
  store i32 %57, ptr %8, align 4
  br label %27

58:                                               ; preds = %53, %27
  %59 = load i32, ptr %5, align 4
  %60 = icmp ne i32 %59, 0
  br i1 %60, label %64, label %61

61:                                               ; preds = %58
  %62 = load i32, ptr %7, align 4
  %63 = icmp ne i32 %62, 0
  br i1 %63, label %65, label %64

64:                                               ; preds = %61, %58
  br label %69

65:                                               ; preds = %61
  br label %66

66:                                               ; preds = %65
  %67 = load i32, ptr %7, align 4
  %68 = add nsw i32 %67, 1
  store i32 %68, ptr %7, align 4
  br label %9

69:                                               ; preds = %64, %9
  ret void
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @timeFunctionVariety(i32 noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %9 = load i32, ptr %4, align 4
  %10 = zext i32 %9 to i64
  %11 = getelementptr inbounds nuw [35 x %struct.anon], ptr @functions, i64 0, i64 %10
  %12 = getelementptr inbounds nuw %struct.anon, ptr %11, i32 0, i32 0
  %13 = load ptr, ptr %12, align 8
  store ptr %13, ptr @functionName, align 8
  %14 = load i32, ptr %5, align 4
  switch i32 %14, label %20 [
    i32 0, label %15
    i32 1, label %16
    i32 2, label %17
    i32 3, label %18
    i32 4, label %19
  ]

15:                                               ; preds = %3
  store ptr null, ptr @roundingModeName, align 8
  store i32 0, ptr %7, align 4
  br label %20

16:                                               ; preds = %3
  store ptr @.str.5, ptr @roundingModeName, align 8
  store i32 0, ptr %7, align 4
  br label %20

17:                                               ; preds = %3
  store ptr @.str.7, ptr @roundingModeName, align 8
  store i32 1, ptr %7, align 4
  br label %20

18:                                               ; preds = %3
  store ptr @.str.8, ptr @roundingModeName, align 8
  store i32 2, ptr %7, align 4
  br label %20

19:                                               ; preds = %3
  store ptr @.str.9, ptr @roundingModeName, align 8
  store i32 3, ptr %7, align 4
  br label %20

20:                                               ; preds = %3, %19, %18, %17, %16, %15
  %21 = load i32, ptr %7, align 4
  store i32 %21, ptr @float_rounding_mode, align 4
  %22 = load i32, ptr %6, align 4
  switch i32 %22, label %26 [
    i32 0, label %23
    i32 1, label %24
    i32 2, label %25
  ]

23:                                               ; preds = %20
  store ptr null, ptr @tininessModeName, align 8
  store i32 0, ptr %8, align 4
  br label %26

24:                                               ; preds = %20
  store ptr @.str.52, ptr @tininessModeName, align 8
  store i32 1, ptr %8, align 4
  br label %26

25:                                               ; preds = %20
  store ptr @.str.53, ptr @tininessModeName, align 8
  store i32 0, ptr %8, align 4
  br label %26

26:                                               ; preds = %20, %25, %24, %23
  %27 = load i32, ptr %8, align 4
  store i32 %27, ptr @float_detect_tininess, align 4
  %28 = load i32, ptr %4, align 4
  switch i32 %28, label %63 [
    i32 1, label %29
    i32 2, label %30
    i32 3, label %31
    i32 4, label %32
    i32 5, label %33
    i32 6, label %34
    i32 7, label %35
    i32 8, label %36
    i32 9, label %37
    i32 10, label %38
    i32 11, label %39
    i32 12, label %40
    i32 13, label %41
    i32 14, label %42
    i32 15, label %43
    i32 16, label %44
    i32 17, label %45
    i32 18, label %46
    i32 19, label %47
    i32 20, label %48
    i32 21, label %49
    i32 22, label %50
    i32 23, label %51
    i32 24, label %52
    i32 25, label %53
    i32 26, label %54
    i32 27, label %55
    i32 28, label %56
    i32 29, label %57
    i32 30, label %58
    i32 31, label %59
    i32 32, label %60
    i32 33, label %61
    i32 34, label %62
  ]

29:                                               ; preds = %26
  call void @time_a_int32_z_float32(ptr noundef @int32_to_float32)
  br label %63

30:                                               ; preds = %26
  call void @time_a_int32_z_float64(ptr noundef @int32_to_float64)
  br label %63

31:                                               ; preds = %26
  call void @time_a_float32_z_int32(ptr noundef @float32_to_int32)
  br label %63

32:                                               ; preds = %26
  call void @time_a_float32_z_int32(ptr noundef @float32_to_int32_round_to_zero)
  br label %63

33:                                               ; preds = %26
  call void @time_a_float32_z_float64(ptr noundef @float32_to_float64)
  br label %63

34:                                               ; preds = %26
  call void @time_az_float32(ptr noundef @float32_round_to_int)
  br label %63

35:                                               ; preds = %26
  call void @time_abz_float32(ptr noundef @float32_add)
  br label %63

36:                                               ; preds = %26
  call void @time_abz_float32(ptr noundef @float32_sub)
  br label %63

37:                                               ; preds = %26
  call void @time_abz_float32(ptr noundef @float32_mul)
  br label %63

38:                                               ; preds = %26
  call void @time_abz_float32(ptr noundef @float32_div)
  br label %63

39:                                               ; preds = %26
  call void @time_abz_float32(ptr noundef @float32_rem)
  br label %63

40:                                               ; preds = %26
  call void @time_az_float32_pos(ptr noundef @float32_sqrt)
  br label %63

41:                                               ; preds = %26
  call void @time_ab_float32_z_flag(ptr noundef @float32_eq)
  br label %63

42:                                               ; preds = %26
  call void @time_ab_float32_z_flag(ptr noundef @float32_le)
  br label %63

43:                                               ; preds = %26
  call void @time_ab_float32_z_flag(ptr noundef @float32_lt)
  br label %63

44:                                               ; preds = %26
  call void @time_ab_float32_z_flag(ptr noundef @float32_eq_signaling)
  br label %63

45:                                               ; preds = %26
  call void @time_ab_float32_z_flag(ptr noundef @float32_le_quiet)
  br label %63

46:                                               ; preds = %26
  call void @time_ab_float32_z_flag(ptr noundef @float32_lt_quiet)
  br label %63

47:                                               ; preds = %26
  call void @time_a_float64_z_int32(ptr noundef @float64_to_int32)
  br label %63

48:                                               ; preds = %26
  call void @time_a_float64_z_int32(ptr noundef @float64_to_int32_round_to_zero)
  br label %63

49:                                               ; preds = %26
  call void @time_a_float64_z_float32(ptr noundef @float64_to_float32)
  br label %63

50:                                               ; preds = %26
  call void @time_az_float64(ptr noundef @float64_round_to_int)
  br label %63

51:                                               ; preds = %26
  call void @time_abz_float64(ptr noundef @float64_add)
  br label %63

52:                                               ; preds = %26
  call void @time_abz_float64(ptr noundef @float64_sub)
  br label %63

53:                                               ; preds = %26
  call void @time_abz_float64(ptr noundef @float64_mul)
  br label %63

54:                                               ; preds = %26
  call void @time_abz_float64(ptr noundef @float64_div)
  br label %63

55:                                               ; preds = %26
  call void @time_abz_float64(ptr noundef @float64_rem)
  br label %63

56:                                               ; preds = %26
  call void @time_az_float64_pos(ptr noundef @float64_sqrt)
  br label %63

57:                                               ; preds = %26
  call void @time_ab_float64_z_flag(ptr noundef @float64_eq)
  br label %63

58:                                               ; preds = %26
  call void @time_ab_float64_z_flag(ptr noundef @float64_le)
  br label %63

59:                                               ; preds = %26
  call void @time_ab_float64_z_flag(ptr noundef @float64_lt)
  br label %63

60:                                               ; preds = %26
  call void @time_ab_float64_z_flag(ptr noundef @float64_eq_signaling)
  br label %63

61:                                               ; preds = %26
  call void @time_ab_float64_z_flag(ptr noundef @float64_le_quiet)
  br label %63

62:                                               ; preds = %26
  call void @time_ab_float64_z_flag(ptr noundef @float64_lt_quiet)
  br label %63

63:                                               ; preds = %26, %62, %61, %60, %59, %58, %57, %56, %55, %54, %53, %52, %51, %50, %49, %48, %47, %46, %45, %44, %43, %42, %41, %40, %39, %38, %37, %36, %35, %34, %33, %32, %31, %30, %29
  ret void
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_a_int32_z_float32(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %8 = call i64 @"\01_clock"()
  store i64 %8, ptr %3, align 8
  br label %9

9:                                                ; preds = %29, %1
  store i32 100, ptr %6, align 4
  br label %10

10:                                               ; preds = %23, %9
  %11 = load i32, ptr %6, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %13, label %26

13:                                               ; preds = %10
  %14 = load ptr, ptr %2, align 8
  %15 = load i32, ptr %7, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [32 x i32], ptr @inputs_int32, i64 0, i64 %16
  %18 = load i32, ptr %17, align 4
  %19 = call i32 %14(i32 noundef %18)
  %20 = load i32, ptr %7, align 4
  %21 = add nsw i32 %20, 1
  %22 = and i32 %21, 31
  store i32 %22, ptr %7, align 4
  br label %23

23:                                               ; preds = %13
  %24 = load i32, ptr %6, align 4
  %25 = add nsw i32 %24, -1
  store i32 %25, ptr %6, align 4
  br label %10

26:                                               ; preds = %10
  %27 = load i32, ptr %5, align 4
  %28 = add nsw i32 %27, 100
  store i32 %28, ptr %5, align 4
  br label %29

29:                                               ; preds = %26
  %30 = call i64 @"\01_clock"()
  %31 = load i64, ptr %3, align 8
  %32 = sub i64 %30, %31
  %33 = icmp ult i64 %32, 1000000
  br i1 %33, label %9, label %34

34:                                               ; preds = %29
  store i32 0, ptr %7, align 4
  %35 = call i64 @"\01_clock"()
  store i64 %35, ptr %3, align 8
  %36 = load i32, ptr %5, align 4
  store i32 %36, ptr %6, align 4
  br label %37

37:                                               ; preds = %50, %34
  %38 = load i32, ptr %6, align 4
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %40, label %53

40:                                               ; preds = %37
  %41 = load ptr, ptr %2, align 8
  %42 = load i32, ptr %7, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds [32 x i32], ptr @inputs_int32, i64 0, i64 %43
  %45 = load i32, ptr %44, align 4
  %46 = call i32 %41(i32 noundef %45)
  %47 = load i32, ptr %7, align 4
  %48 = add nsw i32 %47, 1
  %49 = and i32 %48, 31
  store i32 %49, ptr %7, align 4
  br label %50

50:                                               ; preds = %40
  %51 = load i32, ptr %6, align 4
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %6, align 4
  br label %37

53:                                               ; preds = %37
  %54 = call i64 @"\01_clock"()
  store i64 %54, ptr %4, align 8
  %55 = load i32, ptr %5, align 4
  %56 = load i64, ptr %4, align 8
  %57 = load i64, ptr %3, align 8
  %58 = sub i64 %56, %57
  call void @reportTime(i32 noundef %55, i64 noundef %58)
  ret void
}

declare i32 @int32_to_float32(i32 noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_a_int32_z_float64(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca %struct.float64, align 4
  %9 = alloca %struct.float64, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %10 = call i64 @"\01_clock"()
  store i64 %10, ptr %3, align 8
  br label %11

11:                                               ; preds = %31, %1
  store i32 100, ptr %6, align 4
  br label %12

12:                                               ; preds = %25, %11
  %13 = load i32, ptr %6, align 4
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %15, label %28

15:                                               ; preds = %12
  %16 = load ptr, ptr %2, align 8
  %17 = load i32, ptr %7, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds [32 x i32], ptr @inputs_int32, i64 0, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = call i64 %16(i32 noundef %20)
  store i64 %21, ptr %8, align 4
  %22 = load i32, ptr %7, align 4
  %23 = add nsw i32 %22, 1
  %24 = and i32 %23, 31
  store i32 %24, ptr %7, align 4
  br label %25

25:                                               ; preds = %15
  %26 = load i32, ptr %6, align 4
  %27 = add nsw i32 %26, -1
  store i32 %27, ptr %6, align 4
  br label %12

28:                                               ; preds = %12
  %29 = load i32, ptr %5, align 4
  %30 = add nsw i32 %29, 100
  store i32 %30, ptr %5, align 4
  br label %31

31:                                               ; preds = %28
  %32 = call i64 @"\01_clock"()
  %33 = load i64, ptr %3, align 8
  %34 = sub i64 %32, %33
  %35 = icmp ult i64 %34, 1000000
  br i1 %35, label %11, label %36

36:                                               ; preds = %31
  store i32 0, ptr %7, align 4
  %37 = call i64 @"\01_clock"()
  store i64 %37, ptr %3, align 8
  %38 = load i32, ptr %5, align 4
  store i32 %38, ptr %6, align 4
  br label %39

39:                                               ; preds = %52, %36
  %40 = load i32, ptr %6, align 4
  %41 = icmp ne i32 %40, 0
  br i1 %41, label %42, label %55

42:                                               ; preds = %39
  %43 = load ptr, ptr %2, align 8
  %44 = load i32, ptr %7, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds [32 x i32], ptr @inputs_int32, i64 0, i64 %45
  %47 = load i32, ptr %46, align 4
  %48 = call i64 %43(i32 noundef %47)
  store i64 %48, ptr %9, align 4
  %49 = load i32, ptr %7, align 4
  %50 = add nsw i32 %49, 1
  %51 = and i32 %50, 31
  store i32 %51, ptr %7, align 4
  br label %52

52:                                               ; preds = %42
  %53 = load i32, ptr %6, align 4
  %54 = add nsw i32 %53, -1
  store i32 %54, ptr %6, align 4
  br label %39

55:                                               ; preds = %39
  %56 = call i64 @"\01_clock"()
  store i64 %56, ptr %4, align 8
  %57 = load i32, ptr %5, align 4
  %58 = load i64, ptr %4, align 8
  %59 = load i64, ptr %3, align 8
  %60 = sub i64 %58, %59
  call void @reportTime(i32 noundef %57, i64 noundef %60)
  ret void
}

declare i64 @int32_to_float64(i32 noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_a_float32_z_int32(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %8 = call i64 @"\01_clock"()
  store i64 %8, ptr %3, align 8
  br label %9

9:                                                ; preds = %29, %1
  store i32 100, ptr %6, align 4
  br label %10

10:                                               ; preds = %23, %9
  %11 = load i32, ptr %6, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %13, label %26

13:                                               ; preds = %10
  %14 = load ptr, ptr %2, align 8
  %15 = load i32, ptr %7, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %16
  %18 = load i32, ptr %17, align 4
  %19 = call i32 %14(i32 noundef %18)
  %20 = load i32, ptr %7, align 4
  %21 = add nsw i32 %20, 1
  %22 = and i32 %21, 31
  store i32 %22, ptr %7, align 4
  br label %23

23:                                               ; preds = %13
  %24 = load i32, ptr %6, align 4
  %25 = add nsw i32 %24, -1
  store i32 %25, ptr %6, align 4
  br label %10

26:                                               ; preds = %10
  %27 = load i32, ptr %5, align 4
  %28 = add nsw i32 %27, 100
  store i32 %28, ptr %5, align 4
  br label %29

29:                                               ; preds = %26
  %30 = call i64 @"\01_clock"()
  %31 = load i64, ptr %3, align 8
  %32 = sub i64 %30, %31
  %33 = icmp ult i64 %32, 1000000
  br i1 %33, label %9, label %34

34:                                               ; preds = %29
  store i32 0, ptr %7, align 4
  %35 = call i64 @"\01_clock"()
  store i64 %35, ptr %3, align 8
  %36 = load i32, ptr %5, align 4
  store i32 %36, ptr %6, align 4
  br label %37

37:                                               ; preds = %50, %34
  %38 = load i32, ptr %6, align 4
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %40, label %53

40:                                               ; preds = %37
  %41 = load ptr, ptr %2, align 8
  %42 = load i32, ptr %7, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %43
  %45 = load i32, ptr %44, align 4
  %46 = call i32 %41(i32 noundef %45)
  %47 = load i32, ptr %7, align 4
  %48 = add nsw i32 %47, 1
  %49 = and i32 %48, 31
  store i32 %49, ptr %7, align 4
  br label %50

50:                                               ; preds = %40
  %51 = load i32, ptr %6, align 4
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %6, align 4
  br label %37

53:                                               ; preds = %37
  %54 = call i64 @"\01_clock"()
  store i64 %54, ptr %4, align 8
  %55 = load i32, ptr %5, align 4
  %56 = load i64, ptr %4, align 8
  %57 = load i64, ptr %3, align 8
  %58 = sub i64 %56, %57
  call void @reportTime(i32 noundef %55, i64 noundef %58)
  ret void
}

declare i32 @float32_to_int32(i32 noundef) #1

declare i32 @float32_to_int32_round_to_zero(i32 noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_a_float32_z_float64(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca %struct.float64, align 4
  %9 = alloca %struct.float64, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %10 = call i64 @"\01_clock"()
  store i64 %10, ptr %3, align 8
  br label %11

11:                                               ; preds = %31, %1
  store i32 100, ptr %6, align 4
  br label %12

12:                                               ; preds = %25, %11
  %13 = load i32, ptr %6, align 4
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %15, label %28

15:                                               ; preds = %12
  %16 = load ptr, ptr %2, align 8
  %17 = load i32, ptr %7, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %18
  %20 = load i32, ptr %19, align 4
  %21 = call i64 %16(i32 noundef %20)
  store i64 %21, ptr %8, align 4
  %22 = load i32, ptr %7, align 4
  %23 = add nsw i32 %22, 1
  %24 = and i32 %23, 31
  store i32 %24, ptr %7, align 4
  br label %25

25:                                               ; preds = %15
  %26 = load i32, ptr %6, align 4
  %27 = add nsw i32 %26, -1
  store i32 %27, ptr %6, align 4
  br label %12

28:                                               ; preds = %12
  %29 = load i32, ptr %5, align 4
  %30 = add nsw i32 %29, 100
  store i32 %30, ptr %5, align 4
  br label %31

31:                                               ; preds = %28
  %32 = call i64 @"\01_clock"()
  %33 = load i64, ptr %3, align 8
  %34 = sub i64 %32, %33
  %35 = icmp ult i64 %34, 1000000
  br i1 %35, label %11, label %36

36:                                               ; preds = %31
  store i32 0, ptr %7, align 4
  %37 = call i64 @"\01_clock"()
  store i64 %37, ptr %3, align 8
  %38 = load i32, ptr %5, align 4
  store i32 %38, ptr %6, align 4
  br label %39

39:                                               ; preds = %52, %36
  %40 = load i32, ptr %6, align 4
  %41 = icmp ne i32 %40, 0
  br i1 %41, label %42, label %55

42:                                               ; preds = %39
  %43 = load ptr, ptr %2, align 8
  %44 = load i32, ptr %7, align 4
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %45
  %47 = load i32, ptr %46, align 4
  %48 = call i64 %43(i32 noundef %47)
  store i64 %48, ptr %9, align 4
  %49 = load i32, ptr %7, align 4
  %50 = add nsw i32 %49, 1
  %51 = and i32 %50, 31
  store i32 %51, ptr %7, align 4
  br label %52

52:                                               ; preds = %42
  %53 = load i32, ptr %6, align 4
  %54 = add nsw i32 %53, -1
  store i32 %54, ptr %6, align 4
  br label %39

55:                                               ; preds = %39
  %56 = call i64 @"\01_clock"()
  store i64 %56, ptr %4, align 8
  %57 = load i32, ptr %5, align 4
  %58 = load i64, ptr %4, align 8
  %59 = load i64, ptr %3, align 8
  %60 = sub i64 %58, %59
  call void @reportTime(i32 noundef %57, i64 noundef %60)
  ret void
}

declare i64 @float32_to_float64(i32 noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_az_float32(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %8 = call i64 @"\01_clock"()
  store i64 %8, ptr %3, align 8
  br label %9

9:                                                ; preds = %29, %1
  store i32 100, ptr %6, align 4
  br label %10

10:                                               ; preds = %23, %9
  %11 = load i32, ptr %6, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %13, label %26

13:                                               ; preds = %10
  %14 = load ptr, ptr %2, align 8
  %15 = load i32, ptr %7, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %16
  %18 = load i32, ptr %17, align 4
  %19 = call i32 %14(i32 noundef %18)
  %20 = load i32, ptr %7, align 4
  %21 = add nsw i32 %20, 1
  %22 = and i32 %21, 31
  store i32 %22, ptr %7, align 4
  br label %23

23:                                               ; preds = %13
  %24 = load i32, ptr %6, align 4
  %25 = add nsw i32 %24, -1
  store i32 %25, ptr %6, align 4
  br label %10

26:                                               ; preds = %10
  %27 = load i32, ptr %5, align 4
  %28 = add nsw i32 %27, 100
  store i32 %28, ptr %5, align 4
  br label %29

29:                                               ; preds = %26
  %30 = call i64 @"\01_clock"()
  %31 = load i64, ptr %3, align 8
  %32 = sub i64 %30, %31
  %33 = icmp ult i64 %32, 1000000
  br i1 %33, label %9, label %34

34:                                               ; preds = %29
  store i32 0, ptr %7, align 4
  %35 = call i64 @"\01_clock"()
  store i64 %35, ptr %3, align 8
  %36 = load i32, ptr %5, align 4
  store i32 %36, ptr %6, align 4
  br label %37

37:                                               ; preds = %50, %34
  %38 = load i32, ptr %6, align 4
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %40, label %53

40:                                               ; preds = %37
  %41 = load ptr, ptr %2, align 8
  %42 = load i32, ptr %7, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %43
  %45 = load i32, ptr %44, align 4
  %46 = call i32 %41(i32 noundef %45)
  %47 = load i32, ptr %7, align 4
  %48 = add nsw i32 %47, 1
  %49 = and i32 %48, 31
  store i32 %49, ptr %7, align 4
  br label %50

50:                                               ; preds = %40
  %51 = load i32, ptr %6, align 4
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %6, align 4
  br label %37

53:                                               ; preds = %37
  %54 = call i64 @"\01_clock"()
  store i64 %54, ptr %4, align 8
  %55 = load i32, ptr %5, align 4
  %56 = load i64, ptr %4, align 8
  %57 = load i64, ptr %3, align 8
  %58 = sub i64 %56, %57
  call void @reportTime(i32 noundef %55, i64 noundef %58)
  ret void
}

declare i32 @float32_round_to_int(i32 noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_abz_float32(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  store i32 0, ptr %8, align 4
  %9 = call i64 @"\01_clock"()
  store i64 %9, ptr %3, align 8
  br label %10

10:                                               ; preds = %43, %1
  store i32 100, ptr %6, align 4
  br label %11

11:                                               ; preds = %37, %10
  %12 = load i32, ptr %6, align 4
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %14, label %40

14:                                               ; preds = %11
  %15 = load ptr, ptr %2, align 8
  %16 = load i32, ptr %7, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = load i32, ptr %8, align 4
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %21
  %23 = load i32, ptr %22, align 4
  %24 = call i32 %15(i32 noundef %19, i32 noundef %23)
  %25 = load i32, ptr %7, align 4
  %26 = add nsw i32 %25, 1
  %27 = and i32 %26, 31
  store i32 %27, ptr %7, align 4
  %28 = load i32, ptr %7, align 4
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %30, label %33

30:                                               ; preds = %14
  %31 = load i32, ptr %8, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, ptr %8, align 4
  br label %33

33:                                               ; preds = %30, %14
  %34 = load i32, ptr %8, align 4
  %35 = add nsw i32 %34, 1
  %36 = and i32 %35, 31
  store i32 %36, ptr %8, align 4
  br label %37

37:                                               ; preds = %33
  %38 = load i32, ptr %6, align 4
  %39 = add nsw i32 %38, -1
  store i32 %39, ptr %6, align 4
  br label %11

40:                                               ; preds = %11
  %41 = load i32, ptr %5, align 4
  %42 = add nsw i32 %41, 100
  store i32 %42, ptr %5, align 4
  br label %43

43:                                               ; preds = %40
  %44 = call i64 @"\01_clock"()
  %45 = load i64, ptr %3, align 8
  %46 = sub i64 %44, %45
  %47 = icmp ult i64 %46, 1000000
  br i1 %47, label %10, label %48

48:                                               ; preds = %43
  store i32 0, ptr %7, align 4
  store i32 0, ptr %8, align 4
  %49 = call i64 @"\01_clock"()
  store i64 %49, ptr %3, align 8
  %50 = load i32, ptr %5, align 4
  store i32 %50, ptr %6, align 4
  br label %51

51:                                               ; preds = %77, %48
  %52 = load i32, ptr %6, align 4
  %53 = icmp ne i32 %52, 0
  br i1 %53, label %54, label %80

54:                                               ; preds = %51
  %55 = load ptr, ptr %2, align 8
  %56 = load i32, ptr %7, align 4
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %57
  %59 = load i32, ptr %58, align 4
  %60 = load i32, ptr %8, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %61
  %63 = load i32, ptr %62, align 4
  %64 = call i32 %55(i32 noundef %59, i32 noundef %63)
  %65 = load i32, ptr %7, align 4
  %66 = add nsw i32 %65, 1
  %67 = and i32 %66, 31
  store i32 %67, ptr %7, align 4
  %68 = load i32, ptr %7, align 4
  %69 = icmp eq i32 %68, 0
  br i1 %69, label %70, label %73

70:                                               ; preds = %54
  %71 = load i32, ptr %8, align 4
  %72 = add nsw i32 %71, 1
  store i32 %72, ptr %8, align 4
  br label %73

73:                                               ; preds = %70, %54
  %74 = load i32, ptr %8, align 4
  %75 = add nsw i32 %74, 1
  %76 = and i32 %75, 31
  store i32 %76, ptr %8, align 4
  br label %77

77:                                               ; preds = %73
  %78 = load i32, ptr %6, align 4
  %79 = add nsw i32 %78, -1
  store i32 %79, ptr %6, align 4
  br label %51

80:                                               ; preds = %51
  %81 = call i64 @"\01_clock"()
  store i64 %81, ptr %4, align 8
  %82 = load i32, ptr %5, align 4
  %83 = load i64, ptr %4, align 8
  %84 = load i64, ptr %3, align 8
  %85 = sub i64 %83, %84
  call void @reportTime(i32 noundef %82, i64 noundef %85)
  ret void
}

declare i32 @float32_add(i32 noundef, i32 noundef) #1

declare i32 @float32_sub(i32 noundef, i32 noundef) #1

declare i32 @float32_mul(i32 noundef, i32 noundef) #1

declare i32 @float32_div(i32 noundef, i32 noundef) #1

declare i32 @float32_rem(i32 noundef, i32 noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_az_float32_pos(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %8 = call i64 @"\01_clock"()
  store i64 %8, ptr %3, align 8
  br label %9

9:                                                ; preds = %29, %1
  store i32 100, ptr %6, align 4
  br label %10

10:                                               ; preds = %23, %9
  %11 = load i32, ptr %6, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %13, label %26

13:                                               ; preds = %10
  %14 = load ptr, ptr %2, align 8
  %15 = load i32, ptr %7, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [32 x i32], ptr @inputs_float32_pos, i64 0, i64 %16
  %18 = load i32, ptr %17, align 4
  %19 = call i32 %14(i32 noundef %18)
  %20 = load i32, ptr %7, align 4
  %21 = add nsw i32 %20, 1
  %22 = and i32 %21, 31
  store i32 %22, ptr %7, align 4
  br label %23

23:                                               ; preds = %13
  %24 = load i32, ptr %6, align 4
  %25 = add nsw i32 %24, -1
  store i32 %25, ptr %6, align 4
  br label %10

26:                                               ; preds = %10
  %27 = load i32, ptr %5, align 4
  %28 = add nsw i32 %27, 100
  store i32 %28, ptr %5, align 4
  br label %29

29:                                               ; preds = %26
  %30 = call i64 @"\01_clock"()
  %31 = load i64, ptr %3, align 8
  %32 = sub i64 %30, %31
  %33 = icmp ult i64 %32, 1000000
  br i1 %33, label %9, label %34

34:                                               ; preds = %29
  store i32 0, ptr %7, align 4
  %35 = call i64 @"\01_clock"()
  store i64 %35, ptr %3, align 8
  %36 = load i32, ptr %5, align 4
  store i32 %36, ptr %6, align 4
  br label %37

37:                                               ; preds = %50, %34
  %38 = load i32, ptr %6, align 4
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %40, label %53

40:                                               ; preds = %37
  %41 = load ptr, ptr %2, align 8
  %42 = load i32, ptr %7, align 4
  %43 = sext i32 %42 to i64
  %44 = getelementptr inbounds [32 x i32], ptr @inputs_float32_pos, i64 0, i64 %43
  %45 = load i32, ptr %44, align 4
  %46 = call i32 %41(i32 noundef %45)
  %47 = load i32, ptr %7, align 4
  %48 = add nsw i32 %47, 1
  %49 = and i32 %48, 31
  store i32 %49, ptr %7, align 4
  br label %50

50:                                               ; preds = %40
  %51 = load i32, ptr %6, align 4
  %52 = add nsw i32 %51, -1
  store i32 %52, ptr %6, align 4
  br label %37

53:                                               ; preds = %37
  %54 = call i64 @"\01_clock"()
  store i64 %54, ptr %4, align 8
  %55 = load i32, ptr %5, align 4
  %56 = load i64, ptr %4, align 8
  %57 = load i64, ptr %3, align 8
  %58 = sub i64 %56, %57
  call void @reportTime(i32 noundef %55, i64 noundef %58)
  ret void
}

declare i32 @float32_sqrt(i32 noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_ab_float32_z_flag(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  store i32 0, ptr %8, align 4
  %9 = call i64 @"\01_clock"()
  store i64 %9, ptr %3, align 8
  br label %10

10:                                               ; preds = %43, %1
  store i32 100, ptr %6, align 4
  br label %11

11:                                               ; preds = %37, %10
  %12 = load i32, ptr %6, align 4
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %14, label %40

14:                                               ; preds = %11
  %15 = load ptr, ptr %2, align 8
  %16 = load i32, ptr %7, align 4
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = load i32, ptr %8, align 4
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %21
  %23 = load i32, ptr %22, align 4
  %24 = call i32 %15(i32 noundef %19, i32 noundef %23)
  %25 = load i32, ptr %7, align 4
  %26 = add nsw i32 %25, 1
  %27 = and i32 %26, 31
  store i32 %27, ptr %7, align 4
  %28 = load i32, ptr %7, align 4
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %30, label %33

30:                                               ; preds = %14
  %31 = load i32, ptr %8, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, ptr %8, align 4
  br label %33

33:                                               ; preds = %30, %14
  %34 = load i32, ptr %8, align 4
  %35 = add nsw i32 %34, 1
  %36 = and i32 %35, 31
  store i32 %36, ptr %8, align 4
  br label %37

37:                                               ; preds = %33
  %38 = load i32, ptr %6, align 4
  %39 = add nsw i32 %38, -1
  store i32 %39, ptr %6, align 4
  br label %11

40:                                               ; preds = %11
  %41 = load i32, ptr %5, align 4
  %42 = add nsw i32 %41, 100
  store i32 %42, ptr %5, align 4
  br label %43

43:                                               ; preds = %40
  %44 = call i64 @"\01_clock"()
  %45 = load i64, ptr %3, align 8
  %46 = sub i64 %44, %45
  %47 = icmp ult i64 %46, 1000000
  br i1 %47, label %10, label %48

48:                                               ; preds = %43
  store i32 0, ptr %7, align 4
  store i32 0, ptr %8, align 4
  %49 = call i64 @"\01_clock"()
  store i64 %49, ptr %3, align 8
  %50 = load i32, ptr %5, align 4
  store i32 %50, ptr %6, align 4
  br label %51

51:                                               ; preds = %77, %48
  %52 = load i32, ptr %6, align 4
  %53 = icmp ne i32 %52, 0
  br i1 %53, label %54, label %80

54:                                               ; preds = %51
  %55 = load ptr, ptr %2, align 8
  %56 = load i32, ptr %7, align 4
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %57
  %59 = load i32, ptr %58, align 4
  %60 = load i32, ptr %8, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds [32 x i32], ptr @inputs_float32, i64 0, i64 %61
  %63 = load i32, ptr %62, align 4
  %64 = call i32 %55(i32 noundef %59, i32 noundef %63)
  %65 = load i32, ptr %7, align 4
  %66 = add nsw i32 %65, 1
  %67 = and i32 %66, 31
  store i32 %67, ptr %7, align 4
  %68 = load i32, ptr %7, align 4
  %69 = icmp eq i32 %68, 0
  br i1 %69, label %70, label %73

70:                                               ; preds = %54
  %71 = load i32, ptr %8, align 4
  %72 = add nsw i32 %71, 1
  store i32 %72, ptr %8, align 4
  br label %73

73:                                               ; preds = %70, %54
  %74 = load i32, ptr %8, align 4
  %75 = add nsw i32 %74, 1
  %76 = and i32 %75, 31
  store i32 %76, ptr %8, align 4
  br label %77

77:                                               ; preds = %73
  %78 = load i32, ptr %6, align 4
  %79 = add nsw i32 %78, -1
  store i32 %79, ptr %6, align 4
  br label %51

80:                                               ; preds = %51
  %81 = call i64 @"\01_clock"()
  store i64 %81, ptr %4, align 8
  %82 = load i32, ptr %5, align 4
  %83 = load i64, ptr %4, align 8
  %84 = load i64, ptr %3, align 8
  %85 = sub i64 %83, %84
  call void @reportTime(i32 noundef %82, i64 noundef %85)
  ret void
}

declare i32 @float32_eq(i32 noundef, i32 noundef) #1

declare i32 @float32_le(i32 noundef, i32 noundef) #1

declare i32 @float32_lt(i32 noundef, i32 noundef) #1

declare i32 @float32_eq_signaling(i32 noundef, i32 noundef) #1

declare i32 @float32_le_quiet(i32 noundef, i32 noundef) #1

declare i32 @float32_lt_quiet(i32 noundef, i32 noundef) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_a_float64_z_int32(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca %struct.float64, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %9 = call i64 @"\01_clock"()
  store i64 %9, ptr %3, align 8
  br label %10

10:                                               ; preds = %39, %1
  store i32 100, ptr %6, align 4
  br label %11

11:                                               ; preds = %33, %10
  %12 = load i32, ptr %6, align 4
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %14, label %36

14:                                               ; preds = %11
  %15 = load i32, ptr %7, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %16
  %18 = getelementptr inbounds nuw %struct.anon.0, ptr %17, i32 0, i32 1
  %19 = load i32, ptr %18, align 4
  %20 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 1
  store i32 %19, ptr %20, align 4
  %21 = load i32, ptr %7, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %22
  %24 = getelementptr inbounds nuw %struct.anon.0, ptr %23, i32 0, i32 0
  %25 = load i32, ptr %24, align 4
  %26 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 0
  store i32 %25, ptr %26, align 4
  %27 = load ptr, ptr %2, align 8
  %28 = load i64, ptr %8, align 4
  %29 = call i32 %27(i64 %28)
  %30 = load i32, ptr %7, align 4
  %31 = add nsw i32 %30, 1
  %32 = and i32 %31, 31
  store i32 %32, ptr %7, align 4
  br label %33

33:                                               ; preds = %14
  %34 = load i32, ptr %6, align 4
  %35 = add nsw i32 %34, -1
  store i32 %35, ptr %6, align 4
  br label %11

36:                                               ; preds = %11
  %37 = load i32, ptr %5, align 4
  %38 = add nsw i32 %37, 100
  store i32 %38, ptr %5, align 4
  br label %39

39:                                               ; preds = %36
  %40 = call i64 @"\01_clock"()
  %41 = load i64, ptr %3, align 8
  %42 = sub i64 %40, %41
  %43 = icmp ult i64 %42, 1000000
  br i1 %43, label %10, label %44

44:                                               ; preds = %39
  store i32 0, ptr %7, align 4
  %45 = call i64 @"\01_clock"()
  store i64 %45, ptr %3, align 8
  %46 = load i32, ptr %5, align 4
  store i32 %46, ptr %6, align 4
  br label %47

47:                                               ; preds = %69, %44
  %48 = load i32, ptr %6, align 4
  %49 = icmp ne i32 %48, 0
  br i1 %49, label %50, label %72

50:                                               ; preds = %47
  %51 = load i32, ptr %7, align 4
  %52 = sext i32 %51 to i64
  %53 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %52
  %54 = getelementptr inbounds nuw %struct.anon.0, ptr %53, i32 0, i32 1
  %55 = load i32, ptr %54, align 4
  %56 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 1
  store i32 %55, ptr %56, align 4
  %57 = load i32, ptr %7, align 4
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %58
  %60 = getelementptr inbounds nuw %struct.anon.0, ptr %59, i32 0, i32 0
  %61 = load i32, ptr %60, align 4
  %62 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 0
  store i32 %61, ptr %62, align 4
  %63 = load ptr, ptr %2, align 8
  %64 = load i64, ptr %8, align 4
  %65 = call i32 %63(i64 %64)
  %66 = load i32, ptr %7, align 4
  %67 = add nsw i32 %66, 1
  %68 = and i32 %67, 31
  store i32 %68, ptr %7, align 4
  br label %69

69:                                               ; preds = %50
  %70 = load i32, ptr %6, align 4
  %71 = add nsw i32 %70, -1
  store i32 %71, ptr %6, align 4
  br label %47

72:                                               ; preds = %47
  %73 = call i64 @"\01_clock"()
  store i64 %73, ptr %4, align 8
  %74 = load i32, ptr %5, align 4
  %75 = load i64, ptr %4, align 8
  %76 = load i64, ptr %3, align 8
  %77 = sub i64 %75, %76
  call void @reportTime(i32 noundef %74, i64 noundef %77)
  ret void
}

declare i32 @float64_to_int32(i64) #1

declare i32 @float64_to_int32_round_to_zero(i64) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_a_float64_z_float32(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca %struct.float64, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %9 = call i64 @"\01_clock"()
  store i64 %9, ptr %3, align 8
  br label %10

10:                                               ; preds = %39, %1
  store i32 100, ptr %6, align 4
  br label %11

11:                                               ; preds = %33, %10
  %12 = load i32, ptr %6, align 4
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %14, label %36

14:                                               ; preds = %11
  %15 = load i32, ptr %7, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %16
  %18 = getelementptr inbounds nuw %struct.anon.0, ptr %17, i32 0, i32 1
  %19 = load i32, ptr %18, align 4
  %20 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 1
  store i32 %19, ptr %20, align 4
  %21 = load i32, ptr %7, align 4
  %22 = sext i32 %21 to i64
  %23 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %22
  %24 = getelementptr inbounds nuw %struct.anon.0, ptr %23, i32 0, i32 0
  %25 = load i32, ptr %24, align 4
  %26 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 0
  store i32 %25, ptr %26, align 4
  %27 = load ptr, ptr %2, align 8
  %28 = load i64, ptr %8, align 4
  %29 = call i32 %27(i64 %28)
  %30 = load i32, ptr %7, align 4
  %31 = add nsw i32 %30, 1
  %32 = and i32 %31, 31
  store i32 %32, ptr %7, align 4
  br label %33

33:                                               ; preds = %14
  %34 = load i32, ptr %6, align 4
  %35 = add nsw i32 %34, -1
  store i32 %35, ptr %6, align 4
  br label %11

36:                                               ; preds = %11
  %37 = load i32, ptr %5, align 4
  %38 = add nsw i32 %37, 100
  store i32 %38, ptr %5, align 4
  br label %39

39:                                               ; preds = %36
  %40 = call i64 @"\01_clock"()
  %41 = load i64, ptr %3, align 8
  %42 = sub i64 %40, %41
  %43 = icmp ult i64 %42, 1000000
  br i1 %43, label %10, label %44

44:                                               ; preds = %39
  store i32 0, ptr %7, align 4
  %45 = call i64 @"\01_clock"()
  store i64 %45, ptr %3, align 8
  %46 = load i32, ptr %5, align 4
  store i32 %46, ptr %6, align 4
  br label %47

47:                                               ; preds = %69, %44
  %48 = load i32, ptr %6, align 4
  %49 = icmp ne i32 %48, 0
  br i1 %49, label %50, label %72

50:                                               ; preds = %47
  %51 = load i32, ptr %7, align 4
  %52 = sext i32 %51 to i64
  %53 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %52
  %54 = getelementptr inbounds nuw %struct.anon.0, ptr %53, i32 0, i32 1
  %55 = load i32, ptr %54, align 4
  %56 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 1
  store i32 %55, ptr %56, align 4
  %57 = load i32, ptr %7, align 4
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %58
  %60 = getelementptr inbounds nuw %struct.anon.0, ptr %59, i32 0, i32 0
  %61 = load i32, ptr %60, align 4
  %62 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 0
  store i32 %61, ptr %62, align 4
  %63 = load ptr, ptr %2, align 8
  %64 = load i64, ptr %8, align 4
  %65 = call i32 %63(i64 %64)
  %66 = load i32, ptr %7, align 4
  %67 = add nsw i32 %66, 1
  %68 = and i32 %67, 31
  store i32 %68, ptr %7, align 4
  br label %69

69:                                               ; preds = %50
  %70 = load i32, ptr %6, align 4
  %71 = add nsw i32 %70, -1
  store i32 %71, ptr %6, align 4
  br label %47

72:                                               ; preds = %47
  %73 = call i64 @"\01_clock"()
  store i64 %73, ptr %4, align 8
  %74 = load i32, ptr %5, align 4
  %75 = load i64, ptr %4, align 8
  %76 = load i64, ptr %3, align 8
  %77 = sub i64 %75, %76
  call void @reportTime(i32 noundef %74, i64 noundef %77)
  ret void
}

declare i32 @float64_to_float32(i64) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_az_float64(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca %struct.float64, align 4
  %9 = alloca %struct.float64, align 4
  %10 = alloca %struct.float64, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %11 = call i64 @"\01_clock"()
  store i64 %11, ptr %3, align 8
  br label %12

12:                                               ; preds = %41, %1
  store i32 100, ptr %6, align 4
  br label %13

13:                                               ; preds = %35, %12
  %14 = load i32, ptr %6, align 4
  %15 = icmp ne i32 %14, 0
  br i1 %15, label %16, label %38

16:                                               ; preds = %13
  %17 = load i32, ptr %7, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %18
  %20 = getelementptr inbounds nuw %struct.anon.0, ptr %19, i32 0, i32 1
  %21 = load i32, ptr %20, align 4
  %22 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 1
  store i32 %21, ptr %22, align 4
  %23 = load i32, ptr %7, align 4
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %24
  %26 = getelementptr inbounds nuw %struct.anon.0, ptr %25, i32 0, i32 0
  %27 = load i32, ptr %26, align 4
  %28 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 0
  store i32 %27, ptr %28, align 4
  %29 = load ptr, ptr %2, align 8
  %30 = load i64, ptr %8, align 4
  %31 = call i64 %29(i64 %30)
  store i64 %31, ptr %9, align 4
  %32 = load i32, ptr %7, align 4
  %33 = add nsw i32 %32, 1
  %34 = and i32 %33, 31
  store i32 %34, ptr %7, align 4
  br label %35

35:                                               ; preds = %16
  %36 = load i32, ptr %6, align 4
  %37 = add nsw i32 %36, -1
  store i32 %37, ptr %6, align 4
  br label %13

38:                                               ; preds = %13
  %39 = load i32, ptr %5, align 4
  %40 = add nsw i32 %39, 100
  store i32 %40, ptr %5, align 4
  br label %41

41:                                               ; preds = %38
  %42 = call i64 @"\01_clock"()
  %43 = load i64, ptr %3, align 8
  %44 = sub i64 %42, %43
  %45 = icmp ult i64 %44, 1000000
  br i1 %45, label %12, label %46

46:                                               ; preds = %41
  store i32 0, ptr %7, align 4
  %47 = call i64 @"\01_clock"()
  store i64 %47, ptr %3, align 8
  %48 = load i32, ptr %5, align 4
  store i32 %48, ptr %6, align 4
  br label %49

49:                                               ; preds = %71, %46
  %50 = load i32, ptr %6, align 4
  %51 = icmp ne i32 %50, 0
  br i1 %51, label %52, label %74

52:                                               ; preds = %49
  %53 = load i32, ptr %7, align 4
  %54 = sext i32 %53 to i64
  %55 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %54
  %56 = getelementptr inbounds nuw %struct.anon.0, ptr %55, i32 0, i32 1
  %57 = load i32, ptr %56, align 4
  %58 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 1
  store i32 %57, ptr %58, align 4
  %59 = load i32, ptr %7, align 4
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %60
  %62 = getelementptr inbounds nuw %struct.anon.0, ptr %61, i32 0, i32 0
  %63 = load i32, ptr %62, align 4
  %64 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 0
  store i32 %63, ptr %64, align 4
  %65 = load ptr, ptr %2, align 8
  %66 = load i64, ptr %8, align 4
  %67 = call i64 %65(i64 %66)
  store i64 %67, ptr %10, align 4
  %68 = load i32, ptr %7, align 4
  %69 = add nsw i32 %68, 1
  %70 = and i32 %69, 31
  store i32 %70, ptr %7, align 4
  br label %71

71:                                               ; preds = %52
  %72 = load i32, ptr %6, align 4
  %73 = add nsw i32 %72, -1
  store i32 %73, ptr %6, align 4
  br label %49

74:                                               ; preds = %49
  %75 = call i64 @"\01_clock"()
  store i64 %75, ptr %4, align 8
  %76 = load i32, ptr %5, align 4
  %77 = load i64, ptr %4, align 8
  %78 = load i64, ptr %3, align 8
  %79 = sub i64 %77, %78
  call void @reportTime(i32 noundef %76, i64 noundef %79)
  ret void
}

declare i64 @float64_round_to_int(i64) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_abz_float64(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca %struct.float64, align 4
  %10 = alloca %struct.float64, align 4
  %11 = alloca %struct.float64, align 4
  %12 = alloca %struct.float64, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  store i32 0, ptr %8, align 4
  %13 = call i64 @"\01_clock"()
  store i64 %13, ptr %3, align 8
  br label %14

14:                                               ; preds = %65, %1
  store i32 100, ptr %6, align 4
  br label %15

15:                                               ; preds = %59, %14
  %16 = load i32, ptr %6, align 4
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %18, label %62

18:                                               ; preds = %15
  %19 = load i32, ptr %7, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %20
  %22 = getelementptr inbounds nuw %struct.anon.0, ptr %21, i32 0, i32 1
  %23 = load i32, ptr %22, align 4
  %24 = getelementptr inbounds nuw %struct.float64, ptr %9, i32 0, i32 1
  store i32 %23, ptr %24, align 4
  %25 = load i32, ptr %7, align 4
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %26
  %28 = getelementptr inbounds nuw %struct.anon.0, ptr %27, i32 0, i32 0
  %29 = load i32, ptr %28, align 4
  %30 = getelementptr inbounds nuw %struct.float64, ptr %9, i32 0, i32 0
  store i32 %29, ptr %30, align 4
  %31 = load i32, ptr %8, align 4
  %32 = sext i32 %31 to i64
  %33 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %32
  %34 = getelementptr inbounds nuw %struct.anon.0, ptr %33, i32 0, i32 1
  %35 = load i32, ptr %34, align 4
  %36 = getelementptr inbounds nuw %struct.float64, ptr %10, i32 0, i32 1
  store i32 %35, ptr %36, align 4
  %37 = load i32, ptr %8, align 4
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %38
  %40 = getelementptr inbounds nuw %struct.anon.0, ptr %39, i32 0, i32 0
  %41 = load i32, ptr %40, align 4
  %42 = getelementptr inbounds nuw %struct.float64, ptr %10, i32 0, i32 0
  store i32 %41, ptr %42, align 4
  %43 = load ptr, ptr %2, align 8
  %44 = load i64, ptr %9, align 4
  %45 = load i64, ptr %10, align 4
  %46 = call i64 %43(i64 %44, i64 %45)
  store i64 %46, ptr %11, align 4
  %47 = load i32, ptr %7, align 4
  %48 = add nsw i32 %47, 1
  %49 = and i32 %48, 31
  store i32 %49, ptr %7, align 4
  %50 = load i32, ptr %7, align 4
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %52, label %55

52:                                               ; preds = %18
  %53 = load i32, ptr %8, align 4
  %54 = add nsw i32 %53, 1
  store i32 %54, ptr %8, align 4
  br label %55

55:                                               ; preds = %52, %18
  %56 = load i32, ptr %8, align 4
  %57 = add nsw i32 %56, 1
  %58 = and i32 %57, 31
  store i32 %58, ptr %8, align 4
  br label %59

59:                                               ; preds = %55
  %60 = load i32, ptr %6, align 4
  %61 = add nsw i32 %60, -1
  store i32 %61, ptr %6, align 4
  br label %15

62:                                               ; preds = %15
  %63 = load i32, ptr %5, align 4
  %64 = add nsw i32 %63, 100
  store i32 %64, ptr %5, align 4
  br label %65

65:                                               ; preds = %62
  %66 = call i64 @"\01_clock"()
  %67 = load i64, ptr %3, align 8
  %68 = sub i64 %66, %67
  %69 = icmp ult i64 %68, 1000000
  br i1 %69, label %14, label %70

70:                                               ; preds = %65
  store i32 0, ptr %7, align 4
  store i32 0, ptr %8, align 4
  %71 = call i64 @"\01_clock"()
  store i64 %71, ptr %3, align 8
  %72 = load i32, ptr %5, align 4
  store i32 %72, ptr %6, align 4
  br label %73

73:                                               ; preds = %117, %70
  %74 = load i32, ptr %6, align 4
  %75 = icmp ne i32 %74, 0
  br i1 %75, label %76, label %120

76:                                               ; preds = %73
  %77 = load i32, ptr %7, align 4
  %78 = sext i32 %77 to i64
  %79 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %78
  %80 = getelementptr inbounds nuw %struct.anon.0, ptr %79, i32 0, i32 1
  %81 = load i32, ptr %80, align 4
  %82 = getelementptr inbounds nuw %struct.float64, ptr %9, i32 0, i32 1
  store i32 %81, ptr %82, align 4
  %83 = load i32, ptr %7, align 4
  %84 = sext i32 %83 to i64
  %85 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %84
  %86 = getelementptr inbounds nuw %struct.anon.0, ptr %85, i32 0, i32 0
  %87 = load i32, ptr %86, align 4
  %88 = getelementptr inbounds nuw %struct.float64, ptr %9, i32 0, i32 0
  store i32 %87, ptr %88, align 4
  %89 = load i32, ptr %8, align 4
  %90 = sext i32 %89 to i64
  %91 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %90
  %92 = getelementptr inbounds nuw %struct.anon.0, ptr %91, i32 0, i32 1
  %93 = load i32, ptr %92, align 4
  %94 = getelementptr inbounds nuw %struct.float64, ptr %10, i32 0, i32 1
  store i32 %93, ptr %94, align 4
  %95 = load i32, ptr %8, align 4
  %96 = sext i32 %95 to i64
  %97 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %96
  %98 = getelementptr inbounds nuw %struct.anon.0, ptr %97, i32 0, i32 0
  %99 = load i32, ptr %98, align 4
  %100 = getelementptr inbounds nuw %struct.float64, ptr %10, i32 0, i32 0
  store i32 %99, ptr %100, align 4
  %101 = load ptr, ptr %2, align 8
  %102 = load i64, ptr %9, align 4
  %103 = load i64, ptr %10, align 4
  %104 = call i64 %101(i64 %102, i64 %103)
  store i64 %104, ptr %12, align 4
  %105 = load i32, ptr %7, align 4
  %106 = add nsw i32 %105, 1
  %107 = and i32 %106, 31
  store i32 %107, ptr %7, align 4
  %108 = load i32, ptr %7, align 4
  %109 = icmp eq i32 %108, 0
  br i1 %109, label %110, label %113

110:                                              ; preds = %76
  %111 = load i32, ptr %8, align 4
  %112 = add nsw i32 %111, 1
  store i32 %112, ptr %8, align 4
  br label %113

113:                                              ; preds = %110, %76
  %114 = load i32, ptr %8, align 4
  %115 = add nsw i32 %114, 1
  %116 = and i32 %115, 31
  store i32 %116, ptr %8, align 4
  br label %117

117:                                              ; preds = %113
  %118 = load i32, ptr %6, align 4
  %119 = add nsw i32 %118, -1
  store i32 %119, ptr %6, align 4
  br label %73

120:                                              ; preds = %73
  %121 = call i64 @"\01_clock"()
  store i64 %121, ptr %4, align 8
  %122 = load i32, ptr %5, align 4
  %123 = load i64, ptr %4, align 8
  %124 = load i64, ptr %3, align 8
  %125 = sub i64 %123, %124
  call void @reportTime(i32 noundef %122, i64 noundef %125)
  ret void
}

declare i64 @float64_add(i64, i64) #1

declare i64 @float64_sub(i64, i64) #1

declare i64 @float64_mul(i64, i64) #1

declare i64 @float64_div(i64, i64) #1

declare i64 @float64_rem(i64, i64) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_az_float64_pos(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca %struct.float64, align 4
  %9 = alloca %struct.float64, align 4
  %10 = alloca %struct.float64, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  %11 = call i64 @"\01_clock"()
  store i64 %11, ptr %3, align 8
  br label %12

12:                                               ; preds = %41, %1
  store i32 100, ptr %6, align 4
  br label %13

13:                                               ; preds = %35, %12
  %14 = load i32, ptr %6, align 4
  %15 = icmp ne i32 %14, 0
  br i1 %15, label %16, label %38

16:                                               ; preds = %13
  %17 = load i32, ptr %7, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds [32 x %struct.anon.1], ptr @inputs_float64_pos, i64 0, i64 %18
  %20 = getelementptr inbounds nuw %struct.anon.1, ptr %19, i32 0, i32 1
  %21 = load i32, ptr %20, align 4
  %22 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 1
  store i32 %21, ptr %22, align 4
  %23 = load i32, ptr %7, align 4
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds [32 x %struct.anon.1], ptr @inputs_float64_pos, i64 0, i64 %24
  %26 = getelementptr inbounds nuw %struct.anon.1, ptr %25, i32 0, i32 0
  %27 = load i32, ptr %26, align 4
  %28 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 0
  store i32 %27, ptr %28, align 4
  %29 = load ptr, ptr %2, align 8
  %30 = load i64, ptr %8, align 4
  %31 = call i64 %29(i64 %30)
  store i64 %31, ptr %9, align 4
  %32 = load i32, ptr %7, align 4
  %33 = add nsw i32 %32, 1
  %34 = and i32 %33, 31
  store i32 %34, ptr %7, align 4
  br label %35

35:                                               ; preds = %16
  %36 = load i32, ptr %6, align 4
  %37 = add nsw i32 %36, -1
  store i32 %37, ptr %6, align 4
  br label %13

38:                                               ; preds = %13
  %39 = load i32, ptr %5, align 4
  %40 = add nsw i32 %39, 100
  store i32 %40, ptr %5, align 4
  br label %41

41:                                               ; preds = %38
  %42 = call i64 @"\01_clock"()
  %43 = load i64, ptr %3, align 8
  %44 = sub i64 %42, %43
  %45 = icmp ult i64 %44, 1000000
  br i1 %45, label %12, label %46

46:                                               ; preds = %41
  store i32 0, ptr %7, align 4
  %47 = call i64 @"\01_clock"()
  store i64 %47, ptr %3, align 8
  %48 = load i32, ptr %5, align 4
  store i32 %48, ptr %6, align 4
  br label %49

49:                                               ; preds = %71, %46
  %50 = load i32, ptr %6, align 4
  %51 = icmp ne i32 %50, 0
  br i1 %51, label %52, label %74

52:                                               ; preds = %49
  %53 = load i32, ptr %7, align 4
  %54 = sext i32 %53 to i64
  %55 = getelementptr inbounds [32 x %struct.anon.1], ptr @inputs_float64_pos, i64 0, i64 %54
  %56 = getelementptr inbounds nuw %struct.anon.1, ptr %55, i32 0, i32 1
  %57 = load i32, ptr %56, align 4
  %58 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 1
  store i32 %57, ptr %58, align 4
  %59 = load i32, ptr %7, align 4
  %60 = sext i32 %59 to i64
  %61 = getelementptr inbounds [32 x %struct.anon.1], ptr @inputs_float64_pos, i64 0, i64 %60
  %62 = getelementptr inbounds nuw %struct.anon.1, ptr %61, i32 0, i32 0
  %63 = load i32, ptr %62, align 4
  %64 = getelementptr inbounds nuw %struct.float64, ptr %8, i32 0, i32 0
  store i32 %63, ptr %64, align 4
  %65 = load ptr, ptr %2, align 8
  %66 = load i64, ptr %8, align 4
  %67 = call i64 %65(i64 %66)
  store i64 %67, ptr %10, align 4
  %68 = load i32, ptr %7, align 4
  %69 = add nsw i32 %68, 1
  %70 = and i32 %69, 31
  store i32 %70, ptr %7, align 4
  br label %71

71:                                               ; preds = %52
  %72 = load i32, ptr %6, align 4
  %73 = add nsw i32 %72, -1
  store i32 %73, ptr %6, align 4
  br label %49

74:                                               ; preds = %49
  %75 = call i64 @"\01_clock"()
  store i64 %75, ptr %4, align 8
  %76 = load i32, ptr %5, align 4
  %77 = load i64, ptr %4, align 8
  %78 = load i64, ptr %3, align 8
  %79 = sub i64 %77, %78
  call void @reportTime(i32 noundef %76, i64 noundef %79)
  ret void
}

declare i64 @float64_sqrt(i64) #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @time_ab_float64_z_flag(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca %struct.float64, align 4
  %10 = alloca %struct.float64, align 4
  store ptr %0, ptr %2, align 8
  store i32 0, ptr %5, align 4
  store i32 0, ptr %7, align 4
  store i32 0, ptr %8, align 4
  %11 = call i64 @"\01_clock"()
  store i64 %11, ptr %3, align 8
  br label %12

12:                                               ; preds = %63, %1
  store i32 100, ptr %6, align 4
  br label %13

13:                                               ; preds = %57, %12
  %14 = load i32, ptr %6, align 4
  %15 = icmp ne i32 %14, 0
  br i1 %15, label %16, label %60

16:                                               ; preds = %13
  %17 = load i32, ptr %7, align 4
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %18
  %20 = getelementptr inbounds nuw %struct.anon.0, ptr %19, i32 0, i32 1
  %21 = load i32, ptr %20, align 4
  %22 = getelementptr inbounds nuw %struct.float64, ptr %9, i32 0, i32 1
  store i32 %21, ptr %22, align 4
  %23 = load i32, ptr %7, align 4
  %24 = sext i32 %23 to i64
  %25 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %24
  %26 = getelementptr inbounds nuw %struct.anon.0, ptr %25, i32 0, i32 0
  %27 = load i32, ptr %26, align 4
  %28 = getelementptr inbounds nuw %struct.float64, ptr %9, i32 0, i32 0
  store i32 %27, ptr %28, align 4
  %29 = load i32, ptr %8, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %30
  %32 = getelementptr inbounds nuw %struct.anon.0, ptr %31, i32 0, i32 1
  %33 = load i32, ptr %32, align 4
  %34 = getelementptr inbounds nuw %struct.float64, ptr %10, i32 0, i32 1
  store i32 %33, ptr %34, align 4
  %35 = load i32, ptr %8, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %36
  %38 = getelementptr inbounds nuw %struct.anon.0, ptr %37, i32 0, i32 0
  %39 = load i32, ptr %38, align 4
  %40 = getelementptr inbounds nuw %struct.float64, ptr %10, i32 0, i32 0
  store i32 %39, ptr %40, align 4
  %41 = load ptr, ptr %2, align 8
  %42 = load i64, ptr %9, align 4
  %43 = load i64, ptr %10, align 4
  %44 = call i32 %41(i64 %42, i64 %43)
  %45 = load i32, ptr %7, align 4
  %46 = add nsw i32 %45, 1
  %47 = and i32 %46, 31
  store i32 %47, ptr %7, align 4
  %48 = load i32, ptr %7, align 4
  %49 = icmp eq i32 %48, 0
  br i1 %49, label %50, label %53

50:                                               ; preds = %16
  %51 = load i32, ptr %8, align 4
  %52 = add nsw i32 %51, 1
  store i32 %52, ptr %8, align 4
  br label %53

53:                                               ; preds = %50, %16
  %54 = load i32, ptr %8, align 4
  %55 = add nsw i32 %54, 1
  %56 = and i32 %55, 31
  store i32 %56, ptr %8, align 4
  br label %57

57:                                               ; preds = %53
  %58 = load i32, ptr %6, align 4
  %59 = add nsw i32 %58, -1
  store i32 %59, ptr %6, align 4
  br label %13

60:                                               ; preds = %13
  %61 = load i32, ptr %5, align 4
  %62 = add nsw i32 %61, 100
  store i32 %62, ptr %5, align 4
  br label %63

63:                                               ; preds = %60
  %64 = call i64 @"\01_clock"()
  %65 = load i64, ptr %3, align 8
  %66 = sub i64 %64, %65
  %67 = icmp ult i64 %66, 1000000
  br i1 %67, label %12, label %68

68:                                               ; preds = %63
  store i32 0, ptr %7, align 4
  store i32 0, ptr %8, align 4
  %69 = call i64 @"\01_clock"()
  store i64 %69, ptr %3, align 8
  %70 = load i32, ptr %5, align 4
  store i32 %70, ptr %6, align 4
  br label %71

71:                                               ; preds = %115, %68
  %72 = load i32, ptr %6, align 4
  %73 = icmp ne i32 %72, 0
  br i1 %73, label %74, label %118

74:                                               ; preds = %71
  %75 = load i32, ptr %7, align 4
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %76
  %78 = getelementptr inbounds nuw %struct.anon.0, ptr %77, i32 0, i32 1
  %79 = load i32, ptr %78, align 4
  %80 = getelementptr inbounds nuw %struct.float64, ptr %9, i32 0, i32 1
  store i32 %79, ptr %80, align 4
  %81 = load i32, ptr %7, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %82
  %84 = getelementptr inbounds nuw %struct.anon.0, ptr %83, i32 0, i32 0
  %85 = load i32, ptr %84, align 4
  %86 = getelementptr inbounds nuw %struct.float64, ptr %9, i32 0, i32 0
  store i32 %85, ptr %86, align 4
  %87 = load i32, ptr %8, align 4
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %88
  %90 = getelementptr inbounds nuw %struct.anon.0, ptr %89, i32 0, i32 1
  %91 = load i32, ptr %90, align 4
  %92 = getelementptr inbounds nuw %struct.float64, ptr %10, i32 0, i32 1
  store i32 %91, ptr %92, align 4
  %93 = load i32, ptr %8, align 4
  %94 = sext i32 %93 to i64
  %95 = getelementptr inbounds [32 x %struct.anon.0], ptr @inputs_float64, i64 0, i64 %94
  %96 = getelementptr inbounds nuw %struct.anon.0, ptr %95, i32 0, i32 0
  %97 = load i32, ptr %96, align 4
  %98 = getelementptr inbounds nuw %struct.float64, ptr %10, i32 0, i32 0
  store i32 %97, ptr %98, align 4
  %99 = load ptr, ptr %2, align 8
  %100 = load i64, ptr %9, align 4
  %101 = load i64, ptr %10, align 4
  %102 = call i32 %99(i64 %100, i64 %101)
  %103 = load i32, ptr %7, align 4
  %104 = add nsw i32 %103, 1
  %105 = and i32 %104, 31
  store i32 %105, ptr %7, align 4
  %106 = load i32, ptr %7, align 4
  %107 = icmp eq i32 %106, 0
  br i1 %107, label %108, label %111

108:                                              ; preds = %74
  %109 = load i32, ptr %8, align 4
  %110 = add nsw i32 %109, 1
  store i32 %110, ptr %8, align 4
  br label %111

111:                                              ; preds = %108, %74
  %112 = load i32, ptr %8, align 4
  %113 = add nsw i32 %112, 1
  %114 = and i32 %113, 31
  store i32 %114, ptr %8, align 4
  br label %115

115:                                              ; preds = %111
  %116 = load i32, ptr %6, align 4
  %117 = add nsw i32 %116, -1
  store i32 %117, ptr %6, align 4
  br label %71

118:                                              ; preds = %71
  %119 = call i64 @"\01_clock"()
  store i64 %119, ptr %4, align 8
  %120 = load i32, ptr %5, align 4
  %121 = load i64, ptr %4, align 8
  %122 = load i64, ptr %3, align 8
  %123 = sub i64 %121, %122
  call void @reportTime(i32 noundef %120, i64 noundef %123)
  ret void
}

declare i32 @float64_eq(i64, i64) #1

declare i32 @float64_le(i64, i64) #1

declare i32 @float64_lt(i64, i64) #1

declare i32 @float64_eq_signaling(i64, i64) #1

declare i32 @float64_le_quiet(i64, i64) #1

declare i32 @float64_lt_quiet(i64, i64) #1

declare i64 @"\01_clock"() #1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define internal void @reportTime(i32 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i64, align 8
  store i32 %0, ptr %3, align 4
  store i64 %1, ptr %4, align 8
  %5 = load i32, ptr %3, align 4
  %6 = sitofp i32 %5 to float
  %7 = load i64, ptr %4, align 8
  %8 = sitofp i64 %7 to float
  %9 = fdiv float %8, 1.000000e+06
  %10 = fdiv float %6, %9
  %11 = fptosi float %10 to i32
  %12 = load ptr, ptr @functionName, align 8
  %13 = call i32 (ptr, ...) @printf(ptr noundef @.str.54, i32 noundef %11, ptr noundef %12)
  %14 = load ptr, ptr @roundingModeName, align 8
  %15 = icmp ne ptr %14, null
  br i1 %15, label %16, label %33

16:                                               ; preds = %2
  %17 = load ptr, ptr @__stdoutp, align 8
  %18 = call i32 @"\01_fputs"(ptr noundef @.str.55, ptr noundef %17)
  %19 = load ptr, ptr @roundingModeName, align 8
  %20 = load ptr, ptr @__stdoutp, align 8
  %21 = call i32 @"\01_fputs"(ptr noundef %19, ptr noundef %20)
  %22 = load ptr, ptr @tininessModeName, align 8
  %23 = icmp ne ptr %22, null
  br i1 %23, label %24, label %32

24:                                               ; preds = %16
  %25 = load ptr, ptr @__stdoutp, align 8
  %26 = call i32 @"\01_fputs"(ptr noundef @.str.56, ptr noundef %25)
  %27 = load ptr, ptr @tininessModeName, align 8
  %28 = load ptr, ptr @__stdoutp, align 8
  %29 = call i32 @"\01_fputs"(ptr noundef %27, ptr noundef %28)
  %30 = load ptr, ptr @__stdoutp, align 8
  %31 = call i32 @"\01_fputs"(ptr noundef @.str.57, ptr noundef %30)
  br label %32

32:                                               ; preds = %24, %16
  br label %33

33:                                               ; preds = %32, %2
  %34 = load ptr, ptr @__stdoutp, align 8
  %35 = call i32 @fputc(i32 noundef 10, ptr noundef %34)
  ret void
}

declare i32 @printf(ptr noundef, ...) #1

declare i32 @fputc(i32 noundef, ptr noundef) #1

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #4 = { noreturn "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #5 = { nounwind }
attributes #6 = { noreturn }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
