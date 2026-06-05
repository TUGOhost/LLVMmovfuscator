; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/3d.c'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/3d.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

%struct.cube_t = type { %struct.vector_t, %struct.vector_t, %struct.vector_t, %struct.vector_t, %struct.vector_t, %struct.vector_t, %struct.vector_t, %struct.vector_t }
%struct.vector_t = type { float, float, float }

@__const.main.c = private unnamed_addr constant %struct.cube_t { %struct.vector_t { float -1.000000e+00, float -1.000000e+00, float -1.000000e+00 }, %struct.vector_t { float -1.000000e+00, float -1.000000e+00, float 1.000000e+00 }, %struct.vector_t { float -1.000000e+00, float 1.000000e+00, float -1.000000e+00 }, %struct.vector_t { float -1.000000e+00, float 1.000000e+00, float 1.000000e+00 }, %struct.vector_t { float 1.000000e+00, float -1.000000e+00, float -1.000000e+00 }, %struct.vector_t { float 1.000000e+00, float -1.000000e+00, float 1.000000e+00 }, %struct.vector_t { float 1.000000e+00, float 1.000000e+00, float -1.000000e+00 }, %struct.vector_t { float 1.000000e+00, float 1.000000e+00, float 1.000000e+00 } }, align 4
@stdscr = external global ptr, align 8
@.str = private unnamed_addr constant [243 x i8] c" \0A M/o/Vfuscator Spinning Cube Demo\0A \0A Trigonometric functions, transformation matrices,\0A vector rotations, and floating point arithmetic,\0A via an infinite stream of unconditional data transfers.\0A \0A Use w, a, s, d, q, e to move.\0A Frame: %d  \0A\00", align 1

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca %struct.cube_t, align 4
  %7 = alloca [3 x [3 x float]], align 4
  %8 = alloca [3 x [3 x float]], align 4
  %9 = alloca [3 x [3 x float]], align 4
  %10 = alloca [3 x [3 x float]], align 4
  %11 = alloca [3 x [3 x float]], align 4
  %12 = alloca [3 x [3 x float]], align 4
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca float, align 4
  %17 = alloca float, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca %struct.cube_t, align 4
  %21 = alloca %struct.cube_t, align 4
  %22 = alloca %struct.cube_t, align 4
  %23 = alloca %struct.cube_t, align 4
  %24 = alloca %struct.cube_t, align 4
  %25 = alloca %struct.cube_t, align 4
  %26 = alloca %struct.cube_t, align 4
  %27 = alloca %struct.cube_t, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  %38 = alloca i32, align 4
  %39 = alloca i32, align 4
  %40 = alloca i32, align 4
  %41 = alloca i32, align 4
  %42 = alloca i32, align 4
  %43 = alloca i32, align 4
  %44 = alloca %struct.cube_t, align 4
  %45 = alloca %struct.cube_t, align 4
  store i32 0, ptr %1, align 4
  store i32 0, ptr %3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 4 @__const.main.c, i64 96, i1 false)
  %46 = call ptr @"\01_initscr$NCURSES60"()
  %47 = call i32 @noecho()
  %48 = call i32 @cbreak()
  %49 = load ptr, ptr @stdscr, align 8
  call void @wtimeout(ptr noundef %49, i32 noundef 0)
  %50 = call i32 @curs_set(i32 noundef 0)
  %51 = load ptr, ptr @stdscr, align 8
  %52 = call i32 @getmaxy(ptr noundef %51)
  store i32 %52, ptr %14, align 4
  %53 = load ptr, ptr @stdscr, align 8
  %54 = call i32 @getmaxx(ptr noundef %53)
  store i32 %54, ptr %15, align 4
  %55 = load i32, ptr %15, align 4
  %56 = load i32, ptr %14, align 4
  %57 = icmp sgt i32 %55, %56
  br i1 %57, label %58, label %64

58:                                               ; preds = %0
  %59 = load i32, ptr %14, align 4
  %60 = sdiv i32 %59, 3
  %61 = sitofp i32 %60 to float
  store float %61, ptr %16, align 4
  %62 = load float, ptr %16, align 4
  %63 = fmul float %62, 0x3FE6666660000000
  store float %63, ptr %17, align 4
  br label %70

64:                                               ; preds = %0
  %65 = load i32, ptr %15, align 4
  %66 = sdiv i32 %65, 3
  %67 = sitofp i32 %66 to float
  store float %67, ptr %16, align 4
  %68 = load float, ptr %16, align 4
  %69 = fmul float %68, 0x3FE6666660000000
  store float %69, ptr %17, align 4
  br label %70

70:                                               ; preds = %64, %58
  %71 = load i32, ptr %15, align 4
  %72 = sdiv i32 %71, 2
  store i32 %72, ptr %18, align 4
  %73 = load i32, ptr %14, align 4
  %74 = sdiv i32 %73, 2
  store i32 %74, ptr %19, align 4
  %75 = load ptr, ptr @stdscr, align 8
  %76 = call i32 @"\01_wclear$NCURSES60"(ptr noundef %75)
  %77 = getelementptr inbounds [3 x [3 x float]], ptr %7, i64 0, i64 0
  call void @rotate_x(ptr noundef %77, float noundef 0x3FB99999A0000000)
  %78 = getelementptr inbounds [3 x [3 x float]], ptr %8, i64 0, i64 0
  call void @rotate_y(ptr noundef %78, float noundef 0x3FB99999A0000000)
  %79 = getelementptr inbounds [3 x [3 x float]], ptr %9, i64 0, i64 0
  call void @rotate_z(ptr noundef %79, float noundef 0x3FB99999A0000000)
  %80 = getelementptr inbounds [3 x [3 x float]], ptr %10, i64 0, i64 0
  call void @rotate_x(ptr noundef %80, float noundef 0xBFB99999A0000000)
  %81 = getelementptr inbounds [3 x [3 x float]], ptr %11, i64 0, i64 0
  call void @rotate_y(ptr noundef %81, float noundef 0xBFB99999A0000000)
  %82 = getelementptr inbounds [3 x [3 x float]], ptr %12, i64 0, i64 0
  call void @rotate_z(ptr noundef %82, float noundef 0xBFB99999A0000000)
  %83 = getelementptr inbounds [3 x [3 x float]], ptr %7, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %21, ptr align 4 %6, i64 96, i1 false)
  call void @transform_cube(ptr dead_on_unwind writable sret(%struct.cube_t) align 4 %20, ptr noundef %21, ptr noundef %83)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 4 %20, i64 96, i1 false)
  %84 = getelementptr inbounds [3 x [3 x float]], ptr %7, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %23, ptr align 4 %6, i64 96, i1 false)
  call void @transform_cube(ptr dead_on_unwind writable sret(%struct.cube_t) align 4 %22, ptr noundef %23, ptr noundef %84)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 4 %22, i64 96, i1 false)
  %85 = getelementptr inbounds [3 x [3 x float]], ptr %9, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %25, ptr align 4 %6, i64 96, i1 false)
  call void @transform_cube(ptr dead_on_unwind writable sret(%struct.cube_t) align 4 %24, ptr noundef %25, ptr noundef %85)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 4 %24, i64 96, i1 false)
  %86 = getelementptr inbounds [3 x [3 x float]], ptr %9, i64 0, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %27, ptr align 4 %6, i64 96, i1 false)
  call void @transform_cube(ptr dead_on_unwind writable sret(%struct.cube_t) align 4 %26, ptr noundef %27, ptr noundef %86)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 4 %26, i64 96, i1 false)
  %87 = getelementptr inbounds [3 x [3 x float]], ptr %8, i64 0, i64 0
  store ptr %87, ptr %13, align 8
  br label %88

