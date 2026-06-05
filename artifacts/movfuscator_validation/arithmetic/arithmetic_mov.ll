; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/arithmetic/arithmetic.ll'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/arithmetic.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [11 x i8] c"\0Aaddition\0A\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"%d + %d = %d\0A\00", align 1
@.str.2 = private unnamed_addr constant [14 x i8] c"\0Asubtraction\0A\00", align 1
@.str.3 = private unnamed_addr constant [14 x i8] c"%d - %d = %d\0A\00", align 1
@.str.4 = private unnamed_addr constant [17 x i8] c"\0Amultiplication\0A\00", align 1
@.str.5 = private unnamed_addr constant [14 x i8] c"%d * %d = %d\0A\00", align 1
@.str.6 = private unnamed_addr constant [11 x i8] c"\0Adivision\0A\00", align 1
@.str.7 = private unnamed_addr constant [14 x i8] c"%d / %d = %d\0A\00", align 1
@.str.8 = private unnamed_addr constant [9 x i8] c"\0Amodulo\0A\00", align 1
@.str.9 = private unnamed_addr constant [15 x i8] c"%d %% %d = %d\0A\00", align 1
@.str.10 = private unnamed_addr constant [21 x i8] c"%08x %% %08x = %08x\0A\00", align 1
@.str.11 = private unnamed_addr constant [22 x i8] c"\0Adivision (unsigned)\0A\00", align 1
@.str.12 = private unnamed_addr constant [20 x i8] c"%08x / %08x = %08x\0A\00", align 1
@.str.13 = private unnamed_addr constant [20 x i8] c"\0Amodulo (unsigned)\0A\00", align 1
@arm_lite_block_table_main = private global [1 x ptr] [ptr @main]

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %8 = call i32 (ptr, ...) @printf(ptr noundef @.str)
  store i32 0, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %9 = load i32, ptr %2, align 4
  %10 = load i32, ptr %3, align 4
  %11 = add i32 %9, %10
  store i32 %11, ptr %4, align 4
  %12 = load i32, ptr %2, align 4
  %13 = load i32, ptr %3, align 4
  %14 = load i32, ptr %4, align 4
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %12, i32 noundef %13, i32 noundef %14)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %16 = load i32, ptr %2, align 4
  %17 = load i32, ptr %3, align 4
  %18 = add i32 %16, %17
  store i32 %18, ptr %4, align 4
  %19 = load i32, ptr %2, align 4
  %20 = load i32, ptr %3, align 4
  %21 = load i32, ptr %4, align 4
  %22 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %19, i32 noundef %20, i32 noundef %21)
  store i32 1, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %23 = load i32, ptr %2, align 4
  %24 = load i32, ptr %3, align 4
  %25 = add i32 %23, %24
  store i32 %25, ptr %4, align 4
  %26 = load i32, ptr %2, align 4
  %27 = load i32, ptr %3, align 4
  %28 = load i32, ptr %4, align 4
  %29 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %26, i32 noundef %27, i32 noundef %28)
  store i32 0, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %30 = load i32, ptr %2, align 4
  %31 = load i32, ptr %3, align 4
  %32 = add i32 %30, %31
  store i32 %32, ptr %4, align 4
  %33 = load i32, ptr %2, align 4
  %34 = load i32, ptr %3, align 4
  %35 = load i32, ptr %4, align 4
  %36 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %33, i32 noundef %34, i32 noundef %35)
  store i32 -2147483648, ptr %2, align 4
  store i32 -2147483648, ptr %3, align 4
  %37 = load i32, ptr %2, align 4
  %38 = load i32, ptr %3, align 4
  %39 = add i32 %37, %38
  store i32 %39, ptr %4, align 4
  %40 = load i32, ptr %2, align 4
  %41 = load i32, ptr %3, align 4
  %42 = load i32, ptr %4, align 4
  %43 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %40, i32 noundef %41, i32 noundef %42)
  store i32 2147483647, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %44 = load i32, ptr %2, align 4
  %45 = load i32, ptr %3, align 4
  %46 = add i32 %44, %45
  store i32 %46, ptr %4, align 4
  %47 = load i32, ptr %2, align 4
  %48 = load i32, ptr %3, align 4
  %49 = load i32, ptr %4, align 4
  %50 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %47, i32 noundef %48, i32 noundef %49)
  store i32 1, ptr %2, align 4
  store i32 2147483647, ptr %3, align 4
  %51 = load i32, ptr %2, align 4
  %52 = load i32, ptr %3, align 4
  %53 = add i32 %51, %52
  store i32 %53, ptr %4, align 4
  %54 = load i32, ptr %2, align 4
  %55 = load i32, ptr %3, align 4
  %56 = load i32, ptr %4, align 4
  %57 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %54, i32 noundef %55, i32 noundef %56)
  %58 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  store i32 0, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %59 = load i32, ptr %2, align 4
  %60 = load i32, ptr %3, align 4
  %61 = sub i32 %59, %60
  store i32 %61, ptr %4, align 4
  %62 = load i32, ptr %2, align 4
  %63 = load i32, ptr %3, align 4
  %64 = load i32, ptr %4, align 4
  %65 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %62, i32 noundef %63, i32 noundef %64)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %66 = load i32, ptr %2, align 4
  %67 = load i32, ptr %3, align 4
  %68 = sub i32 %66, %67
  store i32 %68, ptr %4, align 4
  %69 = load i32, ptr %2, align 4
  %70 = load i32, ptr %3, align 4
  %71 = load i32, ptr %4, align 4
  %72 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %69, i32 noundef %70, i32 noundef %71)
  store i32 1, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %73 = load i32, ptr %2, align 4
  %74 = load i32, ptr %3, align 4
  %75 = sub i32 %73, %74
  store i32 %75, ptr %4, align 4
  %76 = load i32, ptr %2, align 4
  %77 = load i32, ptr %3, align 4
  %78 = load i32, ptr %4, align 4
  %79 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %76, i32 noundef %77, i32 noundef %78)
  store i32 0, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %80 = load i32, ptr %2, align 4
  %81 = load i32, ptr %3, align 4
  %82 = sub i32 %80, %81
  store i32 %82, ptr %4, align 4
  %83 = load i32, ptr %2, align 4
  %84 = load i32, ptr %3, align 4
  %85 = load i32, ptr %4, align 4
  %86 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %83, i32 noundef %84, i32 noundef %85)
  %87 = call i32 (ptr, ...) @printf(ptr noundef @.str.4)
  store i32 0, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %88 = load i32, ptr %2, align 4
  %89 = load i32, ptr %3, align 4
  %90 = mul i32 %88, %89
  store i32 %90, ptr %4, align 4
  %91 = load i32, ptr %2, align 4
  %92 = load i32, ptr %3, align 4
  %93 = load i32, ptr %4, align 4
  %94 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %91, i32 noundef %92, i32 noundef %93)
  store i32 1, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %95 = load i32, ptr %2, align 4
  %96 = load i32, ptr %3, align 4
  %97 = mul i32 %95, %96
  store i32 %97, ptr %4, align 4
  %98 = load i32, ptr %2, align 4
  %99 = load i32, ptr %3, align 4
  %100 = load i32, ptr %4, align 4
  %101 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %98, i32 noundef %99, i32 noundef %100)
  store i32 0, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %102 = load i32, ptr %2, align 4
  %103 = load i32, ptr %3, align 4
  %104 = mul i32 %102, %103
  store i32 %104, ptr %4, align 4
  %105 = load i32, ptr %2, align 4
  %106 = load i32, ptr %3, align 4
  %107 = load i32, ptr %4, align 4
  %108 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %105, i32 noundef %106, i32 noundef %107)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %109 = load i32, ptr %2, align 4
  %110 = load i32, ptr %3, align 4
  %111 = mul i32 %109, %110
  store i32 %111, ptr %4, align 4
  %112 = load i32, ptr %2, align 4
  %113 = load i32, ptr %3, align 4
  %114 = load i32, ptr %4, align 4
  %115 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %112, i32 noundef %113, i32 noundef %114)
  store i32 1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %116 = load i32, ptr %2, align 4
  %117 = load i32, ptr %3, align 4
  %118 = mul i32 %116, %117
  store i32 %118, ptr %4, align 4
  %119 = load i32, ptr %2, align 4
  %120 = load i32, ptr %3, align 4
  %121 = load i32, ptr %4, align 4
  %122 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %119, i32 noundef %120, i32 noundef %121)
  store i32 -1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %123 = load i32, ptr %2, align 4
  %124 = load i32, ptr %3, align 4
  %125 = mul i32 %123, %124
  store i32 %125, ptr %4, align 4
  %126 = load i32, ptr %2, align 4
  %127 = load i32, ptr %3, align 4
  %128 = load i32, ptr %4, align 4
  %129 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %126, i32 noundef %127, i32 noundef %128)
  store i32 -1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %130 = load i32, ptr %2, align 4
  %131 = load i32, ptr %3, align 4
  %132 = mul i32 %130, %131
  store i32 %132, ptr %4, align 4
  %133 = load i32, ptr %2, align 4
  %134 = load i32, ptr %3, align 4
  %135 = load i32, ptr %4, align 4
  %136 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %133, i32 noundef %134, i32 noundef %135)
  store i32 2, ptr %2, align 4
  store i32 3, ptr %3, align 4
  %137 = load i32, ptr %2, align 4
  %138 = load i32, ptr %3, align 4
  %139 = mul i32 %137, %138
  store i32 %139, ptr %4, align 4
  %140 = load i32, ptr %2, align 4
  %141 = load i32, ptr %3, align 4
  %142 = load i32, ptr %4, align 4
  %143 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %140, i32 noundef %141, i32 noundef %142)
  store i32 -2, ptr %2, align 4
  store i32 3, ptr %3, align 4
  %144 = load i32, ptr %2, align 4
  %145 = load i32, ptr %3, align 4
  %146 = mul i32 %144, %145
  store i32 %146, ptr %4, align 4
  %147 = load i32, ptr %2, align 4
  %148 = load i32, ptr %3, align 4
  %149 = load i32, ptr %4, align 4
  %150 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %147, i32 noundef %148, i32 noundef %149)
  store i32 2, ptr %2, align 4
  store i32 -3, ptr %3, align 4
  %151 = load i32, ptr %2, align 4
  %152 = load i32, ptr %3, align 4
  %153 = mul i32 %151, %152
  store i32 %153, ptr %4, align 4
  %154 = load i32, ptr %2, align 4
  %155 = load i32, ptr %3, align 4
  %156 = load i32, ptr %4, align 4
  %157 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %154, i32 noundef %155, i32 noundef %156)
  store i32 -2, ptr %2, align 4
  store i32 -3, ptr %3, align 4
  %158 = load i32, ptr %2, align 4
  %159 = load i32, ptr %3, align 4
  %160 = mul i32 %158, %159
  store i32 %160, ptr %4, align 4
  %161 = load i32, ptr %2, align 4
  %162 = load i32, ptr %3, align 4
  %163 = load i32, ptr %4, align 4
  %164 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %161, i32 noundef %162, i32 noundef %163)
  %165 = call i32 (ptr, ...) @printf(ptr noundef @.str.6)
  store i32 0, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %166 = load i32, ptr %2, align 4
  %167 = load i32, ptr %3, align 4
  %168 = icmp eq i32 %167, 0
  %169 = select i1 %168, i32 1, i32 %167
  %170 = sdiv i32 %166, %169
  %171 = select i1 %168, i32 0, i32 %170
  store i32 %171, ptr %4, align 4
  %172 = load i32, ptr %2, align 4
  %173 = load i32, ptr %3, align 4
  %174 = load i32, ptr %4, align 4
  %175 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %172, i32 noundef %173, i32 noundef %174)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %176 = load i32, ptr %2, align 4
  %177 = load i32, ptr %3, align 4
  %178 = icmp eq i32 %177, 0
  %179 = select i1 %178, i32 1, i32 %177
  %180 = sdiv i32 %176, %179
  %181 = select i1 %178, i32 0, i32 %180
  store i32 %181, ptr %4, align 4
  %182 = load i32, ptr %2, align 4
  %183 = load i32, ptr %3, align 4
  %184 = load i32, ptr %4, align 4
  %185 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %182, i32 noundef %183, i32 noundef %184)
  store i32 1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %186 = load i32, ptr %2, align 4
  %187 = load i32, ptr %3, align 4
  %188 = icmp eq i32 %187, 0
  %189 = select i1 %188, i32 1, i32 %187
  %190 = sdiv i32 %186, %189
  %191 = select i1 %188, i32 0, i32 %190
  store i32 %191, ptr %4, align 4
  %192 = load i32, ptr %2, align 4
  %193 = load i32, ptr %3, align 4
  %194 = load i32, ptr %4, align 4
  %195 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %192, i32 noundef %193, i32 noundef %194)
  store i32 -1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %196 = load i32, ptr %2, align 4
  %197 = load i32, ptr %3, align 4
  %198 = icmp eq i32 %197, 0
  %199 = select i1 %198, i32 1, i32 %197
  %200 = sdiv i32 %196, %199
  %201 = select i1 %198, i32 0, i32 %200
  store i32 %201, ptr %4, align 4
  %202 = load i32, ptr %2, align 4
  %203 = load i32, ptr %3, align 4
  %204 = load i32, ptr %4, align 4
  %205 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %202, i32 noundef %203, i32 noundef %204)
  store i32 -1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %206 = load i32, ptr %2, align 4
  %207 = load i32, ptr %3, align 4
  %208 = icmp eq i32 %207, 0
  %209 = select i1 %208, i32 1, i32 %207
  %210 = sdiv i32 %206, %209
  %211 = select i1 %208, i32 0, i32 %210
  store i32 %211, ptr %4, align 4
  %212 = load i32, ptr %2, align 4
  %213 = load i32, ptr %3, align 4
  %214 = load i32, ptr %4, align 4
  %215 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %212, i32 noundef %213, i32 noundef %214)
  store i32 100, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %216 = load i32, ptr %2, align 4
  %217 = load i32, ptr %3, align 4
  %218 = icmp eq i32 %217, 0
  %219 = select i1 %218, i32 1, i32 %217
  %220 = sdiv i32 %216, %219
  %221 = select i1 %218, i32 0, i32 %220
  store i32 %221, ptr %4, align 4
  %222 = load i32, ptr %2, align 4
  %223 = load i32, ptr %3, align 4
  %224 = load i32, ptr %4, align 4
  %225 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %222, i32 noundef %223, i32 noundef %224)
  store i32 -100, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %226 = load i32, ptr %2, align 4
  %227 = load i32, ptr %3, align 4
  %228 = icmp eq i32 %227, 0
  %229 = select i1 %228, i32 1, i32 %227
  %230 = sdiv i32 %226, %229
  %231 = select i1 %228, i32 0, i32 %230
  store i32 %231, ptr %4, align 4
  %232 = load i32, ptr %2, align 4
  %233 = load i32, ptr %3, align 4
  %234 = load i32, ptr %4, align 4
  %235 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %232, i32 noundef %233, i32 noundef %234)
  store i32 -100, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %236 = load i32, ptr %2, align 4
  %237 = load i32, ptr %3, align 4
  %238 = icmp eq i32 %237, 0
  %239 = select i1 %238, i32 1, i32 %237
  %240 = sdiv i32 %236, %239
  %241 = select i1 %238, i32 0, i32 %240
  store i32 %241, ptr %4, align 4
  %242 = load i32, ptr %2, align 4
  %243 = load i32, ptr %3, align 4
  %244 = load i32, ptr %4, align 4
  %245 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %242, i32 noundef %243, i32 noundef %244)
  store i32 99, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %246 = load i32, ptr %2, align 4
  %247 = load i32, ptr %3, align 4
  %248 = icmp eq i32 %247, 0
  %249 = select i1 %248, i32 1, i32 %247
  %250 = sdiv i32 %246, %249
  %251 = select i1 %248, i32 0, i32 %250
  store i32 %251, ptr %4, align 4
  %252 = load i32, ptr %2, align 4
  %253 = load i32, ptr %3, align 4
  %254 = load i32, ptr %4, align 4
  %255 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %252, i32 noundef %253, i32 noundef %254)
  store i32 -99, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %256 = load i32, ptr %2, align 4
  %257 = load i32, ptr %3, align 4
  %258 = icmp eq i32 %257, 0
  %259 = select i1 %258, i32 1, i32 %257
  %260 = sdiv i32 %256, %259
  %261 = select i1 %258, i32 0, i32 %260
  store i32 %261, ptr %4, align 4
  %262 = load i32, ptr %2, align 4
  %263 = load i32, ptr %3, align 4
  %264 = load i32, ptr %4, align 4
  %265 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %262, i32 noundef %263, i32 noundef %264)
  store i32 99, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %266 = load i32, ptr %2, align 4
  %267 = load i32, ptr %3, align 4
  %268 = icmp eq i32 %267, 0
  %269 = select i1 %268, i32 1, i32 %267
  %270 = sdiv i32 %266, %269
  %271 = select i1 %268, i32 0, i32 %270
  store i32 %271, ptr %4, align 4
  %272 = load i32, ptr %2, align 4
  %273 = load i32, ptr %3, align 4
  %274 = load i32, ptr %4, align 4
  %275 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %272, i32 noundef %273, i32 noundef %274)
  store i32 -99, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %276 = load i32, ptr %2, align 4
  %277 = load i32, ptr %3, align 4
  %278 = icmp eq i32 %277, 0
  %279 = select i1 %278, i32 1, i32 %277
  %280 = sdiv i32 %276, %279
  %281 = select i1 %278, i32 0, i32 %280
  store i32 %281, ptr %4, align 4
  %282 = load i32, ptr %2, align 4
  %283 = load i32, ptr %3, align 4
  %284 = load i32, ptr %4, align 4
  %285 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %282, i32 noundef %283, i32 noundef %284)
  %286 = call i32 (ptr, ...) @printf(ptr noundef @.str.8)
  store i32 0, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %287 = load i32, ptr %2, align 4
  %288 = load i32, ptr %3, align 4
  %289 = icmp eq i32 %288, 0
  %290 = select i1 %289, i32 1, i32 %288
  %291 = srem i32 %287, %290
  %292 = select i1 %289, i32 0, i32 %291
  store i32 %292, ptr %4, align 4
  %293 = load i32, ptr %2, align 4
  %294 = load i32, ptr %3, align 4
  %295 = load i32, ptr %4, align 4
  %296 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %293, i32 noundef %294, i32 noundef %295)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %297 = load i32, ptr %2, align 4
  %298 = load i32, ptr %3, align 4
  %299 = icmp eq i32 %298, 0
  %300 = select i1 %299, i32 1, i32 %298
  %301 = srem i32 %297, %300
  %302 = select i1 %299, i32 0, i32 %301
  store i32 %302, ptr %4, align 4
  %303 = load i32, ptr %2, align 4
  %304 = load i32, ptr %3, align 4
  %305 = load i32, ptr %4, align 4
  %306 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %303, i32 noundef %304, i32 noundef %305)
  store i32 1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %307 = load i32, ptr %2, align 4
  %308 = load i32, ptr %3, align 4
  %309 = icmp eq i32 %308, 0
  %310 = select i1 %309, i32 1, i32 %308
  %311 = srem i32 %307, %310
  %312 = select i1 %309, i32 0, i32 %311
  store i32 %312, ptr %4, align 4
  %313 = load i32, ptr %2, align 4
  %314 = load i32, ptr %3, align 4
  %315 = load i32, ptr %4, align 4
  %316 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %313, i32 noundef %314, i32 noundef %315)
  store i32 -1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %317 = load i32, ptr %2, align 4
  %318 = load i32, ptr %3, align 4
  %319 = icmp eq i32 %318, 0
  %320 = select i1 %319, i32 1, i32 %318
  %321 = srem i32 %317, %320
  %322 = select i1 %319, i32 0, i32 %321
  store i32 %322, ptr %4, align 4
  %323 = load i32, ptr %2, align 4
  %324 = load i32, ptr %3, align 4
  %325 = load i32, ptr %4, align 4
  %326 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %323, i32 noundef %324, i32 noundef %325)
  store i32 -1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %327 = load i32, ptr %2, align 4
  %328 = load i32, ptr %3, align 4
  %329 = icmp eq i32 %328, 0
  %330 = select i1 %329, i32 1, i32 %328
  %331 = srem i32 %327, %330
  %332 = select i1 %329, i32 0, i32 %331
  store i32 %332, ptr %4, align 4
  %333 = load i32, ptr %2, align 4
  %334 = load i32, ptr %3, align 4
  %335 = load i32, ptr %4, align 4
  %336 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %333, i32 noundef %334, i32 noundef %335)
  store i32 100, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %337 = load i32, ptr %2, align 4
  %338 = load i32, ptr %3, align 4
  %339 = icmp eq i32 %338, 0
  %340 = select i1 %339, i32 1, i32 %338
  %341 = srem i32 %337, %340
  %342 = select i1 %339, i32 0, i32 %341
  store i32 %342, ptr %4, align 4
  %343 = load i32, ptr %2, align 4
  %344 = load i32, ptr %3, align 4
  %345 = load i32, ptr %4, align 4
  %346 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %343, i32 noundef %344, i32 noundef %345)
  store i32 -100, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %347 = load i32, ptr %2, align 4
  %348 = load i32, ptr %3, align 4
  %349 = icmp eq i32 %348, 0
  %350 = select i1 %349, i32 1, i32 %348
  %351 = srem i32 %347, %350
  %352 = select i1 %349, i32 0, i32 %351
  store i32 %352, ptr %4, align 4
  %353 = load i32, ptr %2, align 4
  %354 = load i32, ptr %3, align 4
  %355 = load i32, ptr %4, align 4
  %356 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %353, i32 noundef %354, i32 noundef %355)
  store i32 -100, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %357 = load i32, ptr %2, align 4
  %358 = load i32, ptr %3, align 4
  %359 = icmp eq i32 %358, 0
  %360 = select i1 %359, i32 1, i32 %358
  %361 = srem i32 %357, %360
  %362 = select i1 %359, i32 0, i32 %361
  store i32 %362, ptr %4, align 4
  %363 = load i32, ptr %2, align 4
  %364 = load i32, ptr %3, align 4
  %365 = load i32, ptr %4, align 4
  %366 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %363, i32 noundef %364, i32 noundef %365)
  store i32 99, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %367 = load i32, ptr %2, align 4
  %368 = load i32, ptr %3, align 4
  %369 = icmp eq i32 %368, 0
  %370 = select i1 %369, i32 1, i32 %368
  %371 = srem i32 %367, %370
  %372 = select i1 %369, i32 0, i32 %371
  store i32 %372, ptr %4, align 4
  %373 = load i32, ptr %2, align 4
  %374 = load i32, ptr %3, align 4
  %375 = load i32, ptr %4, align 4
  %376 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %373, i32 noundef %374, i32 noundef %375)
  store i32 -99, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %377 = load i32, ptr %2, align 4
  %378 = load i32, ptr %3, align 4
  %379 = icmp eq i32 %378, 0
  %380 = select i1 %379, i32 1, i32 %378
  %381 = srem i32 %377, %380
  %382 = select i1 %379, i32 0, i32 %381
  store i32 %382, ptr %4, align 4
  %383 = load i32, ptr %2, align 4
  %384 = load i32, ptr %3, align 4
  %385 = load i32, ptr %4, align 4
  %386 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %383, i32 noundef %384, i32 noundef %385)
  store i32 99, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %387 = load i32, ptr %2, align 4
  %388 = load i32, ptr %3, align 4
  %389 = icmp eq i32 %388, 0
  %390 = select i1 %389, i32 1, i32 %388
  %391 = srem i32 %387, %390
  %392 = select i1 %389, i32 0, i32 %391
  store i32 %392, ptr %4, align 4
  %393 = load i32, ptr %2, align 4
  %394 = load i32, ptr %3, align 4
  %395 = load i32, ptr %4, align 4
  %396 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %393, i32 noundef %394, i32 noundef %395)
  store i32 -99, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %397 = load i32, ptr %2, align 4
  %398 = load i32, ptr %3, align 4
  %399 = icmp eq i32 %398, 0
  %400 = select i1 %399, i32 1, i32 %398
  %401 = srem i32 %397, %400
  %402 = select i1 %399, i32 0, i32 %401
  store i32 %402, ptr %4, align 4
  %403 = load i32, ptr %2, align 4
  %404 = load i32, ptr %3, align 4
  %405 = load i32, ptr %4, align 4
  %406 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %403, i32 noundef %404, i32 noundef %405)
  store i32 -2147483648, ptr %2, align 4
  store i32 2, ptr %3, align 4
  %407 = load i32, ptr %2, align 4
  %408 = load i32, ptr %3, align 4
  %409 = icmp eq i32 %408, 0
  %410 = select i1 %409, i32 1, i32 %408
  %411 = srem i32 %407, %410
  %412 = select i1 %409, i32 0, i32 %411
  store i32 %412, ptr %4, align 4
  %413 = load i32, ptr %2, align 4
  %414 = load i32, ptr %3, align 4
  %415 = load i32, ptr %4, align 4
  %416 = call i32 (ptr, ...) @printf(ptr noundef @.str.10, i32 noundef %413, i32 noundef %414, i32 noundef %415)
  store i32 -2147483648, ptr %2, align 4
  store i32 -2147483648, ptr %3, align 4
  %417 = load i32, ptr %2, align 4
  %418 = load i32, ptr %3, align 4
  %419 = icmp eq i32 %418, 0
  %420 = select i1 %419, i32 1, i32 %418
  %421 = srem i32 %417, %420
  %422 = select i1 %419, i32 0, i32 %421
  store i32 %422, ptr %4, align 4
  %423 = load i32, ptr %2, align 4
  %424 = load i32, ptr %3, align 4
  %425 = load i32, ptr %4, align 4
  %426 = call i32 (ptr, ...) @printf(ptr noundef @.str.10, i32 noundef %423, i32 noundef %424, i32 noundef %425)
  %427 = call i32 (ptr, ...) @printf(ptr noundef @.str.11)
  store i32 0, ptr %5, align 4
  store i32 1, ptr %6, align 4
  %428 = load i32, ptr %5, align 4
  %429 = load i32, ptr %6, align 4
  %430 = icmp eq i32 %429, 0
  %431 = select i1 %430, i32 1, i32 %429
  %432 = udiv i32 %428, %431
  %433 = select i1 %430, i32 0, i32 %432
  store i32 %433, ptr %7, align 4
  %434 = load i32, ptr %5, align 4
  %435 = load i32, ptr %6, align 4
  %436 = load i32, ptr %7, align 4
  %437 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %434, i32 noundef %435, i32 noundef %436)
  store i32 1, ptr %5, align 4
  store i32 1, ptr %6, align 4
  %438 = load i32, ptr %5, align 4
  %439 = load i32, ptr %6, align 4
  %440 = icmp eq i32 %439, 0
  %441 = select i1 %440, i32 1, i32 %439
  %442 = udiv i32 %438, %441
  %443 = select i1 %440, i32 0, i32 %442
  store i32 %443, ptr %7, align 4
  %444 = load i32, ptr %5, align 4
  %445 = load i32, ptr %6, align 4
  %446 = load i32, ptr %7, align 4
  %447 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %444, i32 noundef %445, i32 noundef %446)
  store i32 100, ptr %5, align 4
  store i32 10, ptr %6, align 4
  %448 = load i32, ptr %5, align 4
  %449 = load i32, ptr %6, align 4
  %450 = icmp eq i32 %449, 0
  %451 = select i1 %450, i32 1, i32 %449
  %452 = udiv i32 %448, %451
  %453 = select i1 %450, i32 0, i32 %452
  store i32 %453, ptr %7, align 4
  %454 = load i32, ptr %5, align 4
  %455 = load i32, ptr %6, align 4
  %456 = load i32, ptr %7, align 4
  %457 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %454, i32 noundef %455, i32 noundef %456)
  store i32 99, ptr %5, align 4
  store i32 10, ptr %6, align 4
  %458 = load i32, ptr %5, align 4
  %459 = load i32, ptr %6, align 4
  %460 = icmp eq i32 %459, 0
  %461 = select i1 %460, i32 1, i32 %459
  %462 = udiv i32 %458, %461
  %463 = select i1 %460, i32 0, i32 %462
  store i32 %463, ptr %7, align 4
  %464 = load i32, ptr %5, align 4
  %465 = load i32, ptr %6, align 4
  %466 = load i32, ptr %7, align 4
  %467 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %464, i32 noundef %465, i32 noundef %466)
  store i32 -2147483648, ptr %5, align 4
  store i32 2, ptr %6, align 4
  %468 = load i32, ptr %5, align 4
  %469 = load i32, ptr %6, align 4
  %470 = icmp eq i32 %469, 0
  %471 = select i1 %470, i32 1, i32 %469
  %472 = udiv i32 %468, %471
  %473 = select i1 %470, i32 0, i32 %472
  store i32 %473, ptr %7, align 4
  %474 = load i32, ptr %5, align 4
  %475 = load i32, ptr %6, align 4
  %476 = load i32, ptr %7, align 4
  %477 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %474, i32 noundef %475, i32 noundef %476)
  store i32 -2147483648, ptr %5, align 4
  store i32 -2147483648, ptr %6, align 4
  %478 = load i32, ptr %5, align 4
  %479 = load i32, ptr %6, align 4
  %480 = icmp eq i32 %479, 0
  %481 = select i1 %480, i32 1, i32 %479
  %482 = udiv i32 %478, %481
  %483 = select i1 %480, i32 0, i32 %482
  store i32 %483, ptr %7, align 4
  %484 = load i32, ptr %5, align 4
  %485 = load i32, ptr %6, align 4
  %486 = load i32, ptr %7, align 4
  %487 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %484, i32 noundef %485, i32 noundef %486)
  %488 = call i32 (ptr, ...) @printf(ptr noundef @.str.13)
  store i32 0, ptr %5, align 4
  store i32 1, ptr %6, align 4
  %489 = load i32, ptr %5, align 4
  %490 = load i32, ptr %6, align 4
  %491 = icmp eq i32 %490, 0
  %492 = select i1 %491, i32 1, i32 %490
  %493 = urem i32 %489, %492
  %494 = select i1 %491, i32 0, i32 %493
  store i32 %494, ptr %7, align 4
  %495 = load i32, ptr %5, align 4
  %496 = load i32, ptr %6, align 4
  %497 = load i32, ptr %7, align 4
  %498 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %495, i32 noundef %496, i32 noundef %497)
  store i32 1, ptr %5, align 4
  store i32 1, ptr %6, align 4
  %499 = load i32, ptr %5, align 4
  %500 = load i32, ptr %6, align 4
  %501 = icmp eq i32 %500, 0
  %502 = select i1 %501, i32 1, i32 %500
  %503 = urem i32 %499, %502
  %504 = select i1 %501, i32 0, i32 %503
  store i32 %504, ptr %7, align 4
  %505 = load i32, ptr %5, align 4
  %506 = load i32, ptr %6, align 4
  %507 = load i32, ptr %7, align 4
  %508 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %505, i32 noundef %506, i32 noundef %507)
  store i32 100, ptr %5, align 4
  store i32 10, ptr %6, align 4
  %509 = load i32, ptr %5, align 4
  %510 = load i32, ptr %6, align 4
  %511 = icmp eq i32 %510, 0
  %512 = select i1 %511, i32 1, i32 %510
  %513 = urem i32 %509, %512
  %514 = select i1 %511, i32 0, i32 %513
  store i32 %514, ptr %7, align 4
  %515 = load i32, ptr %5, align 4
  %516 = load i32, ptr %6, align 4
  %517 = load i32, ptr %7, align 4
  %518 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %515, i32 noundef %516, i32 noundef %517)
  store i32 99, ptr %5, align 4
  store i32 10, ptr %6, align 4
  %519 = load i32, ptr %5, align 4
  %520 = load i32, ptr %6, align 4
  %521 = icmp eq i32 %520, 0
  %522 = select i1 %521, i32 1, i32 %520
  %523 = urem i32 %519, %522
  %524 = select i1 %521, i32 0, i32 %523
  store i32 %524, ptr %7, align 4
  %525 = load i32, ptr %5, align 4
  %526 = load i32, ptr %6, align 4
  %527 = load i32, ptr %7, align 4
  %528 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %525, i32 noundef %526, i32 noundef %527)
  store i32 -2147483648, ptr %5, align 4
  store i32 2, ptr %6, align 4
  %529 = load i32, ptr %5, align 4
  %530 = load i32, ptr %6, align 4
  %531 = icmp eq i32 %530, 0
  %532 = select i1 %531, i32 1, i32 %530
  %533 = urem i32 %529, %532
  %534 = select i1 %531, i32 0, i32 %533
  store i32 %534, ptr %7, align 4
  %535 = load i32, ptr %5, align 4
  %536 = load i32, ptr %6, align 4
  %537 = load i32, ptr %7, align 4
  %538 = call i32 (ptr, ...) @printf(ptr noundef @.str.10, i32 noundef %535, i32 noundef %536, i32 noundef %537)
  store i32 -2147483648, ptr %5, align 4
  store i32 -2147483648, ptr %6, align 4
  %539 = load i32, ptr %5, align 4
  %540 = load i32, ptr %6, align 4
  %541 = icmp eq i32 %540, 0
  %542 = select i1 %541, i32 1, i32 %540
  %543 = urem i32 %539, %542
  %544 = select i1 %541, i32 0, i32 %543
  store i32 %544, ptr %7, align 4
  %545 = load i32, ptr %5, align 4
  %546 = load i32, ptr %6, align 4
  %547 = load i32, ptr %7, align 4
  %548 = call i32 (ptr, ...) @printf(ptr noundef @.str.10, i32 noundef %545, i32 noundef %546, i32 noundef %547)
  ret i32 0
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
