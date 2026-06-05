; ModuleID = '/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/arithmetic.c'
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
  %11 = add nsw i32 %9, %10
  store i32 %11, ptr %4, align 4
  %12 = load i32, ptr %2, align 4
  %13 = load i32, ptr %3, align 4
  %14 = load i32, ptr %4, align 4
  %15 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %12, i32 noundef %13, i32 noundef %14)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %16 = load i32, ptr %2, align 4
  %17 = load i32, ptr %3, align 4
  %18 = add nsw i32 %16, %17
  store i32 %18, ptr %4, align 4
  %19 = load i32, ptr %2, align 4
  %20 = load i32, ptr %3, align 4
  %21 = load i32, ptr %4, align 4
  %22 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %19, i32 noundef %20, i32 noundef %21)
  store i32 1, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %23 = load i32, ptr %2, align 4
  %24 = load i32, ptr %3, align 4
  %25 = add nsw i32 %23, %24
  store i32 %25, ptr %4, align 4
  %26 = load i32, ptr %2, align 4
  %27 = load i32, ptr %3, align 4
  %28 = load i32, ptr %4, align 4
  %29 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %26, i32 noundef %27, i32 noundef %28)
  store i32 0, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %30 = load i32, ptr %2, align 4
  %31 = load i32, ptr %3, align 4
  %32 = add nsw i32 %30, %31
  store i32 %32, ptr %4, align 4
  %33 = load i32, ptr %2, align 4
  %34 = load i32, ptr %3, align 4
  %35 = load i32, ptr %4, align 4
  %36 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %33, i32 noundef %34, i32 noundef %35)
  store i32 -2147483648, ptr %2, align 4
  store i32 -2147483648, ptr %3, align 4
  %37 = load i32, ptr %2, align 4
  %38 = load i32, ptr %3, align 4
  %39 = add nsw i32 %37, %38
  store i32 %39, ptr %4, align 4
  %40 = load i32, ptr %2, align 4
  %41 = load i32, ptr %3, align 4
  %42 = load i32, ptr %4, align 4
  %43 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %40, i32 noundef %41, i32 noundef %42)
  store i32 2147483647, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %44 = load i32, ptr %2, align 4
  %45 = load i32, ptr %3, align 4
  %46 = add nsw i32 %44, %45
  store i32 %46, ptr %4, align 4
  %47 = load i32, ptr %2, align 4
  %48 = load i32, ptr %3, align 4
  %49 = load i32, ptr %4, align 4
  %50 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %47, i32 noundef %48, i32 noundef %49)
  store i32 1, ptr %2, align 4
  store i32 2147483647, ptr %3, align 4
  %51 = load i32, ptr %2, align 4
  %52 = load i32, ptr %3, align 4
  %53 = add nsw i32 %51, %52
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
  %61 = sub nsw i32 %59, %60
  store i32 %61, ptr %4, align 4
  %62 = load i32, ptr %2, align 4
  %63 = load i32, ptr %3, align 4
  %64 = load i32, ptr %4, align 4
  %65 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %62, i32 noundef %63, i32 noundef %64)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %66 = load i32, ptr %2, align 4
  %67 = load i32, ptr %3, align 4
  %68 = sub nsw i32 %66, %67
  store i32 %68, ptr %4, align 4
  %69 = load i32, ptr %2, align 4
  %70 = load i32, ptr %3, align 4
  %71 = load i32, ptr %4, align 4
  %72 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %69, i32 noundef %70, i32 noundef %71)
  store i32 1, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %73 = load i32, ptr %2, align 4
  %74 = load i32, ptr %3, align 4
  %75 = sub nsw i32 %73, %74
  store i32 %75, ptr %4, align 4
  %76 = load i32, ptr %2, align 4
  %77 = load i32, ptr %3, align 4
  %78 = load i32, ptr %4, align 4
  %79 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %76, i32 noundef %77, i32 noundef %78)
  store i32 0, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %80 = load i32, ptr %2, align 4
  %81 = load i32, ptr %3, align 4
  %82 = sub nsw i32 %80, %81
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
  %90 = mul nsw i32 %88, %89
  store i32 %90, ptr %4, align 4
  %91 = load i32, ptr %2, align 4
  %92 = load i32, ptr %3, align 4
  %93 = load i32, ptr %4, align 4
  %94 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %91, i32 noundef %92, i32 noundef %93)
  store i32 1, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %95 = load i32, ptr %2, align 4
  %96 = load i32, ptr %3, align 4
  %97 = mul nsw i32 %95, %96
  store i32 %97, ptr %4, align 4
  %98 = load i32, ptr %2, align 4
  %99 = load i32, ptr %3, align 4
  %100 = load i32, ptr %4, align 4
  %101 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %98, i32 noundef %99, i32 noundef %100)
  store i32 0, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %102 = load i32, ptr %2, align 4
  %103 = load i32, ptr %3, align 4
  %104 = mul nsw i32 %102, %103
  store i32 %104, ptr %4, align 4
  %105 = load i32, ptr %2, align 4
  %106 = load i32, ptr %3, align 4
  %107 = load i32, ptr %4, align 4
  %108 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %105, i32 noundef %106, i32 noundef %107)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %109 = load i32, ptr %2, align 4
  %110 = load i32, ptr %3, align 4
  %111 = mul nsw i32 %109, %110
  store i32 %111, ptr %4, align 4
  %112 = load i32, ptr %2, align 4
  %113 = load i32, ptr %3, align 4
  %114 = load i32, ptr %4, align 4
  %115 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %112, i32 noundef %113, i32 noundef %114)
  store i32 1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %116 = load i32, ptr %2, align 4
  %117 = load i32, ptr %3, align 4
  %118 = mul nsw i32 %116, %117
  store i32 %118, ptr %4, align 4
  %119 = load i32, ptr %2, align 4
  %120 = load i32, ptr %3, align 4
  %121 = load i32, ptr %4, align 4
  %122 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %119, i32 noundef %120, i32 noundef %121)
  store i32 -1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %123 = load i32, ptr %2, align 4
  %124 = load i32, ptr %3, align 4
  %125 = mul nsw i32 %123, %124
  store i32 %125, ptr %4, align 4
  %126 = load i32, ptr %2, align 4
  %127 = load i32, ptr %3, align 4
  %128 = load i32, ptr %4, align 4
  %129 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %126, i32 noundef %127, i32 noundef %128)
  store i32 -1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %130 = load i32, ptr %2, align 4
  %131 = load i32, ptr %3, align 4
  %132 = mul nsw i32 %130, %131
  store i32 %132, ptr %4, align 4
  %133 = load i32, ptr %2, align 4
  %134 = load i32, ptr %3, align 4
  %135 = load i32, ptr %4, align 4
  %136 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %133, i32 noundef %134, i32 noundef %135)
  store i32 2, ptr %2, align 4
  store i32 3, ptr %3, align 4
  %137 = load i32, ptr %2, align 4
  %138 = load i32, ptr %3, align 4
  %139 = mul nsw i32 %137, %138
  store i32 %139, ptr %4, align 4
  %140 = load i32, ptr %2, align 4
  %141 = load i32, ptr %3, align 4
  %142 = load i32, ptr %4, align 4
  %143 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %140, i32 noundef %141, i32 noundef %142)
  store i32 -2, ptr %2, align 4
  store i32 3, ptr %3, align 4
  %144 = load i32, ptr %2, align 4
  %145 = load i32, ptr %3, align 4
  %146 = mul nsw i32 %144, %145
  store i32 %146, ptr %4, align 4
  %147 = load i32, ptr %2, align 4
  %148 = load i32, ptr %3, align 4
  %149 = load i32, ptr %4, align 4
  %150 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %147, i32 noundef %148, i32 noundef %149)
  store i32 2, ptr %2, align 4
  store i32 -3, ptr %3, align 4
  %151 = load i32, ptr %2, align 4
  %152 = load i32, ptr %3, align 4
  %153 = mul nsw i32 %151, %152
  store i32 %153, ptr %4, align 4
  %154 = load i32, ptr %2, align 4
  %155 = load i32, ptr %3, align 4
  %156 = load i32, ptr %4, align 4
  %157 = call i32 (ptr, ...) @printf(ptr noundef @.str.5, i32 noundef %154, i32 noundef %155, i32 noundef %156)
  store i32 -2, ptr %2, align 4
  store i32 -3, ptr %3, align 4
  %158 = load i32, ptr %2, align 4
  %159 = load i32, ptr %3, align 4
  %160 = mul nsw i32 %158, %159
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
  %168 = sdiv i32 %166, %167
  store i32 %168, ptr %4, align 4
  %169 = load i32, ptr %2, align 4
  %170 = load i32, ptr %3, align 4
  %171 = load i32, ptr %4, align 4
  %172 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %169, i32 noundef %170, i32 noundef %171)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %173 = load i32, ptr %2, align 4
  %174 = load i32, ptr %3, align 4
  %175 = sdiv i32 %173, %174
  store i32 %175, ptr %4, align 4
  %176 = load i32, ptr %2, align 4
  %177 = load i32, ptr %3, align 4
  %178 = load i32, ptr %4, align 4
  %179 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %176, i32 noundef %177, i32 noundef %178)
  store i32 1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %180 = load i32, ptr %2, align 4
  %181 = load i32, ptr %3, align 4
  %182 = sdiv i32 %180, %181
  store i32 %182, ptr %4, align 4
  %183 = load i32, ptr %2, align 4
  %184 = load i32, ptr %3, align 4
  %185 = load i32, ptr %4, align 4
  %186 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %183, i32 noundef %184, i32 noundef %185)
  store i32 -1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %187 = load i32, ptr %2, align 4
  %188 = load i32, ptr %3, align 4
  %189 = sdiv i32 %187, %188
  store i32 %189, ptr %4, align 4
  %190 = load i32, ptr %2, align 4
  %191 = load i32, ptr %3, align 4
  %192 = load i32, ptr %4, align 4
  %193 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %190, i32 noundef %191, i32 noundef %192)
  store i32 -1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %194 = load i32, ptr %2, align 4
  %195 = load i32, ptr %3, align 4
  %196 = sdiv i32 %194, %195
  store i32 %196, ptr %4, align 4
  %197 = load i32, ptr %2, align 4
  %198 = load i32, ptr %3, align 4
  %199 = load i32, ptr %4, align 4
  %200 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %197, i32 noundef %198, i32 noundef %199)
  store i32 100, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %201 = load i32, ptr %2, align 4
  %202 = load i32, ptr %3, align 4
  %203 = sdiv i32 %201, %202
  store i32 %203, ptr %4, align 4
  %204 = load i32, ptr %2, align 4
  %205 = load i32, ptr %3, align 4
  %206 = load i32, ptr %4, align 4
  %207 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %204, i32 noundef %205, i32 noundef %206)
  store i32 -100, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %208 = load i32, ptr %2, align 4
  %209 = load i32, ptr %3, align 4
  %210 = sdiv i32 %208, %209
  store i32 %210, ptr %4, align 4
  %211 = load i32, ptr %2, align 4
  %212 = load i32, ptr %3, align 4
  %213 = load i32, ptr %4, align 4
  %214 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %211, i32 noundef %212, i32 noundef %213)
  store i32 -100, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %215 = load i32, ptr %2, align 4
  %216 = load i32, ptr %3, align 4
  %217 = sdiv i32 %215, %216
  store i32 %217, ptr %4, align 4
  %218 = load i32, ptr %2, align 4
  %219 = load i32, ptr %3, align 4
  %220 = load i32, ptr %4, align 4
  %221 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %218, i32 noundef %219, i32 noundef %220)
  store i32 99, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %222 = load i32, ptr %2, align 4
  %223 = load i32, ptr %3, align 4
  %224 = sdiv i32 %222, %223
  store i32 %224, ptr %4, align 4
  %225 = load i32, ptr %2, align 4
  %226 = load i32, ptr %3, align 4
  %227 = load i32, ptr %4, align 4
  %228 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %225, i32 noundef %226, i32 noundef %227)
  store i32 -99, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %229 = load i32, ptr %2, align 4
  %230 = load i32, ptr %3, align 4
  %231 = sdiv i32 %229, %230
  store i32 %231, ptr %4, align 4
  %232 = load i32, ptr %2, align 4
  %233 = load i32, ptr %3, align 4
  %234 = load i32, ptr %4, align 4
  %235 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %232, i32 noundef %233, i32 noundef %234)
  store i32 99, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %236 = load i32, ptr %2, align 4
  %237 = load i32, ptr %3, align 4
  %238 = sdiv i32 %236, %237
  store i32 %238, ptr %4, align 4
  %239 = load i32, ptr %2, align 4
  %240 = load i32, ptr %3, align 4
  %241 = load i32, ptr %4, align 4
  %242 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %239, i32 noundef %240, i32 noundef %241)
  store i32 -99, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %243 = load i32, ptr %2, align 4
  %244 = load i32, ptr %3, align 4
  %245 = sdiv i32 %243, %244
  store i32 %245, ptr %4, align 4
  %246 = load i32, ptr %2, align 4
  %247 = load i32, ptr %3, align 4
  %248 = load i32, ptr %4, align 4
  %249 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %246, i32 noundef %247, i32 noundef %248)
  %250 = call i32 (ptr, ...) @printf(ptr noundef @.str.8)
  store i32 0, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %251 = load i32, ptr %2, align 4
  %252 = load i32, ptr %3, align 4
  %253 = srem i32 %251, %252
  store i32 %253, ptr %4, align 4
  %254 = load i32, ptr %2, align 4
  %255 = load i32, ptr %3, align 4
  %256 = load i32, ptr %4, align 4
  %257 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %254, i32 noundef %255, i32 noundef %256)
  store i32 1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %258 = load i32, ptr %2, align 4
  %259 = load i32, ptr %3, align 4
  %260 = srem i32 %258, %259
  store i32 %260, ptr %4, align 4
  %261 = load i32, ptr %2, align 4
  %262 = load i32, ptr %3, align 4
  %263 = load i32, ptr %4, align 4
  %264 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %261, i32 noundef %262, i32 noundef %263)
  store i32 1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %265 = load i32, ptr %2, align 4
  %266 = load i32, ptr %3, align 4
  %267 = srem i32 %265, %266
  store i32 %267, ptr %4, align 4
  %268 = load i32, ptr %2, align 4
  %269 = load i32, ptr %3, align 4
  %270 = load i32, ptr %4, align 4
  %271 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %268, i32 noundef %269, i32 noundef %270)
  store i32 -1, ptr %2, align 4
  store i32 1, ptr %3, align 4
  %272 = load i32, ptr %2, align 4
  %273 = load i32, ptr %3, align 4
  %274 = srem i32 %272, %273
  store i32 %274, ptr %4, align 4
  %275 = load i32, ptr %2, align 4
  %276 = load i32, ptr %3, align 4
  %277 = load i32, ptr %4, align 4
  %278 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %275, i32 noundef %276, i32 noundef %277)
  store i32 -1, ptr %2, align 4
  store i32 -1, ptr %3, align 4
  %279 = load i32, ptr %2, align 4
  %280 = load i32, ptr %3, align 4
  %281 = srem i32 %279, %280
  store i32 %281, ptr %4, align 4
  %282 = load i32, ptr %2, align 4
  %283 = load i32, ptr %3, align 4
  %284 = load i32, ptr %4, align 4
  %285 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %282, i32 noundef %283, i32 noundef %284)
  store i32 100, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %286 = load i32, ptr %2, align 4
  %287 = load i32, ptr %3, align 4
  %288 = srem i32 %286, %287
  store i32 %288, ptr %4, align 4
  %289 = load i32, ptr %2, align 4
  %290 = load i32, ptr %3, align 4
  %291 = load i32, ptr %4, align 4
  %292 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %289, i32 noundef %290, i32 noundef %291)
  store i32 -100, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %293 = load i32, ptr %2, align 4
  %294 = load i32, ptr %3, align 4
  %295 = srem i32 %293, %294
  store i32 %295, ptr %4, align 4
  %296 = load i32, ptr %2, align 4
  %297 = load i32, ptr %3, align 4
  %298 = load i32, ptr %4, align 4
  %299 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %296, i32 noundef %297, i32 noundef %298)
  store i32 -100, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %300 = load i32, ptr %2, align 4
  %301 = load i32, ptr %3, align 4
  %302 = srem i32 %300, %301
  store i32 %302, ptr %4, align 4
  %303 = load i32, ptr %2, align 4
  %304 = load i32, ptr %3, align 4
  %305 = load i32, ptr %4, align 4
  %306 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %303, i32 noundef %304, i32 noundef %305)
  store i32 99, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %307 = load i32, ptr %2, align 4
  %308 = load i32, ptr %3, align 4
  %309 = srem i32 %307, %308
  store i32 %309, ptr %4, align 4
  %310 = load i32, ptr %2, align 4
  %311 = load i32, ptr %3, align 4
  %312 = load i32, ptr %4, align 4
  %313 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %310, i32 noundef %311, i32 noundef %312)
  store i32 -99, ptr %2, align 4
  store i32 10, ptr %3, align 4
  %314 = load i32, ptr %2, align 4
  %315 = load i32, ptr %3, align 4
  %316 = srem i32 %314, %315
  store i32 %316, ptr %4, align 4
  %317 = load i32, ptr %2, align 4
  %318 = load i32, ptr %3, align 4
  %319 = load i32, ptr %4, align 4
  %320 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %317, i32 noundef %318, i32 noundef %319)
  store i32 99, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %321 = load i32, ptr %2, align 4
  %322 = load i32, ptr %3, align 4
  %323 = srem i32 %321, %322
  store i32 %323, ptr %4, align 4
  %324 = load i32, ptr %2, align 4
  %325 = load i32, ptr %3, align 4
  %326 = load i32, ptr %4, align 4
  %327 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %324, i32 noundef %325, i32 noundef %326)
  store i32 -99, ptr %2, align 4
  store i32 -10, ptr %3, align 4
  %328 = load i32, ptr %2, align 4
  %329 = load i32, ptr %3, align 4
  %330 = srem i32 %328, %329
  store i32 %330, ptr %4, align 4
  %331 = load i32, ptr %2, align 4
  %332 = load i32, ptr %3, align 4
  %333 = load i32, ptr %4, align 4
  %334 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %331, i32 noundef %332, i32 noundef %333)
  store i32 -2147483648, ptr %2, align 4
  store i32 2, ptr %3, align 4
  %335 = load i32, ptr %2, align 4
  %336 = load i32, ptr %3, align 4
  %337 = srem i32 %335, %336
  store i32 %337, ptr %4, align 4
  %338 = load i32, ptr %2, align 4
  %339 = load i32, ptr %3, align 4
  %340 = load i32, ptr %4, align 4
  %341 = call i32 (ptr, ...) @printf(ptr noundef @.str.10, i32 noundef %338, i32 noundef %339, i32 noundef %340)
  store i32 -2147483648, ptr %2, align 4
  store i32 -2147483648, ptr %3, align 4
  %342 = load i32, ptr %2, align 4
  %343 = load i32, ptr %3, align 4
  %344 = srem i32 %342, %343
  store i32 %344, ptr %4, align 4
  %345 = load i32, ptr %2, align 4
  %346 = load i32, ptr %3, align 4
  %347 = load i32, ptr %4, align 4
  %348 = call i32 (ptr, ...) @printf(ptr noundef @.str.10, i32 noundef %345, i32 noundef %346, i32 noundef %347)
  %349 = call i32 (ptr, ...) @printf(ptr noundef @.str.11)
  store i32 0, ptr %5, align 4
  store i32 1, ptr %6, align 4
  %350 = load i32, ptr %5, align 4
  %351 = load i32, ptr %6, align 4
  %352 = udiv i32 %350, %351
  store i32 %352, ptr %7, align 4
  %353 = load i32, ptr %5, align 4
  %354 = load i32, ptr %6, align 4
  %355 = load i32, ptr %7, align 4
  %356 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %353, i32 noundef %354, i32 noundef %355)
  store i32 1, ptr %5, align 4
  store i32 1, ptr %6, align 4
  %357 = load i32, ptr %5, align 4
  %358 = load i32, ptr %6, align 4
  %359 = udiv i32 %357, %358
  store i32 %359, ptr %7, align 4
  %360 = load i32, ptr %5, align 4
  %361 = load i32, ptr %6, align 4
  %362 = load i32, ptr %7, align 4
  %363 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %360, i32 noundef %361, i32 noundef %362)
  store i32 100, ptr %5, align 4
  store i32 10, ptr %6, align 4
  %364 = load i32, ptr %5, align 4
  %365 = load i32, ptr %6, align 4
  %366 = udiv i32 %364, %365
  store i32 %366, ptr %7, align 4
  %367 = load i32, ptr %5, align 4
  %368 = load i32, ptr %6, align 4
  %369 = load i32, ptr %7, align 4
  %370 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %367, i32 noundef %368, i32 noundef %369)
  store i32 99, ptr %5, align 4
  store i32 10, ptr %6, align 4
  %371 = load i32, ptr %5, align 4
  %372 = load i32, ptr %6, align 4
  %373 = udiv i32 %371, %372
  store i32 %373, ptr %7, align 4
  %374 = load i32, ptr %5, align 4
  %375 = load i32, ptr %6, align 4
  %376 = load i32, ptr %7, align 4
  %377 = call i32 (ptr, ...) @printf(ptr noundef @.str.7, i32 noundef %374, i32 noundef %375, i32 noundef %376)
  store i32 -2147483648, ptr %5, align 4
  store i32 2, ptr %6, align 4
  %378 = load i32, ptr %5, align 4
  %379 = load i32, ptr %6, align 4
  %380 = udiv i32 %378, %379
  store i32 %380, ptr %7, align 4
  %381 = load i32, ptr %5, align 4
  %382 = load i32, ptr %6, align 4
  %383 = load i32, ptr %7, align 4
  %384 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %381, i32 noundef %382, i32 noundef %383)
  store i32 -2147483648, ptr %5, align 4
  store i32 -2147483648, ptr %6, align 4
  %385 = load i32, ptr %5, align 4
  %386 = load i32, ptr %6, align 4
  %387 = udiv i32 %385, %386
  store i32 %387, ptr %7, align 4
  %388 = load i32, ptr %5, align 4
  %389 = load i32, ptr %6, align 4
  %390 = load i32, ptr %7, align 4
  %391 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %388, i32 noundef %389, i32 noundef %390)
  %392 = call i32 (ptr, ...) @printf(ptr noundef @.str.13)
  store i32 0, ptr %5, align 4
  store i32 1, ptr %6, align 4
  %393 = load i32, ptr %5, align 4
  %394 = load i32, ptr %6, align 4
  %395 = urem i32 %393, %394
  store i32 %395, ptr %7, align 4
  %396 = load i32, ptr %5, align 4
  %397 = load i32, ptr %6, align 4
  %398 = load i32, ptr %7, align 4
  %399 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %396, i32 noundef %397, i32 noundef %398)
  store i32 1, ptr %5, align 4
  store i32 1, ptr %6, align 4
  %400 = load i32, ptr %5, align 4
  %401 = load i32, ptr %6, align 4
  %402 = urem i32 %400, %401
  store i32 %402, ptr %7, align 4
  %403 = load i32, ptr %5, align 4
  %404 = load i32, ptr %6, align 4
  %405 = load i32, ptr %7, align 4
  %406 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %403, i32 noundef %404, i32 noundef %405)
  store i32 100, ptr %5, align 4
  store i32 10, ptr %6, align 4
  %407 = load i32, ptr %5, align 4
  %408 = load i32, ptr %6, align 4
  %409 = urem i32 %407, %408
  store i32 %409, ptr %7, align 4
  %410 = load i32, ptr %5, align 4
  %411 = load i32, ptr %6, align 4
  %412 = load i32, ptr %7, align 4
  %413 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %410, i32 noundef %411, i32 noundef %412)
  store i32 99, ptr %5, align 4
  store i32 10, ptr %6, align 4
  %414 = load i32, ptr %5, align 4
  %415 = load i32, ptr %6, align 4
  %416 = urem i32 %414, %415
  store i32 %416, ptr %7, align 4
  %417 = load i32, ptr %5, align 4
  %418 = load i32, ptr %6, align 4
  %419 = load i32, ptr %7, align 4
  %420 = call i32 (ptr, ...) @printf(ptr noundef @.str.9, i32 noundef %417, i32 noundef %418, i32 noundef %419)
  store i32 -2147483648, ptr %5, align 4
  store i32 2, ptr %6, align 4
  %421 = load i32, ptr %5, align 4
  %422 = load i32, ptr %6, align 4
  %423 = urem i32 %421, %422
  store i32 %423, ptr %7, align 4
  %424 = load i32, ptr %5, align 4
  %425 = load i32, ptr %6, align 4
  %426 = load i32, ptr %7, align 4
  %427 = call i32 (ptr, ...) @printf(ptr noundef @.str.10, i32 noundef %424, i32 noundef %425, i32 noundef %426)
  store i32 -2147483648, ptr %5, align 4
  store i32 -2147483648, ptr %6, align 4
  %428 = load i32, ptr %5, align 4
  %429 = load i32, ptr %6, align 4
  %430 = urem i32 %428, %429
  store i32 %430, ptr %7, align 4
  %431 = load i32, ptr %5, align 4
  %432 = load i32, ptr %6, align 4
  %433 = load i32, ptr %7, align 4
  %434 = call i32 (ptr, ...) @printf(ptr noundef @.str.10, i32 noundef %431, i32 noundef %432, i32 noundef %433)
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