88:                                               ; preds = %70, %312
  %89 = load i32, ptr %3, align 4
  %90 = add nsw i32 %89, 1
  store i32 %90, ptr %3, align 4
  %91 = load ptr, ptr %13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %45, ptr align 4 %6, i64 96, i1 false)
  call void @transform_cube(ptr dead_on_unwind writable sret(%struct.cube_t) align 4 %44, ptr noundef %45, ptr noundef %91)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %6, ptr align 4 %44, i64 96, i1 false)
  %92 = load ptr, ptr @stdscr, align 8
  %93 = call i32 @"\01_wclear$NCURSES60"(ptr noundef %92)
  %94 = load ptr, ptr @stdscr, align 8
  %95 = call i32 @wmove(ptr noundef %94, i32 noundef 0, i32 noundef 0)
  %96 = load i32, ptr %3, align 4
  %97 = call i32 (ptr, ...) @"\01_printw$NCURSES60"(ptr noundef @.str, i32 noundef %96)
  %98 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 0
  %99 = getelementptr inbounds nuw %struct.vector_t, ptr %98, i32 0, i32 0
  %100 = load float, ptr %99, align 4
  %101 = load float, ptr %16, align 4
  %102 = fmul float %100, %101
  %103 = fptosi float %102 to i32
  %104 = load i32, ptr %18, align 4
  %105 = add nsw i32 %103, %104
  store i32 %105, ptr %28, align 4
  %106 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 0
  %107 = getelementptr inbounds nuw %struct.vector_t, ptr %106, i32 0, i32 1
  %108 = load float, ptr %107, align 4
  %109 = load float, ptr %17, align 4
  %110 = fmul float %108, %109
  %111 = fptosi float %110 to i32
  %112 = load i32, ptr %19, align 4
  %113 = add nsw i32 %111, %112
  store i32 %113, ptr %29, align 4
  %114 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 1
  %115 = getelementptr inbounds nuw %struct.vector_t, ptr %114, i32 0, i32 0
  %116 = load float, ptr %115, align 4
  %117 = load float, ptr %16, align 4
  %118 = fmul float %116, %117
  %119 = fptosi float %118 to i32
  %120 = load i32, ptr %18, align 4
  %121 = add nsw i32 %119, %120
  store i32 %121, ptr %30, align 4
  %122 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 1
  %123 = getelementptr inbounds nuw %struct.vector_t, ptr %122, i32 0, i32 1
  %124 = load float, ptr %123, align 4
  %125 = load float, ptr %17, align 4
  %126 = fmul float %124, %125
  %127 = fptosi float %126 to i32
  %128 = load i32, ptr %19, align 4
  %129 = add nsw i32 %127, %128
  store i32 %129, ptr %31, align 4
  %130 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 2
  %131 = getelementptr inbounds nuw %struct.vector_t, ptr %130, i32 0, i32 0
  %132 = load float, ptr %131, align 4
  %133 = load float, ptr %16, align 4
  %134 = fmul float %132, %133
  %135 = fptosi float %134 to i32
  %136 = load i32, ptr %18, align 4
  %137 = add nsw i32 %135, %136
  store i32 %137, ptr %32, align 4
  %138 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 2
  %139 = getelementptr inbounds nuw %struct.vector_t, ptr %138, i32 0, i32 1
  %140 = load float, ptr %139, align 4
  %141 = load float, ptr %17, align 4
  %142 = fmul float %140, %141
  %143 = fptosi float %142 to i32
  %144 = load i32, ptr %19, align 4
  %145 = add nsw i32 %143, %144
  store i32 %145, ptr %33, align 4
  %146 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 3
  %147 = getelementptr inbounds nuw %struct.vector_t, ptr %146, i32 0, i32 0
  %148 = load float, ptr %147, align 4
  %149 = load float, ptr %16, align 4
  %150 = fmul float %148, %149
  %151 = fptosi float %150 to i32
  %152 = load i32, ptr %18, align 4
  %153 = add nsw i32 %151, %152
  store i32 %153, ptr %34, align 4
  %154 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 3
  %155 = getelementptr inbounds nuw %struct.vector_t, ptr %154, i32 0, i32 1
  %156 = load float, ptr %155, align 4
  %157 = load float, ptr %17, align 4
  %158 = fmul float %156, %157
  %159 = fptosi float %158 to i32
  %160 = load i32, ptr %19, align 4
  %161 = add nsw i32 %159, %160
  store i32 %161, ptr %35, align 4
  %162 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 4
  %163 = getelementptr inbounds nuw %struct.vector_t, ptr %162, i32 0, i32 0
  %164 = load float, ptr %163, align 4
  %165 = load float, ptr %16, align 4
  %166 = fmul float %164, %165
  %167 = fptosi float %166 to i32
  %168 = load i32, ptr %18, align 4
  %169 = add nsw i32 %167, %168
  store i32 %169, ptr %36, align 4
  %170 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 4
  %171 = getelementptr inbounds nuw %struct.vector_t, ptr %170, i32 0, i32 1
  %172 = load float, ptr %171, align 4
  %173 = load float, ptr %17, align 4
  %174 = fmul float %172, %173
  %175 = fptosi float %174 to i32
  %176 = load i32, ptr %19, align 4
  %177 = add nsw i32 %175, %176
  store i32 %177, ptr %37, align 4
  %178 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 5
  %179 = getelementptr inbounds nuw %struct.vector_t, ptr %178, i32 0, i32 0
  %180 = load float, ptr %179, align 4
  %181 = load float, ptr %16, align 4
  %182 = fmul float %180, %181
  %183 = fptosi float %182 to i32
  %184 = load i32, ptr %18, align 4
  %185 = add nsw i32 %183, %184
  store i32 %185, ptr %38, align 4
  %186 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 5
  %187 = getelementptr inbounds nuw %struct.vector_t, ptr %186, i32 0, i32 1
  %188 = load float, ptr %187, align 4
  %189 = load float, ptr %17, align 4
  %190 = fmul float %188, %189
  %191 = fptosi float %190 to i32
  %192 = load i32, ptr %19, align 4
  %193 = add nsw i32 %191, %192
  store i32 %193, ptr %39, align 4
  %194 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 6
  %195 = getelementptr inbounds nuw %struct.vector_t, ptr %194, i32 0, i32 0
  %196 = load float, ptr %195, align 4
  %197 = load float, ptr %16, align 4
  %198 = fmul float %196, %197
  %199 = fptosi float %198 to i32
  %200 = load i32, ptr %18, align 4
  %201 = add nsw i32 %199, %200
  store i32 %201, ptr %40, align 4
  %202 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 6
  %203 = getelementptr inbounds nuw %struct.vector_t, ptr %202, i32 0, i32 1
  %204 = load float, ptr %203, align 4
  %205 = load float, ptr %17, align 4
  %206 = fmul float %204, %205
  %207 = fptosi float %206 to i32
  %208 = load i32, ptr %19, align 4
  %209 = add nsw i32 %207, %208
  store i32 %209, ptr %41, align 4
  %210 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 7
  %211 = getelementptr inbounds nuw %struct.vector_t, ptr %210, i32 0, i32 0
  %212 = load float, ptr %211, align 4
  %213 = load float, ptr %16, align 4
  %214 = fmul float %212, %213
  %215 = fptosi float %214 to i32
  %216 = load i32, ptr %18, align 4
  %217 = add nsw i32 %215, %216
  store i32 %217, ptr %42, align 4
  %218 = getelementptr inbounds nuw %struct.cube_t, ptr %6, i32 0, i32 7
  %219 = getelementptr inbounds nuw %struct.vector_t, ptr %218, i32 0, i32 1
  %220 = load float, ptr %219, align 4
  %221 = load float, ptr %17, align 4
  %222 = fmul float %220, %221
  %223 = fptosi float %222 to i32
  %224 = load i32, ptr %19, align 4
  %225 = add nsw i32 %223, %224
  store i32 %225, ptr %43, align 4
  %226 = load i32, ptr %28, align 4
  %227 = load i32, ptr %29, align 4
  %228 = load i32, ptr %30, align 4
  %229 = load i32, ptr %31, align 4
  call void @line(i32 noundef %226, i32 noundef %227, i32 noundef %228, i32 noundef %229)
  %230 = load i32, ptr %30, align 4
  %231 = load i32, ptr %31, align 4
  %232 = load i32, ptr %34, align 4
  %233 = load i32, ptr %35, align 4
  call void @line(i32 noundef %230, i32 noundef %231, i32 noundef %232, i32 noundef %233)
  %234 = load i32, ptr %34, align 4
  %235 = load i32, ptr %35, align 4
  %236 = load i32, ptr %32, align 4
  %237 = load i32, ptr %33, align 4
  call void @line(i32 noundef %234, i32 noundef %235, i32 noundef %236, i32 noundef %237)
  %238 = load i32, ptr %32, align 4
  %239 = load i32, ptr %33, align 4
  %240 = load i32, ptr %28, align 4
  %241 = load i32, ptr %29, align 4
  call void @line(i32 noundef %238, i32 noundef %239, i32 noundef %240, i32 noundef %241)
  %242 = load i32, ptr %36, align 4
  %243 = load i32, ptr %37, align 4
  %244 = load i32, ptr %38, align 4
  %245 = load i32, ptr %39, align 4
  call void @line(i32 noundef %242, i32 noundef %243, i32 noundef %244, i32 noundef %245)
  %246 = load i32, ptr %38, align 4
  %247 = load i32, ptr %39, align 4
  %248 = load i32, ptr %42, align 4
  %249 = load i32, ptr %43, align 4
  call void @line(i32 noundef %246, i32 noundef %247, i32 noundef %248, i32 noundef %249)
  %250 = load i32, ptr %42, align 4
  %251 = load i32, ptr %43, align 4
  %252 = load i32, ptr %40, align 4
  %253 = load i32, ptr %41, align 4
  call void @line(i32 noundef %250, i32 noundef %251, i32 noundef %252, i32 noundef %253)
  %254 = load i32, ptr %40, align 4
  %255 = load i32, ptr %41, align 4
  %256 = load i32, ptr %36, align 4
  %257 = load i32, ptr %37, align 4
  call void @line(i32 noundef %254, i32 noundef %255, i32 noundef %256, i32 noundef %257)
  %258 = load i32, ptr %28, align 4
  %259 = load i32, ptr %29, align 4
  %260 = load i32, ptr %36, align 4
  %261 = load i32, ptr %37, align 4
  call void @line(i32 noundef %258, i32 noundef %259, i32 noundef %260, i32 noundef %261)
  %262 = load i32, ptr %30, align 4
  %263 = load i32, ptr %31, align 4
  %264 = load i32, ptr %38, align 4
  %265 = load i32, ptr %39, align 4
  call void @line(i32 noundef %262, i32 noundef %263, i32 noundef %264, i32 noundef %265)
  %266 = load i32, ptr %32, align 4
  %267 = load i32, ptr %33, align 4
  %268 = load i32, ptr %40, align 4
  %269 = load i32, ptr %41, align 4
  call void @line(i32 noundef %266, i32 noundef %267, i32 noundef %268, i32 noundef %269)
  %270 = load i32, ptr %34, align 4
  %271 = load i32, ptr %35, align 4
  %272 = load i32, ptr %42, align 4
  %273 = load i32, ptr %43, align 4
  call void @line(i32 noundef %270, i32 noundef %271, i32 noundef %272, i32 noundef %273)
  %274 = load ptr, ptr @stdscr, align 8
  %275 = call i32 @"\01_wrefresh$NCURSES60"(ptr noundef %274)
  %276 = load ptr, ptr @stdscr, align 8
  %277 = call i32 @"\01_wgetch$NCURSES60"(ptr noundef %276)
  store i32 %277, ptr %2, align 4
  %278 = load i32, ptr %2, align 4
  %279 = icmp eq i32 %278, 119
  br i1 %279, label %280, label %282

280:                                              ; preds = %88
  %281 = getelementptr inbounds [3 x [3 x float]], ptr %10, i64 0, i64 0
  store ptr %281, ptr %13, align 8
  br label %312

282:                                              ; preds = %88
  %283 = load i32, ptr %2, align 4
  %284 = icmp eq i32 %283, 115
  br i1 %284, label %285, label %287

285:                                              ; preds = %282
  %286 = getelementptr inbounds [3 x [3 x float]], ptr %7, i64 0, i64 0
  store ptr %286, ptr %13, align 8
  br label %311

287:                                              ; preds = %282
  %288 = load i32, ptr %2, align 4
  %289 = icmp eq i32 %288, 97
  br i1 %289, label %290, label %292

290:                                              ; preds = %287
  %291 = getelementptr inbounds [3 x [3 x float]], ptr %8, i64 0, i64 0
  store ptr %291, ptr %13, align 8
  br label %310

292:                                              ; preds = %287
  %293 = load i32, ptr %2, align 4
  %294 = icmp eq i32 %293, 100
  br i1 %294, label %295, label %297

295:                                              ; preds = %292
  %296 = getelementptr inbounds [3 x [3 x float]], ptr %11, i64 0, i64 0
  store ptr %296, ptr %13, align 8
  br label %309

297:                                              ; preds = %292
  %298 = load i32, ptr %2, align 4
  %299 = icmp eq i32 %298, 101
  br i1 %299, label %300, label %302

300:                                              ; preds = %297
  %301 = getelementptr inbounds [3 x [3 x float]], ptr %9, i64 0, i64 0
  store ptr %301, ptr %13, align 8
  br label %308

302:                                              ; preds = %297
  %303 = load i32, ptr %2, align 4
  %304 = icmp eq i32 %303, 113
  br i1 %304, label %305, label %307

305:                                              ; preds = %302
  %306 = getelementptr inbounds [3 x [3 x float]], ptr %12, i64 0, i64 0
  store ptr %306, ptr %13, align 8
  br label %307

307:                                              ; preds = %305, %302
  br label %308

308:                                              ; preds = %307, %300
  br label %309

309:                                              ; preds = %308, %295
  br label %310

310:                                              ; preds = %309, %290
  br label %311

311:                                              ; preds = %310, %285
  br label %312

312:                                              ; preds = %311, %280
  br label %88
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

declare ptr @"\01_initscr$NCURSES60"() #2

declare i32 @noecho() #2

declare i32 @cbreak() #2

declare void @wtimeout(ptr noundef, i32 noundef) #2

declare i32 @curs_set(i32 noundef) #2

declare i32 @getmaxy(ptr noundef) #2

declare i32 @getmaxx(ptr noundef) #2

declare i32 @"\01_wclear$NCURSES60"(ptr noundef) #2

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @rotate_x(ptr noundef %0, float noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca float, align 4
  store ptr %0, ptr %3, align 8
  store float %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds [3 x float], ptr %5, i64 0
  %7 = getelementptr inbounds [3 x float], ptr %6, i64 0, i64 0
  store float 1.000000e+00, ptr %7, align 4
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds [3 x float], ptr %8, i64 0
  %10 = getelementptr inbounds [3 x float], ptr %9, i64 0, i64 1
  store float 0.000000e+00, ptr %10, align 4
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds [3 x float], ptr %11, i64 0
  %13 = getelementptr inbounds [3 x float], ptr %12, i64 0, i64 2
  store float 0.000000e+00, ptr %13, align 4
  %14 = load ptr, ptr %3, align 8
  %15 = getelementptr inbounds [3 x float], ptr %14, i64 1
  %16 = getelementptr inbounds [3 x float], ptr %15, i64 0, i64 0
  store float 0.000000e+00, ptr %16, align 4
  %17 = load float, ptr %4, align 4
  %18 = call float @mcos(float noundef %17)
  %19 = load ptr, ptr %3, align 8
  %20 = getelementptr inbounds [3 x float], ptr %19, i64 1
  %21 = getelementptr inbounds [3 x float], ptr %20, i64 0, i64 1
  store float %18, ptr %21, align 4
  %22 = load float, ptr %4, align 4
  %23 = call float @msin(float noundef %22)
  %24 = fneg float %23
  %25 = load ptr, ptr %3, align 8
  %26 = getelementptr inbounds [3 x float], ptr %25, i64 1
  %27 = getelementptr inbounds [3 x float], ptr %26, i64 0, i64 2
  store float %24, ptr %27, align 4
  %28 = load ptr, ptr %3, align 8
  %29 = getelementptr inbounds [3 x float], ptr %28, i64 2
  %30 = getelementptr inbounds [3 x float], ptr %29, i64 0, i64 0
  store float 0.000000e+00, ptr %30, align 4
  %31 = load float, ptr %4, align 4
  %32 = call float @msin(float noundef %31)
  %33 = load ptr, ptr %3, align 8
  %34 = getelementptr inbounds [3 x float], ptr %33, i64 2
  %35 = getelementptr inbounds [3 x float], ptr %34, i64 0, i64 1
  store float %32, ptr %35, align 4
  %36 = load float, ptr %4, align 4
  %37 = call float @mcos(float noundef %36)
  %38 = load ptr, ptr %3, align 8
  %39 = getelementptr inbounds [3 x float], ptr %38, i64 2
  %40 = getelementptr inbounds [3 x float], ptr %39, i64 0, i64 2
  store float %37, ptr %40, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @rotate_y(ptr noundef %0, float noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca float, align 4
  store ptr %0, ptr %3, align 8
  store float %1, ptr %4, align 4
  %5 = load float, ptr %4, align 4
  %6 = call float @mcos(float noundef %5)
  %7 = load ptr, ptr %3, align 8
  %8 = getelementptr inbounds [3 x float], ptr %7, i64 0
  %9 = getelementptr inbounds [3 x float], ptr %8, i64 0, i64 0
  store float %6, ptr %9, align 4
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds [3 x float], ptr %10, i64 0
  %12 = getelementptr inbounds [3 x float], ptr %11, i64 0, i64 1
  store float 0.000000e+00, ptr %12, align 4
  %13 = load float, ptr %4, align 4
  %14 = call float @msin(float noundef %13)
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds [3 x float], ptr %15, i64 0
  %17 = getelementptr inbounds [3 x float], ptr %16, i64 0, i64 2
  store float %14, ptr %17, align 4
  %18 = load ptr, ptr %3, align 8
  %19 = getelementptr inbounds [3 x float], ptr %18, i64 1
  %20 = getelementptr inbounds [3 x float], ptr %19, i64 0, i64 0
  store float 0.000000e+00, ptr %20, align 4
  %21 = load ptr, ptr %3, align 8
  %22 = getelementptr inbounds [3 x float], ptr %21, i64 1
  %23 = getelementptr inbounds [3 x float], ptr %22, i64 0, i64 1
  store float 1.000000e+00, ptr %23, align 4
  %24 = load ptr, ptr %3, align 8
  %25 = getelementptr inbounds [3 x float], ptr %24, i64 1
  %26 = getelementptr inbounds [3 x float], ptr %25, i64 0, i64 2
  store float 0.000000e+00, ptr %26, align 4
  %27 = load float, ptr %4, align 4
  %28 = call float @msin(float noundef %27)
  %29 = fneg float %28
  %30 = load ptr, ptr %3, align 8
  %31 = getelementptr inbounds [3 x float], ptr %30, i64 2
  %32 = getelementptr inbounds [3 x float], ptr %31, i64 0, i64 0
  store float %29, ptr %32, align 4
  %33 = load ptr, ptr %3, align 8
  %34 = getelementptr inbounds [3 x float], ptr %33, i64 2
  %35 = getelementptr inbounds [3 x float], ptr %34, i64 0, i64 1
  store float 0.000000e+00, ptr %35, align 4
  %36 = load float, ptr %4, align 4
  %37 = call float @mcos(float noundef %36)
  %38 = load ptr, ptr %3, align 8
  %39 = getelementptr inbounds [3 x float], ptr %38, i64 2
  %40 = getelementptr inbounds [3 x float], ptr %39, i64 0, i64 2
  store float %37, ptr %40, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @rotate_z(ptr noundef %0, float noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca float, align 4
  store ptr %0, ptr %3, align 8
  store float %1, ptr %4, align 4
  %5 = load float, ptr %4, align 4
  %6 = call float @mcos(float noundef %5)
  %7 = load ptr, ptr %3, align 8
  %8 = getelementptr inbounds [3 x float], ptr %7, i64 0
  %9 = getelementptr inbounds [3 x float], ptr %8, i64 0, i64 0
  store float %6, ptr %9, align 4
  %10 = load float, ptr %4, align 4
  %11 = call float @msin(float noundef %10)
  %12 = fneg float %11
  %13 = load ptr, ptr %3, align 8
  %14 = getelementptr inbounds [3 x float], ptr %13, i64 0
  %15 = getelementptr inbounds [3 x float], ptr %14, i64 0, i64 1
  store float %12, ptr %15, align 4
  %16 = load ptr, ptr %3, align 8
  %17 = getelementptr inbounds [3 x float], ptr %16, i64 0
  %18 = getelementptr inbounds [3 x float], ptr %17, i64 0, i64 2
  store float 0.000000e+00, ptr %18, align 4
  %19 = load float, ptr %4, align 4
  %20 = call float @msin(float noundef %19)
  %21 = load ptr, ptr %3, align 8
  %22 = getelementptr inbounds [3 x float], ptr %21, i64 1
  %23 = getelementptr inbounds [3 x float], ptr %22, i64 0, i64 0
  store float %20, ptr %23, align 4
  %24 = load float, ptr %4, align 4
  %25 = call float @mcos(float noundef %24)
  %26 = load ptr, ptr %3, align 8
  %27 = getelementptr inbounds [3 x float], ptr %26, i64 1
  %28 = getelementptr inbounds [3 x float], ptr %27, i64 0, i64 1
  store float %25, ptr %28, align 4
  %29 = load ptr, ptr %3, align 8
  %30 = getelementptr inbounds [3 x float], ptr %29, i64 1
  %31 = getelementptr inbounds [3 x float], ptr %30, i64 0, i64 2
  store float 0.000000e+00, ptr %31, align 4
  %32 = load ptr, ptr %3, align 8
  %33 = getelementptr inbounds [3 x float], ptr %32, i64 2
  %34 = getelementptr inbounds [3 x float], ptr %33, i64 0, i64 0
  store float 0.000000e+00, ptr %34, align 4
  %35 = load ptr, ptr %3, align 8
  %36 = getelementptr inbounds [3 x float], ptr %35, i64 2
  %37 = getelementptr inbounds [3 x float], ptr %36, i64 0, i64 1
  store float 0.000000e+00, ptr %37, align 4
  %38 = load ptr, ptr %3, align 8
  %39 = getelementptr inbounds [3 x float], ptr %38, i64 2
  %40 = getelementptr inbounds [3 x float], ptr %39, i64 0, i64 2
  store float 1.000000e+00, ptr %40, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @transform_cube(ptr dead_on_unwind noalias writable sret(%struct.cube_t) align 4 %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca %struct.vector_t, align 4
  %7 = alloca %struct.vector_t, align 4
  %8 = alloca %struct.vector_t, align 4
  %9 = alloca %struct.vector_t, align 4
  %10 = alloca %struct.vector_t, align 4
  %11 = alloca %struct.vector_t, align 4
  %12 = alloca %struct.vector_t, align 4
  %13 = alloca %struct.vector_t, align 4
  store ptr %1, ptr %4, align 8
  store ptr %2, ptr %5, align 8
  %14 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 0
  %15 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 0
  %16 = load ptr, ptr %5, align 8
  %17 = load [3 x float], ptr %15, align 4
  %18 = call %struct.vector_t @transform([3 x float] %17, ptr noundef %16)
  %19 = getelementptr inbounds nuw %struct.vector_t, ptr %6, i32 0, i32 0
  %20 = extractvalue %struct.vector_t %18, 0
  store float %20, ptr %19, align 4
  %21 = getelementptr inbounds nuw %struct.vector_t, ptr %6, i32 0, i32 1
  %22 = extractvalue %struct.vector_t %18, 1
  store float %22, ptr %21, align 4
  %23 = getelementptr inbounds nuw %struct.vector_t, ptr %6, i32 0, i32 2
  %24 = extractvalue %struct.vector_t %18, 2
  store float %24, ptr %23, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %14, ptr align 4 %6, i64 12, i1 false)
  %25 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 1
  %26 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 1
  %27 = load ptr, ptr %5, align 8
  %28 = load [3 x float], ptr %26, align 4
  %29 = call %struct.vector_t @transform([3 x float] %28, ptr noundef %27)
  %30 = getelementptr inbounds nuw %struct.vector_t, ptr %7, i32 0, i32 0
  %31 = extractvalue %struct.vector_t %29, 0
  store float %31, ptr %30, align 4
  %32 = getelementptr inbounds nuw %struct.vector_t, ptr %7, i32 0, i32 1
  %33 = extractvalue %struct.vector_t %29, 1
  store float %33, ptr %32, align 4
  %34 = getelementptr inbounds nuw %struct.vector_t, ptr %7, i32 0, i32 2
  %35 = extractvalue %struct.vector_t %29, 2
  store float %35, ptr %34, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %25, ptr align 4 %7, i64 12, i1 false)
  %36 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 2
  %37 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 2
  %38 = load ptr, ptr %5, align 8
  %39 = load [3 x float], ptr %37, align 4
  %40 = call %struct.vector_t @transform([3 x float] %39, ptr noundef %38)
  %41 = getelementptr inbounds nuw %struct.vector_t, ptr %8, i32 0, i32 0
  %42 = extractvalue %struct.vector_t %40, 0
  store float %42, ptr %41, align 4
  %43 = getelementptr inbounds nuw %struct.vector_t, ptr %8, i32 0, i32 1
  %44 = extractvalue %struct.vector_t %40, 1
  store float %44, ptr %43, align 4
  %45 = getelementptr inbounds nuw %struct.vector_t, ptr %8, i32 0, i32 2
  %46 = extractvalue %struct.vector_t %40, 2
  store float %46, ptr %45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %36, ptr align 4 %8, i64 12, i1 false)
  %47 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 3
  %48 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 3
  %49 = load ptr, ptr %5, align 8
  %50 = load [3 x float], ptr %48, align 4
  %51 = call %struct.vector_t @transform([3 x float] %50, ptr noundef %49)
  %52 = getelementptr inbounds nuw %struct.vector_t, ptr %9, i32 0, i32 0
  %53 = extractvalue %struct.vector_t %51, 0
  store float %53, ptr %52, align 4
  %54 = getelementptr inbounds nuw %struct.vector_t, ptr %9, i32 0, i32 1
  %55 = extractvalue %struct.vector_t %51, 1
  store float %55, ptr %54, align 4
  %56 = getelementptr inbounds nuw %struct.vector_t, ptr %9, i32 0, i32 2
  %57 = extractvalue %struct.vector_t %51, 2
  store float %57, ptr %56, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %47, ptr align 4 %9, i64 12, i1 false)
  %58 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 4
  %59 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 4
  %60 = load ptr, ptr %5, align 8
  %61 = load [3 x float], ptr %59, align 4
  %62 = call %struct.vector_t @transform([3 x float] %61, ptr noundef %60)
  %63 = getelementptr inbounds nuw %struct.vector_t, ptr %10, i32 0, i32 0
  %64 = extractvalue %struct.vector_t %62, 0
  store float %64, ptr %63, align 4
  %65 = getelementptr inbounds nuw %struct.vector_t, ptr %10, i32 0, i32 1
  %66 = extractvalue %struct.vector_t %62, 1
  store float %66, ptr %65, align 4
  %67 = getelementptr inbounds nuw %struct.vector_t, ptr %10, i32 0, i32 2
  %68 = extractvalue %struct.vector_t %62, 2
  store float %68, ptr %67, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %58, ptr align 4 %10, i64 12, i1 false)
  %69 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 5
  %70 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 5
  %71 = load ptr, ptr %5, align 8
  %72 = load [3 x float], ptr %70, align 4
  %73 = call %struct.vector_t @transform([3 x float] %72, ptr noundef %71)
  %74 = getelementptr inbounds nuw %struct.vector_t, ptr %11, i32 0, i32 0
  %75 = extractvalue %struct.vector_t %73, 0
  store float %75, ptr %74, align 4
  %76 = getelementptr inbounds nuw %struct.vector_t, ptr %11, i32 0, i32 1
  %77 = extractvalue %struct.vector_t %73, 1
  store float %77, ptr %76, align 4
  %78 = getelementptr inbounds nuw %struct.vector_t, ptr %11, i32 0, i32 2
  %79 = extractvalue %struct.vector_t %73, 2
  store float %79, ptr %78, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %69, ptr align 4 %11, i64 12, i1 false)
  %80 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 6
  %81 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 6
  %82 = load ptr, ptr %5, align 8
  %83 = load [3 x float], ptr %81, align 4
  %84 = call %struct.vector_t @transform([3 x float] %83, ptr noundef %82)
  %85 = getelementptr inbounds nuw %struct.vector_t, ptr %12, i32 0, i32 0
  %86 = extractvalue %struct.vector_t %84, 0
  store float %86, ptr %85, align 4
  %87 = getelementptr inbounds nuw %struct.vector_t, ptr %12, i32 0, i32 1
  %88 = extractvalue %struct.vector_t %84, 1
  store float %88, ptr %87, align 4
  %89 = getelementptr inbounds nuw %struct.vector_t, ptr %12, i32 0, i32 2
  %90 = extractvalue %struct.vector_t %84, 2
  store float %90, ptr %89, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %80, ptr align 4 %12, i64 12, i1 false)
  %91 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 7
  %92 = getelementptr inbounds nuw %struct.cube_t, ptr %1, i32 0, i32 7
  %93 = load ptr, ptr %5, align 8
  %94 = load [3 x float], ptr %92, align 4
  %95 = call %struct.vector_t @transform([3 x float] %94, ptr noundef %93)
  %96 = getelementptr inbounds nuw %struct.vector_t, ptr %13, i32 0, i32 0
  %97 = extractvalue %struct.vector_t %95, 0
  store float %97, ptr %96, align 4
  %98 = getelementptr inbounds nuw %struct.vector_t, ptr %13, i32 0, i32 1
  %99 = extractvalue %struct.vector_t %95, 1
  store float %99, ptr %98, align 4
  %100 = getelementptr inbounds nuw %struct.vector_t, ptr %13, i32 0, i32 2
  %101 = extractvalue %struct.vector_t %95, 2
  store float %101, ptr %100, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %91, ptr align 4 %13, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %0, ptr align 4 %1, i64 96, i1 false)
  ret void
}

declare i32 @wmove(ptr noundef, i32 noundef, i32 noundef) #2

declare i32 @"\01_printw$NCURSES60"(ptr noundef, ...) #2

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @line(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 {
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  store i32 %0, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  store i32 %3, ptr %8, align 4
  %20 = load i32, ptr %5, align 4
  %21 = load i32, ptr %7, align 4
  %22 = sub nsw i32 %20, %21
  store i32 %22, ptr %12, align 4
  %23 = load i32, ptr %6, align 4
  %24 = load i32, ptr %8, align 4
  %25 = sub nsw i32 %23, %24
  store i32 %25, ptr %16, align 4
  %26 = load i32, ptr %12, align 4
  %27 = icmp slt i32 %26, 0
  br i1 %27, label %28, label %31

28:                                               ; preds = %4
  %29 = load i32, ptr %12, align 4
  %30 = sub nsw i32 0, %29
  store i32 %30, ptr %13, align 4
  store i32 1, ptr %14, align 4
  br label %33

31:                                               ; preds = %4
  %32 = load i32, ptr %12, align 4
  store i32 %32, ptr %13, align 4
  store i32 -1, ptr %14, align 4
  br label %33

33:                                               ; preds = %31, %28
  %34 = load i32, ptr %16, align 4
  %35 = icmp slt i32 %34, 0
  br i1 %35, label %36, label %39

36:                                               ; preds = %33
  %37 = load i32, ptr %16, align 4
  %38 = sub nsw i32 0, %37
  store i32 %38, ptr %17, align 4
  store i32 1, ptr %18, align 4
  br label %41

39:                                               ; preds = %33
  %40 = load i32, ptr %16, align 4
  store i32 %40, ptr %17, align 4
  store i32 -1, ptr %18, align 4
  br label %41

41:                                               ; preds = %39, %36
  %42 = load i32, ptr %13, align 4
  %43 = icmp ne i32 %42, 0
  br i1 %43, label %44, label %48

44:                                               ; preds = %41
  %45 = load i32, ptr %13, align 4
  %46 = sub nsw i32 %45, 1
  %47 = sdiv i32 %46, 2
  store i32 %47, ptr %15, align 4
  br label %49

48:                                               ; preds = %41
  store i32 0, ptr %15, align 4
  br label %49

49:                                               ; preds = %48, %44
  %50 = load i32, ptr %17, align 4
  %51 = icmp ne i32 %50, 0
  br i1 %51, label %52, label %56

52:                                               ; preds = %49
  %53 = load i32, ptr %17, align 4
  %54 = sub nsw i32 %53, 1
  %55 = sdiv i32 %54, 2
  store i32 %55, ptr %19, align 4
  br label %57

56:                                               ; preds = %49
  store i32 0, ptr %19, align 4
  br label %57

57:                                               ; preds = %56, %52
  %58 = load i32, ptr %12, align 4
  %59 = icmp sgt i32 %58, 0
  br i1 %59, label %60, label %63

60:                                               ; preds = %57
  %61 = load i32, ptr %19, align 4
  %62 = sub nsw i32 0, %61
  store i32 %62, ptr %19, align 4
  br label %63

63:                                               ; preds = %60, %57
  %64 = load i32, ptr %16, align 4
  %65 = icmp sgt i32 %64, 0
  br i1 %65, label %66, label %69

66:                                               ; preds = %63
  %67 = load i32, ptr %15, align 4
  %68 = sub nsw i32 0, %67
  store i32 %68, ptr %15, align 4
  br label %69

69:                                               ; preds = %66, %63
  %70 = load i32, ptr %13, align 4
  %71 = load i32, ptr %17, align 4
  %72 = icmp sgt i32 %70, %71
  br i1 %72, label %73, label %99

73:                                               ; preds = %69
  store i32 0, ptr %11, align 4
  br label %74

74:                                               ; preds = %78, %73
  %75 = load i32, ptr %5, align 4
  %76 = load i32, ptr %7, align 4
  %77 = icmp ne i32 %75, %76
  br i1 %77, label %78, label %98

78:                                               ; preds = %74
  %79 = load ptr, ptr @stdscr, align 8
  %80 = load i32, ptr %6, align 4
  %81 = load i32, ptr %11, align 4
  %82 = load i32, ptr %16, align 4
  %83 = mul nsw i32 %81, %82
  %84 = load i32, ptr %15, align 4
  %85 = add nsw i32 %83, %84
  %86 = load i32, ptr %13, align 4
  %87 = sdiv i32 %85, %86
  %88 = add nsw i32 %80, %87
  %89 = load i32, ptr %5, align 4
  %90 = call i32 @wmove(ptr noundef %79, i32 noundef %88, i32 noundef %89)
  %91 = load ptr, ptr @stdscr, align 8
  %92 = call i32 @"\01_waddch$NCURSES60"(ptr noundef %91, i32 noundef 46)
  %93 = load i32, ptr %14, align 4
  %94 = load i32, ptr %5, align 4
  %95 = add nsw i32 %94, %93
  store i32 %95, ptr %5, align 4
  %96 = load i32, ptr %11, align 4
  %97 = add nsw i32 %96, -1
  store i32 %97, ptr %11, align 4
  br label %74

98:                                               ; preds = %74
  br label %125

99:                                               ; preds = %69
  store i32 0, ptr %11, align 4
  br label %100

100:                                              ; preds = %104, %99
  %101 = load i32, ptr %6, align 4
  %102 = load i32, ptr %8, align 4
  %103 = icmp ne i32 %101, %102
  br i1 %103, label %104, label %124

104:                                              ; preds = %100
  %105 = load ptr, ptr @stdscr, align 8
  %106 = load i32, ptr %6, align 4
  %107 = load i32, ptr %5, align 4
  %108 = load i32, ptr %11, align 4
  %109 = load i32, ptr %12, align 4
  %110 = mul nsw i32 %108, %109
  %111 = load i32, ptr %19, align 4
  %112 = add nsw i32 %110, %111
  %113 = load i32, ptr %17, align 4
  %114 = sdiv i32 %112, %113
  %115 = add nsw i32 %107, %114
  %116 = call i32 @wmove(ptr noundef %105, i32 noundef %106, i32 noundef %115)
  %117 = load ptr, ptr @stdscr, align 8
  %118 = call i32 @"\01_waddch$NCURSES60"(ptr noundef %117, i32 noundef 46)
  %119 = load i32, ptr %18, align 4
  %120 = load i32, ptr %6, align 4
  %121 = add nsw i32 %120, %119
  store i32 %121, ptr %6, align 4
  %122 = load i32, ptr %11, align 4
  %123 = add nsw i32 %122, -1
  store i32 %123, ptr %11, align 4
  br label %100

124:                                              ; preds = %100
  br label %125

125:                                              ; preds = %124, %98
  ret void
}

declare i32 @"\01_wrefresh$NCURSES60"(ptr noundef) #2

declare i32 @"\01_wgetch$NCURSES60"(ptr noundef) #2

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define %struct.vector_t @transform([3 x float] %0, ptr noundef %1) #0 {
  %3 = alloca %struct.vector_t, align 4
  %4 = alloca %struct.vector_t, align 4
  %5 = alloca ptr, align 8
  store [3 x float] %0, ptr %4, align 4
  store ptr %1, ptr %5, align 8
  %6 = getelementptr inbounds nuw %struct.vector_t, ptr %4, i32 0, i32 0
  %7 = load float, ptr %6, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds [3 x float], ptr %8, i64 0
  %10 = getelementptr inbounds [3 x float], ptr %9, i64 0, i64 0
  %11 = load float, ptr %10, align 4
  %12 = fmul float %7, %11
  %13 = getelementptr inbounds nuw %struct.vector_t, ptr %4, i32 0, i32 1
  %14 = load float, ptr %13, align 4
  %15 = load ptr, ptr %5, align 8
  %16 = getelementptr inbounds [3 x float], ptr %15, i64 0
  %17 = getelementptr inbounds [3 x float], ptr %16, i64 0, i64 1
  %18 = load float, ptr %17, align 4
  %19 = fmul float %14, %18
  %20 = fadd float %12, %19
  %21 = getelementptr inbounds nuw %struct.vector_t, ptr %4, i32 0, i32 2
  %22 = load float, ptr %21, align 4
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds [3 x float], ptr %23, i64 0
  %25 = getelementptr inbounds [3 x float], ptr %24, i64 0, i64 2
  %26 = load float, ptr %25, align 4
  %27 = fmul float %22, %26
  %28 = fadd float %20, %27
  %29 = getelementptr inbounds nuw %struct.vector_t, ptr %3, i32 0, i32 0
  store float %28, ptr %29, align 4
  %30 = getelementptr inbounds nuw %struct.vector_t, ptr %4, i32 0, i32 0
  %31 = load float, ptr %30, align 4
  %32 = load ptr, ptr %5, align 8
  %33 = getelementptr inbounds [3 x float], ptr %32, i64 1
  %34 = getelementptr inbounds [3 x float], ptr %33, i64 0, i64 0
  %35 = load float, ptr %34, align 4
  %36 = fmul float %31, %35
  %37 = getelementptr inbounds nuw %struct.vector_t, ptr %4, i32 0, i32 1
  %38 = load float, ptr %37, align 4
  %39 = load ptr, ptr %5, align 8
  %40 = getelementptr inbounds [3 x float], ptr %39, i64 1
  %41 = getelementptr inbounds [3 x float], ptr %40, i64 0, i64 1
  %42 = load float, ptr %41, align 4
  %43 = fmul float %38, %42
  %44 = fadd float %36, %43
  %45 = getelementptr inbounds nuw %struct.vector_t, ptr %4, i32 0, i32 2
  %46 = load float, ptr %45, align 4
  %47 = load ptr, ptr %5, align 8
  %48 = getelementptr inbounds [3 x float], ptr %47, i64 1
  %49 = getelementptr inbounds [3 x float], ptr %48, i64 0, i64 2
  %50 = load float, ptr %49, align 4
  %51 = fmul float %46, %50
  %52 = fadd float %44, %51
  %53 = getelementptr inbounds nuw %struct.vector_t, ptr %3, i32 0, i32 1
  store float %52, ptr %53, align 4
  %54 = getelementptr inbounds nuw %struct.vector_t, ptr %4, i32 0, i32 0
  %55 = load float, ptr %54, align 4
  %56 = load ptr, ptr %5, align 8
  %57 = getelementptr inbounds [3 x float], ptr %56, i64 2
  %58 = getelementptr inbounds [3 x float], ptr %57, i64 0, i64 0
  %59 = load float, ptr %58, align 4
  %60 = fmul float %55, %59
  %61 = getelementptr inbounds nuw %struct.vector_t, ptr %4, i32 0, i32 1
  %62 = load float, ptr %61, align 4
  %63 = load ptr, ptr %5, align 8
  %64 = getelementptr inbounds [3 x float], ptr %63, i64 2
  %65 = getelementptr inbounds [3 x float], ptr %64, i64 0, i64 1
  %66 = load float, ptr %65, align 4
  %67 = fmul float %62, %66
  %68 = fadd float %60, %67
  %69 = getelementptr inbounds nuw %struct.vector_t, ptr %4, i32 0, i32 2
  %70 = load float, ptr %69, align 4
  %71 = load ptr, ptr %5, align 8
  %72 = getelementptr inbounds [3 x float], ptr %71, i64 2
  %73 = getelementptr inbounds [3 x float], ptr %72, i64 0, i64 2
  %74 = load float, ptr %73, align 4
  %75 = fmul float %70, %74
  %76 = fadd float %68, %75
  %77 = getelementptr inbounds nuw %struct.vector_t, ptr %3, i32 0, i32 2
  store float %76, ptr %77, align 4
  %78 = load %struct.vector_t, ptr %3, align 4
  ret %struct.vector_t %78
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define float @mcos(float noundef %0) #0 {
  %2 = alloca float, align 4
  store float %0, ptr %2, align 4
  %3 = load float, ptr %2, align 4
  %4 = fadd float %3, 0x3FF921FB60000000
  store float %4, ptr %2, align 4
  %5 = load float, ptr %2, align 4
  %6 = fcmp ogt float %5, 0x3FF921FB60000000
  br i1 %6, label %7, label %10

7:                                                ; preds = %1
  %8 = load float, ptr %2, align 4
  %9 = fsub float 0x400921FB60000000, %8
  store float %9, ptr %2, align 4
  br label %10

10:                                               ; preds = %7, %1
  %11 = load float, ptr %2, align 4
  %12 = call float @msin(float noundef %11)
  ret float %12
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define float @msin(float noundef %0) #0 {
  %2 = alloca float, align 4
  %3 = alloca float, align 4
  %4 = alloca float, align 4
  %5 = alloca float, align 4
  %6 = alloca float, align 4
  %7 = alloca float, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  store float %0, ptr %2, align 4
  %13 = load float, ptr %2, align 4
  %14 = load float, ptr %2, align 4
  %15 = fmul float %13, %14
  store float %15, ptr %3, align 4
  %16 = load float, ptr %3, align 4
  %17 = load float, ptr %3, align 4
  %18 = fmul float %16, %17
  store float %18, ptr %4, align 4
  %19 = load float, ptr %2, align 4
  %20 = load float, ptr %3, align 4
  %21 = fdiv float %20, 6.000000e+00
  %22 = fsub float 1.000000e+00, %21
  %23 = fmul float %19, %22
  store float %23, ptr %5, align 4
  %24 = load float, ptr %2, align 4
  %25 = load float, ptr %4, align 4
  %26 = fmul float %24, %25
  store float %26, ptr %6, align 4
  %27 = load float, ptr %6, align 4
  %28 = load float, ptr %3, align 4
  %29 = fdiv float %28, 4.200000e+01
  %30 = fsub float 1.000000e+00, %29
  %31 = fmul float %27, %30
  %32 = fdiv float %31, 1.200000e+02
  store float %32, ptr %7, align 4
  %33 = load float, ptr %6, align 4
  %34 = load float, ptr %4, align 4
  %35 = fmul float %33, %34
  store float %35, ptr %8, align 4
  %36 = load float, ptr %8, align 4
  %37 = load float, ptr %3, align 4
  %38 = fdiv float %37, 1.100000e+02
  %39 = fsub float 1.000000e+00, %38
  %40 = fmul float %36, %39
  %41 = fdiv float %40, 3.628800e+05
  store float %41, ptr %9, align 4
  %42 = load float, ptr %8, align 4
  %43 = load float, ptr %4, align 4
  %44 = fmul float %42, %43
  store float %44, ptr %10, align 4
  %45 = load float, ptr %10, align 4
  %46 = load float, ptr %3, align 4
  %47 = fdiv float %46, 2.100000e+02
  %48 = fsub float 1.000000e+00, %47
  %49 = fmul float %45, %48
  %50 = fdiv float %49, 0x41F7328CC0000000
  store float %50, ptr %11, align 4
  %51 = load float, ptr %11, align 4
  store float %51, ptr %12, align 4
  %52 = load float, ptr %9, align 4
  %53 = load float, ptr %12, align 4
  %54 = fadd float %53, %52
  store float %54, ptr %12, align 4
  %55 = load float, ptr %7, align 4
  %56 = load float, ptr %12, align 4
  %57 = fadd float %56, %55
  store float %57, ptr %12, align 4
  %58 = load float, ptr %5, align 4
  %59 = load float, ptr %12, align 4
  %60 = fadd float %59, %58
  store float %60, ptr %12, align 4
  %61 = load float, ptr %12, align 4
  ret float %61
}

declare i32 @"\01_waddch$NCURSES60"(ptr noundef, i32 noundef) #2

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
