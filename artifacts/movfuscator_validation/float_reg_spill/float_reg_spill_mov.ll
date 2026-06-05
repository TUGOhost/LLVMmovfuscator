; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/float_reg_spill/float_reg_spill.ll'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/float_reg_spill.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

%struct.float64 = type { i32, i32 }

@.str = private unnamed_addr constant [10 x i8] c"%f != %f\0A\00", align 1
@.str.1 = private unnamed_addr constant [21 x i8] c"float spill failed.\0A\00", align 1
@.str.2 = private unnamed_addr constant [10 x i8] c"%f == %f\0A\00", align 1
@.str.3 = private unnamed_addr constant [21 x i8] c"float spill passed.\0A\00", align 1
@arm_lite_block_table_stub = private global [1 x ptr] [ptr @stub]
@arm_lite_block_table_main = private global [4 x ptr] [ptr @main, ptr blockaddress(@main, %9409), ptr blockaddress(@main, %9414), ptr blockaddress(@main, %9419)]
@movlite_inline_float_detect_tininess = private global i32 0, align 4
@movlite_inline_float_exception_flags = private global i32 0, align 4
@movlite_inline_float_rounding_mode = private global i32 0, align 4
@movlite_inline_countLeadingZeros32.countLeadingZerosHigh = private constant <{ [128 x i32], [128 x i32] }> <{ [128 x i32] [i32 8, i32 7, i32 6, i32 6, i32 5, i32 5, i32 5, i32 5, i32 4, i32 4, i32 4, i32 4, i32 4, i32 4, i32 4, i32 4, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1], [128 x i32] zeroinitializer }>, align 4
@movlite_inline_estimateSqrt32.sqrtOddAdjustments = private constant [16 x i16] [i16 4, i16 34, i16 93, i16 177, i16 285, i16 415, i16 566, i16 736, i16 924, i16 1128, i16 1349, i16 1585, i16 1835, i16 2098, i16 2374, i16 2663], align 2
@movlite_inline_estimateSqrt32.sqrtEvenAdjustments = private constant [16 x i16] [i16 2605, i16 2223, i16 1882, i16 1577, i16 1306, i16 1065, i16 854, i16 670, i16 512, i16 377, i16 265, i16 175, i16 104, i16 52, i16 18, i16 2], align 2

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define void @stub(double noundef %0) #0 {
  %2 = alloca double, align 8
  store double %0, ptr %2, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca %struct.float64, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca %struct.float64, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca %struct.float64, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca %struct.float64, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  %38 = alloca ptr, align 8
  %39 = alloca ptr, align 8
  %40 = alloca i32, align 4
  %41 = alloca i32, align 4
  %42 = alloca i32, align 4
  %43 = alloca %struct.float64, align 4
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca i32, align 4
  %48 = alloca %struct.float64, align 4
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i32, align 4
  %55 = alloca %struct.float64, align 4
  %56 = alloca %struct.float64, align 4
  %57 = alloca %struct.float64, align 4
  %58 = alloca %struct.float64, align 4
  %59 = alloca %struct.float64, align 4
  %60 = alloca %struct.float64, align 4
  %61 = alloca %struct.float64, align 4
  %62 = alloca %struct.float64, align 4
  %63 = alloca %struct.float64, align 4
  %64 = alloca %struct.float64, align 4
  %65 = alloca %struct.float64, align 4
  %66 = alloca %struct.float64, align 4
  %67 = alloca i32, align 4
  %68 = alloca i32, align 4
  %69 = alloca i32, align 4
  %70 = alloca i32, align 4
  %71 = alloca i32, align 4
  %72 = alloca i32, align 4
  %73 = alloca i32, align 4
  %74 = alloca i32, align 4
  %75 = alloca i32, align 4
  %76 = alloca %struct.float64, align 4
  %77 = alloca %struct.float64, align 4
  %78 = alloca %struct.float64, align 4
  %79 = alloca i32, align 4
  %80 = alloca i32, align 4
  %81 = alloca i32, align 4
  %82 = alloca i32, align 4
  %83 = alloca %struct.float64, align 4
  %84 = alloca %struct.float64, align 4
  %85 = alloca %struct.float64, align 4
  %86 = alloca %struct.float64, align 4
  %87 = alloca i32, align 4
  %88 = alloca i32, align 4
  %89 = alloca i32, align 4
  %90 = alloca i32, align 4
  %91 = alloca i32, align 4
  %92 = alloca i32, align 4
  %93 = alloca i32, align 4
  %94 = alloca i32, align 4
  %95 = alloca i32, align 4
  %96 = alloca %struct.float64, align 4
  %97 = alloca %struct.float64, align 4
  %98 = alloca %struct.float64, align 4
  %99 = alloca i32, align 4
  %100 = alloca i32, align 4
  %101 = alloca i32, align 4
  %102 = alloca i32, align 4
  %103 = alloca %struct.float64, align 4
  %104 = alloca i32, align 4
  %105 = alloca i32, align 4
  %106 = alloca i32, align 4
  %107 = alloca i32, align 4
  %108 = alloca %struct.float64, align 4
  %109 = alloca %struct.float64, align 4
  %110 = alloca %struct.float64, align 4
  %111 = alloca %struct.float64, align 4
  %112 = alloca i32, align 4
  %113 = alloca i32, align 4
  %114 = alloca i32, align 4
  %115 = alloca i32, align 4
  %116 = alloca i32, align 4
  %117 = alloca i32, align 4
  %118 = alloca i32, align 4
  %119 = alloca i32, align 4
  %120 = alloca i32, align 4
  %121 = alloca %struct.float64, align 4
  %122 = alloca %struct.float64, align 4
  %123 = alloca %struct.float64, align 4
  %124 = alloca i32, align 4
  %125 = alloca i32, align 4
  %126 = alloca i32, align 4
  %127 = alloca i32, align 4
  %128 = alloca %struct.float64, align 4
  %129 = alloca i32, align 4
  %130 = alloca i32, align 4
  %131 = alloca i32, align 4
  %132 = alloca i32, align 4
  %133 = alloca i32, align 4
  %134 = alloca i32, align 4
  %135 = alloca %struct.float64, align 4
  %136 = alloca i32, align 4
  %137 = alloca i32, align 4
  %138 = alloca i32, align 4
  %139 = alloca i32, align 4
  %140 = alloca i32, align 4
  %141 = alloca i32, align 4
  %142 = alloca i32, align 4
  %143 = alloca i32, align 4
  %144 = alloca i32, align 4
  %145 = alloca i32, align 4
  %146 = alloca i32, align 4
  %147 = alloca ptr, align 8
  %148 = alloca ptr, align 8
  %149 = alloca i32, align 4
  %150 = alloca i32, align 4
  %151 = alloca ptr, align 8
  %152 = alloca ptr, align 8
  %153 = alloca ptr, align 8
  %154 = alloca i32, align 4
  %155 = alloca %struct.float64, align 4
  %156 = alloca i32, align 4
  %157 = alloca i32, align 4
  %158 = alloca i32, align 4
  %159 = alloca i32, align 4
  %160 = alloca i32, align 4
  %161 = alloca i32, align 4
  %162 = alloca i32, align 4
  %163 = alloca i32, align 4
  %164 = alloca i32, align 4
  %165 = alloca i32, align 4
  %166 = alloca i32, align 4
  %167 = alloca ptr, align 8
  %168 = alloca ptr, align 8
  %169 = alloca i32, align 4
  %170 = alloca i32, align 4
  %171 = alloca ptr, align 8
  %172 = alloca ptr, align 8
  %173 = alloca ptr, align 8
  %174 = alloca i32, align 4
  %175 = alloca i32, align 4
  %176 = alloca i32, align 4
  %177 = alloca i32, align 4
  %178 = alloca ptr, align 8
  %179 = alloca ptr, align 8
  %180 = alloca i32, align 4
  %181 = alloca i32, align 4
  %182 = alloca i32, align 4
  %183 = alloca ptr, align 8
  %184 = alloca ptr, align 8
  %185 = alloca i32, align 4
  %186 = alloca i32, align 4
  %187 = alloca i32, align 4
  %188 = alloca i32, align 4
  %189 = alloca i32, align 4
  %190 = alloca i32, align 4
  %191 = alloca i32, align 4
  %192 = alloca ptr, align 8
  %193 = alloca ptr, align 8
  %194 = alloca i32, align 4
  %195 = alloca i32, align 4
  %196 = alloca i32, align 4
  %197 = alloca i32, align 4
  %198 = alloca i32, align 4
  %199 = alloca ptr, align 8
  %200 = alloca ptr, align 8
  %201 = alloca i16, align 2
  %202 = alloca i16, align 2
  %203 = alloca i16, align 2
  %204 = alloca i16, align 2
  %205 = alloca i32, align 4
  %206 = alloca i32, align 4
  %207 = alloca i32, align 4
  %208 = alloca i32, align 4
  %209 = alloca i32, align 4
  %210 = alloca i32, align 4
  %211 = alloca i32, align 4
  %212 = alloca i32, align 4
  %213 = alloca ptr, align 8
  %214 = alloca ptr, align 8
  %215 = alloca i32, align 4
  %216 = alloca i32, align 4
  %217 = alloca i32, align 4
  %218 = alloca i32, align 4
  %219 = alloca ptr, align 8
  %220 = alloca ptr, align 8
  %221 = alloca i32, align 4
  %222 = alloca i32, align 4
  %223 = alloca i32, align 4
  %224 = alloca i32, align 4
  %225 = alloca i32, align 4
  %226 = alloca i32, align 4
  %227 = alloca i32, align 4
  %228 = alloca i32, align 4
  %229 = alloca i32, align 4
  %230 = alloca i32, align 4
  %231 = alloca i32, align 4
  %232 = alloca i32, align 4
  %233 = alloca i32, align 4
  %234 = alloca i32, align 4
  %235 = alloca ptr, align 8
  %236 = alloca ptr, align 8
  %237 = alloca i16, align 2
  %238 = alloca i16, align 2
  %239 = alloca i16, align 2
  %240 = alloca i16, align 2
  %241 = alloca i32, align 4
  %242 = alloca i32, align 4
  %243 = alloca i32, align 4
  %244 = alloca i32, align 4
  %245 = alloca i32, align 4
  %246 = alloca i32, align 4
  %247 = alloca ptr, align 8
  %248 = alloca ptr, align 8
  %249 = alloca i16, align 2
  %250 = alloca i16, align 2
  %251 = alloca i16, align 2
  %252 = alloca i16, align 2
  %253 = alloca i32, align 4
  %254 = alloca i32, align 4
  %255 = alloca i32, align 4
  %256 = alloca i32, align 4
  %257 = alloca i32, align 4
  %258 = alloca i32, align 4
  %259 = alloca i32, align 4
  %260 = alloca i32, align 4
  %261 = alloca ptr, align 8
  %262 = alloca ptr, align 8
  %263 = alloca i32, align 4
  %264 = alloca i32, align 4
  %265 = alloca i32, align 4
  %266 = alloca i32, align 4
  %267 = alloca ptr, align 8
  %268 = alloca ptr, align 8
  %269 = alloca ptr, align 8
  %270 = alloca i32, align 4
  %271 = alloca i32, align 4
  %272 = alloca i32, align 4
  %273 = alloca i32, align 4
  %274 = alloca i32, align 4
  %275 = alloca i32, align 4
  %276 = alloca i32, align 4
  %277 = alloca i32, align 4
  %278 = alloca i32, align 4
  %279 = alloca i32, align 4
  %280 = alloca ptr, align 8
  %281 = alloca ptr, align 8
  %282 = alloca ptr, align 8
  %283 = alloca i32, align 4
  %284 = alloca i32, align 4
  %285 = alloca i32, align 4
  %286 = alloca i32, align 4
  %287 = alloca i32, align 4
  %288 = alloca i32, align 4
  %289 = alloca i32, align 4
  %290 = alloca i32, align 4
  %291 = alloca i32, align 4
  %292 = alloca i32, align 4
  %293 = alloca i32, align 4
  %294 = alloca ptr, align 8
  %295 = alloca ptr, align 8
  %296 = alloca ptr, align 8
  %297 = alloca i32, align 4
  %298 = alloca i32, align 4
  %299 = alloca i32, align 4
  %300 = alloca i32, align 4
  %301 = alloca i32, align 4
  %302 = alloca i32, align 4
  %303 = alloca i32, align 4
  %304 = alloca ptr, align 8
  %305 = alloca ptr, align 8
  %306 = alloca i16, align 2
  %307 = alloca i16, align 2
  %308 = alloca i16, align 2
  %309 = alloca i16, align 2
  %310 = alloca i32, align 4
  %311 = alloca i32, align 4
  %312 = alloca i32, align 4
  %313 = alloca i32, align 4
  %314 = alloca i32, align 4
  %315 = alloca i32, align 4
  %316 = alloca i32, align 4
  %317 = alloca i32, align 4
  %318 = alloca ptr, align 8
  %319 = alloca ptr, align 8
  %320 = alloca i32, align 4
  %321 = alloca i32, align 4
  %322 = alloca i32, align 4
  %323 = alloca i32, align 4
  %324 = alloca ptr, align 8
  %325 = alloca ptr, align 8
  %326 = alloca i32, align 4
  %327 = alloca i32, align 4
  %328 = alloca i32, align 4
  %329 = alloca i32, align 4
  %330 = alloca i32, align 4
  %331 = alloca i32, align 4
  %332 = alloca i32, align 4
  %333 = alloca i32, align 4
  %334 = alloca i32, align 4
  %335 = alloca i32, align 4
  %336 = alloca i32, align 4
  %337 = alloca i32, align 4
  %338 = alloca i32, align 4
  %339 = alloca i32, align 4
  %340 = alloca ptr, align 8
  %341 = alloca ptr, align 8
  %342 = alloca i16, align 2
  %343 = alloca i16, align 2
  %344 = alloca i16, align 2
  %345 = alloca i16, align 2
  %346 = alloca i32, align 4
  %347 = alloca i32, align 4
  %348 = alloca i32, align 4
  %349 = alloca i32, align 4
  %350 = alloca i32, align 4
  %351 = alloca i32, align 4
  %352 = alloca ptr, align 8
  %353 = alloca ptr, align 8
  %354 = alloca i16, align 2
  %355 = alloca i16, align 2
  %356 = alloca i16, align 2
  %357 = alloca i16, align 2
  %358 = alloca i32, align 4
  %359 = alloca i32, align 4
  %360 = alloca i32, align 4
  %361 = alloca i32, align 4
  %362 = alloca i32, align 4
  %363 = alloca i32, align 4
  %364 = alloca i32, align 4
  %365 = alloca i32, align 4
  %366 = alloca ptr, align 8
  %367 = alloca ptr, align 8
  %368 = alloca i32, align 4
  %369 = alloca i32, align 4
  %370 = alloca i32, align 4
  %371 = alloca i32, align 4
  %372 = alloca ptr, align 8
  %373 = alloca ptr, align 8
  %374 = alloca ptr, align 8
  %375 = alloca i32, align 4
  %376 = alloca i32, align 4
  %377 = alloca i32, align 4
  %378 = alloca i32, align 4
  %379 = alloca i32, align 4
  %380 = alloca i32, align 4
  %381 = alloca i32, align 4
  %382 = alloca i32, align 4
  %383 = alloca i32, align 4
  %384 = alloca i32, align 4
  %385 = alloca ptr, align 8
  %386 = alloca ptr, align 8
  %387 = alloca ptr, align 8
  %388 = alloca i32, align 4
  %389 = alloca i32, align 4
  %390 = alloca i32, align 4
  %391 = alloca i32, align 4
  %392 = alloca i32, align 4
  %393 = alloca i32, align 4
  %394 = alloca i32, align 4
  %395 = alloca i32, align 4
  %396 = alloca i32, align 4
  %397 = alloca i32, align 4
  %398 = alloca i32, align 4
  %399 = alloca ptr, align 8
  %400 = alloca ptr, align 8
  %401 = alloca ptr, align 8
  %402 = alloca i32, align 4
  %403 = alloca i32, align 4
  %404 = alloca i32, align 4
  %405 = alloca i32, align 4
  %406 = alloca i32, align 4
  %407 = alloca i32, align 4
  %408 = alloca i32, align 4
  %409 = alloca i32, align 4
  %410 = alloca i32, align 4
  %411 = alloca ptr, align 8
  %412 = alloca ptr, align 8
  %413 = alloca ptr, align 8
  %414 = alloca i32, align 4
  %415 = alloca i32, align 4
  %416 = alloca i32, align 4
  %417 = alloca i32, align 4
  %418 = alloca i32, align 4
  %419 = alloca i32, align 4
  %420 = alloca i32, align 4
  %421 = alloca i32, align 4
  %422 = alloca i32, align 4
  %423 = alloca %struct.float64, align 4
  %424 = alloca i32, align 4
  %425 = alloca i32, align 4
  %426 = alloca i32, align 4
  %427 = alloca i32, align 4
  %428 = alloca %struct.float64, align 4
  %429 = alloca i32, align 4
  %430 = alloca i32, align 4
  %431 = alloca i32, align 4
  %432 = alloca i32, align 4
  %433 = alloca i32, align 4
  %434 = alloca i32, align 4
  %435 = alloca i32, align 4
  %436 = alloca i32, align 4
  %437 = alloca i32, align 4
  %438 = alloca i32, align 4
  %439 = alloca i32, align 4
  %440 = alloca i32, align 4
  %441 = alloca ptr, align 8
  %442 = alloca ptr, align 8
  %443 = alloca ptr, align 8
  %444 = alloca i32, align 4
  %445 = alloca i32, align 4
  %446 = alloca i32, align 4
  %447 = alloca i32, align 4
  %448 = alloca i32, align 4
  %449 = alloca i32, align 4
  %450 = alloca i32, align 4
  %451 = alloca i32, align 4
  %452 = alloca i32, align 4
  %453 = alloca ptr, align 8
  %454 = alloca ptr, align 8
  %455 = alloca i32, align 4
  %456 = alloca %struct.float64, align 4
  %457 = alloca i32, align 4
  %458 = alloca i32, align 4
  %459 = alloca i32, align 4
  %460 = alloca i32, align 4
  %461 = alloca %struct.float64, align 4
  %462 = alloca i32, align 4
  %463 = alloca i32, align 4
  %464 = alloca i32, align 4
  %465 = alloca i32, align 4
  %466 = alloca i32, align 4
  %467 = alloca i32, align 4
  %468 = alloca i32, align 4
  %469 = alloca i32, align 4
  %470 = alloca i32, align 4
  %471 = alloca %struct.float64, align 4
  %472 = alloca %struct.float64, align 4
  %473 = alloca %struct.float64, align 4
  %474 = alloca i32, align 4
  %475 = alloca i32, align 4
  %476 = alloca i32, align 4
  %477 = alloca i32, align 4
  %478 = alloca i32, align 4
  %479 = alloca i32, align 4
  %480 = alloca i32, align 4
  %481 = alloca i32, align 4
  %482 = alloca i32, align 4
  %483 = alloca i32, align 4
  %484 = alloca i32, align 4
  %485 = alloca i32, align 4
  %486 = alloca i32, align 4
  %487 = alloca i32, align 4
  %488 = alloca i32, align 4
  %489 = alloca i32, align 4
  %490 = alloca i32, align 4
  %491 = alloca i32, align 4
  %492 = alloca i32, align 4
  %493 = alloca i32, align 4
  %494 = alloca i32, align 4
  %495 = alloca %struct.float64, align 4
  %496 = alloca %struct.float64, align 4
  %497 = alloca %struct.float64, align 4
  %498 = alloca %struct.float64, align 4
  %499 = alloca %struct.float64, align 4
  %500 = alloca %struct.float64, align 4
  %501 = alloca %struct.float64, align 4
  %502 = alloca %struct.float64, align 4
  %503 = alloca %struct.float64, align 4
  %504 = alloca %struct.float64, align 4
  %505 = alloca %struct.float64, align 4
  %506 = alloca %struct.float64, align 4
  %507 = alloca %struct.float64, align 4
  %508 = alloca i32, align 4
  %509 = alloca i32, align 4
  %510 = alloca i32, align 4
  %511 = alloca i32, align 4
  %512 = alloca i32, align 4
  %513 = alloca i32, align 4
  %514 = alloca i32, align 4
  %515 = alloca i32, align 4
  %516 = alloca i32, align 4
  %517 = alloca %struct.float64, align 4
  %518 = alloca %struct.float64, align 4
  %519 = alloca %struct.float64, align 4
  %520 = alloca i32, align 4
  %521 = alloca i32, align 4
  %522 = alloca i32, align 4
  %523 = alloca i32, align 4
  %524 = alloca %struct.float64, align 4
  %525 = alloca i32, align 4
  %526 = alloca i32, align 4
  %527 = alloca i32, align 4
  %528 = alloca i32, align 4
  %529 = alloca %struct.float64, align 4
  %530 = alloca %struct.float64, align 4
  %531 = alloca %struct.float64, align 4
  %532 = alloca %struct.float64, align 4
  %533 = alloca i32, align 4
  %534 = alloca i32, align 4
  %535 = alloca i32, align 4
  %536 = alloca i32, align 4
  %537 = alloca i32, align 4
  %538 = alloca i32, align 4
  %539 = alloca i32, align 4
  %540 = alloca i32, align 4
  %541 = alloca i32, align 4
  %542 = alloca %struct.float64, align 4
  %543 = alloca %struct.float64, align 4
  %544 = alloca %struct.float64, align 4
  %545 = alloca i32, align 4
  %546 = alloca i32, align 4
  %547 = alloca i32, align 4
  %548 = alloca i32, align 4
  %549 = alloca i32, align 4
  %550 = alloca %struct.float64, align 4
  %551 = alloca i32, align 4
  %552 = alloca i32, align 4
  %553 = alloca i32, align 4
  %554 = alloca i32, align 4
  %555 = alloca %struct.float64, align 4
  %556 = alloca i32, align 4
  %557 = alloca i32, align 4
  %558 = alloca i32, align 4
  %559 = alloca i32, align 4
  %560 = alloca i32, align 4
  %561 = alloca i32, align 4
  %562 = alloca i32, align 4
  %563 = alloca i32, align 4
  %564 = alloca i32, align 4
  %565 = alloca i32, align 4
  %566 = alloca i32, align 4
  %567 = alloca ptr, align 8
  %568 = alloca ptr, align 8
  %569 = alloca i32, align 4
  %570 = alloca i32, align 4
  %571 = alloca ptr, align 8
  %572 = alloca ptr, align 8
  %573 = alloca ptr, align 8
  %574 = alloca i32, align 4
  %575 = alloca %struct.float64, align 4
  %576 = alloca i32, align 4
  %577 = alloca i32, align 4
  %578 = alloca i32, align 4
  %579 = alloca i32, align 4
  %580 = alloca i32, align 4
  %581 = alloca i32, align 4
  %582 = alloca i32, align 4
  %583 = alloca i32, align 4
  %584 = alloca i32, align 4
  %585 = alloca i32, align 4
  %586 = alloca i32, align 4
  %587 = alloca ptr, align 8
  %588 = alloca ptr, align 8
  %589 = alloca i32, align 4
  %590 = alloca i32, align 4
  %591 = alloca ptr, align 8
  %592 = alloca ptr, align 8
  %593 = alloca ptr, align 8
  %594 = alloca i32, align 4
  %595 = alloca i32, align 4
  %596 = alloca i32, align 4
  %597 = alloca i32, align 4
  %598 = alloca ptr, align 8
  %599 = alloca ptr, align 8
  %600 = alloca i32, align 4
  %601 = alloca i32, align 4
  %602 = alloca ptr, align 8
  %603 = alloca ptr, align 8
  %604 = alloca i16, align 2
  %605 = alloca i16, align 2
  %606 = alloca i16, align 2
  %607 = alloca i16, align 2
  %608 = alloca i32, align 4
  %609 = alloca i32, align 4
  %610 = alloca i32, align 4
  %611 = alloca i32, align 4
  %612 = alloca i32, align 4
  %613 = alloca i32, align 4
  %614 = alloca ptr, align 8
  %615 = alloca ptr, align 8
  %616 = alloca i16, align 2
  %617 = alloca i16, align 2
  %618 = alloca i16, align 2
  %619 = alloca i16, align 2
  %620 = alloca i32, align 4
  %621 = alloca i32, align 4
  %622 = alloca i32, align 4
  %623 = alloca i32, align 4
  %624 = alloca i32, align 4
  %625 = alloca i32, align 4
  %626 = alloca i32, align 4
  %627 = alloca i32, align 4
  %628 = alloca ptr, align 8
  %629 = alloca ptr, align 8
  %630 = alloca i32, align 4
  %631 = alloca i32, align 4
  %632 = alloca i32, align 4
  %633 = alloca ptr, align 8
  %634 = alloca ptr, align 8
  %635 = alloca i16, align 2
  %636 = alloca i16, align 2
  %637 = alloca i16, align 2
  %638 = alloca i16, align 2
  %639 = alloca i32, align 4
  %640 = alloca i32, align 4
  %641 = alloca i32, align 4
  %642 = alloca i32, align 4
  %643 = alloca i32, align 4
  %644 = alloca i32, align 4
  %645 = alloca i32, align 4
  %646 = alloca i32, align 4
  %647 = alloca ptr, align 8
  %648 = alloca ptr, align 8
  %649 = alloca i32, align 4
  %650 = alloca i32, align 4
  %651 = alloca i32, align 4
  %652 = alloca ptr, align 8
  %653 = alloca ptr, align 8
  %654 = alloca i16, align 2
  %655 = alloca i16, align 2
  %656 = alloca i16, align 2
  %657 = alloca i16, align 2
  %658 = alloca i32, align 4
  %659 = alloca i32, align 4
  %660 = alloca i32, align 4
  %661 = alloca i32, align 4
  %662 = alloca i32, align 4
  %663 = alloca i32, align 4
  %664 = alloca i32, align 4
  %665 = alloca i32, align 4
  %666 = alloca ptr, align 8
  %667 = alloca ptr, align 8
  %668 = alloca i32, align 4
  %669 = alloca i32, align 4
  %670 = alloca i32, align 4
  %671 = alloca i32, align 4
  %672 = alloca i32, align 4
  %673 = alloca ptr, align 8
  %674 = alloca ptr, align 8
  %675 = alloca i32, align 4
  %676 = alloca i32, align 4
  %677 = alloca i32, align 4
  %678 = alloca i32, align 4
  %679 = alloca i32, align 4
  %680 = alloca ptr, align 8
  %681 = alloca ptr, align 8
  %682 = alloca ptr, align 8
  %683 = alloca ptr, align 8
  %684 = alloca i32, align 4
  %685 = alloca i32, align 4
  %686 = alloca i32, align 4
  %687 = alloca i32, align 4
  %688 = alloca i32, align 4
  %689 = alloca i32, align 4
  %690 = alloca i32, align 4
  %691 = alloca i32, align 4
  %692 = alloca i32, align 4
  %693 = alloca i32, align 4
  %694 = alloca ptr, align 8
  %695 = alloca ptr, align 8
  %696 = alloca i32, align 4
  %697 = alloca i32, align 4
  %698 = alloca i32, align 4
  %699 = alloca i32, align 4
  %700 = alloca i32, align 4
  %701 = alloca ptr, align 8
  %702 = alloca ptr, align 8
  %703 = alloca ptr, align 8
  %704 = alloca i32, align 4
  %705 = alloca i32, align 4
  %706 = alloca i32, align 4
  %707 = alloca i32, align 4
  %708 = alloca i32, align 4
  %709 = alloca i32, align 4
  %710 = alloca i32, align 4
  %711 = alloca i32, align 4
  %712 = alloca i32, align 4
  %713 = alloca %struct.float64, align 4
  %714 = alloca i32, align 4
  %715 = alloca i32, align 4
  %716 = alloca i32, align 4
  %717 = alloca i32, align 4
  %718 = alloca %struct.float64, align 4
  %719 = alloca i32, align 4
  %720 = alloca i32, align 4
  %721 = alloca i32, align 4
  %722 = alloca i32, align 4
  %723 = alloca i32, align 4
  %724 = alloca i32, align 4
  %725 = alloca i32, align 4
  %726 = alloca i32, align 4
  %727 = alloca i32, align 4
  %728 = alloca i32, align 4
  %729 = alloca i32, align 4
  %730 = alloca i32, align 4
  %731 = alloca ptr, align 8
  %732 = alloca ptr, align 8
  %733 = alloca ptr, align 8
  %734 = alloca i32, align 4
  %735 = alloca i32, align 4
  %736 = alloca i32, align 4
  %737 = alloca i32, align 4
  %738 = alloca i32, align 4
  %739 = alloca i32, align 4
  %740 = alloca i32, align 4
  %741 = alloca i32, align 4
  %742 = alloca i32, align 4
  %743 = alloca ptr, align 8
  %744 = alloca ptr, align 8
  %745 = alloca i32, align 4
  %746 = alloca %struct.float64, align 4
  %747 = alloca i32, align 4
  %748 = alloca i32, align 4
  %749 = alloca i32, align 4
  %750 = alloca i32, align 4
  %751 = alloca %struct.float64, align 4
  %752 = alloca i32, align 4
  %753 = alloca i32, align 4
  %754 = alloca i32, align 4
  %755 = alloca i32, align 4
  %756 = alloca i32, align 4
  %757 = alloca i32, align 4
  %758 = alloca i32, align 4
  %759 = alloca i32, align 4
  %760 = alloca i32, align 4
  %761 = alloca %struct.float64, align 4
  %762 = alloca %struct.float64, align 4
  %763 = alloca %struct.float64, align 4
  %764 = alloca i32, align 4
  %765 = alloca i32, align 4
  %766 = alloca i32, align 4
  %767 = alloca i32, align 4
  %768 = alloca i32, align 4
  %769 = alloca i32, align 4
  %770 = alloca i32, align 4
  %771 = alloca i32, align 4
  %772 = alloca i32, align 4
  %773 = alloca i32, align 4
  %774 = alloca i32, align 4
  %775 = alloca i32, align 4
  %776 = alloca i32, align 4
  %777 = alloca i32, align 4
  %778 = alloca %struct.float64, align 4
  %779 = alloca %struct.float64, align 4
  %780 = alloca i32, align 4
  %781 = alloca i32, align 4
  %782 = alloca i32, align 4
  %783 = alloca i32, align 4
  %784 = alloca i32, align 4
  %785 = alloca i32, align 4
  %786 = alloca i32, align 4
  %787 = alloca i32, align 4
  %788 = alloca i32, align 4
  %789 = alloca ptr, align 8
  %790 = alloca ptr, align 8
  %791 = alloca i32, align 4
  %792 = alloca i32, align 4
  %793 = alloca i32, align 4
  %794 = alloca %struct.float64, align 4
  %795 = alloca i32, align 4
  %796 = alloca i32, align 4
  %797 = alloca i32, align 4
  %798 = alloca i32, align 4
  %799 = alloca %struct.float64, align 4
  %800 = alloca i32, align 4
  %801 = alloca i32, align 4
  %802 = alloca i32, align 4
  %803 = alloca i32, align 4
  %804 = alloca i32, align 4
  %805 = alloca i32, align 4
  %806 = alloca %struct.float64, align 4
  %807 = alloca i32, align 4
  %808 = alloca i32, align 4
  %809 = alloca i32, align 4
  %810 = alloca i32, align 4
  %811 = alloca i32, align 4
  %812 = alloca i32, align 4
  %813 = alloca i32, align 4
  %814 = alloca i32, align 4
  %815 = alloca i32, align 4
  %816 = alloca ptr, align 8
  %817 = alloca ptr, align 8
  %818 = alloca i32, align 4
  %819 = alloca i32, align 4
  %820 = alloca i32, align 4
  %821 = alloca %struct.float64, align 4
  %822 = alloca i32, align 4
  %823 = alloca i32, align 4
  %824 = alloca i32, align 4
  %825 = alloca i32, align 4
  %826 = alloca %struct.float64, align 4
  %827 = alloca i32, align 4
  %828 = alloca i32, align 4
  %829 = alloca i32, align 4
  %830 = alloca i32, align 4
  %831 = alloca i32, align 4
  %832 = alloca i32, align 4
  %833 = alloca %struct.float64, align 4
  %834 = alloca %struct.float64, align 4
  %835 = alloca %struct.float64, align 4
  %836 = alloca %struct.float64, align 4
  %837 = alloca %struct.float64, align 4
  %838 = alloca %struct.float64, align 4
  %839 = alloca %struct.float64, align 4
  %840 = alloca %struct.float64, align 4
  %841 = alloca %struct.float64, align 4
  %842 = alloca %struct.float64, align 4
  %843 = alloca %struct.float64, align 4
  %844 = alloca %struct.float64, align 4
  %845 = alloca i32, align 4
  %846 = alloca i32, align 4
  %847 = alloca i32, align 4
  %848 = alloca i32, align 4
  %849 = alloca i32, align 4
  %850 = alloca i32, align 4
  %851 = alloca i32, align 4
  %852 = alloca i32, align 4
  %853 = alloca i32, align 4
  %854 = alloca %struct.float64, align 4
  %855 = alloca %struct.float64, align 4
  %856 = alloca %struct.float64, align 4
  %857 = alloca i32, align 4
  %858 = alloca i32, align 4
  %859 = alloca i32, align 4
  %860 = alloca i32, align 4
  %861 = alloca %struct.float64, align 4
  %862 = alloca %struct.float64, align 4
  %863 = alloca %struct.float64, align 4
  %864 = alloca %struct.float64, align 4
  %865 = alloca i32, align 4
  %866 = alloca i32, align 4
  %867 = alloca i32, align 4
  %868 = alloca i32, align 4
  %869 = alloca i32, align 4
  %870 = alloca i32, align 4
  %871 = alloca i32, align 4
  %872 = alloca i32, align 4
  %873 = alloca i32, align 4
  %874 = alloca %struct.float64, align 4
  %875 = alloca %struct.float64, align 4
  %876 = alloca %struct.float64, align 4
  %877 = alloca i32, align 4
  %878 = alloca i32, align 4
  %879 = alloca i32, align 4
  %880 = alloca i32, align 4
  %881 = alloca %struct.float64, align 4
  %882 = alloca i32, align 4
  %883 = alloca i32, align 4
  %884 = alloca i32, align 4
  %885 = alloca i32, align 4
  %886 = alloca %struct.float64, align 4
  %887 = alloca %struct.float64, align 4
  %888 = alloca %struct.float64, align 4
  %889 = alloca %struct.float64, align 4
  %890 = alloca i32, align 4
  %891 = alloca i32, align 4
  %892 = alloca i32, align 4
  %893 = alloca i32, align 4
  %894 = alloca i32, align 4
  %895 = alloca i32, align 4
  %896 = alloca i32, align 4
  %897 = alloca i32, align 4
  %898 = alloca i32, align 4
  %899 = alloca %struct.float64, align 4
  %900 = alloca %struct.float64, align 4
  %901 = alloca %struct.float64, align 4
  %902 = alloca i32, align 4
  %903 = alloca i32, align 4
  %904 = alloca i32, align 4
  %905 = alloca i32, align 4
  %906 = alloca %struct.float64, align 4
  %907 = alloca i32, align 4
  %908 = alloca i32, align 4
  %909 = alloca i32, align 4
  %910 = alloca i32, align 4
  %911 = alloca i32, align 4
  %912 = alloca i32, align 4
  %913 = alloca %struct.float64, align 4
  %914 = alloca i32, align 4
  %915 = alloca i32, align 4
  %916 = alloca i32, align 4
  %917 = alloca i32, align 4
  %918 = alloca i32, align 4
  %919 = alloca i32, align 4
  %920 = alloca i32, align 4
  %921 = alloca i32, align 4
  %922 = alloca i32, align 4
  %923 = alloca i32, align 4
  %924 = alloca i32, align 4
  %925 = alloca ptr, align 8
  %926 = alloca ptr, align 8
  %927 = alloca i32, align 4
  %928 = alloca i32, align 4
  %929 = alloca ptr, align 8
  %930 = alloca ptr, align 8
  %931 = alloca ptr, align 8
  %932 = alloca i32, align 4
  %933 = alloca %struct.float64, align 4
  %934 = alloca i32, align 4
  %935 = alloca i32, align 4
  %936 = alloca i32, align 4
  %937 = alloca i32, align 4
  %938 = alloca i32, align 4
  %939 = alloca i32, align 4
  %940 = alloca i32, align 4
  %941 = alloca i32, align 4
  %942 = alloca i32, align 4
  %943 = alloca i32, align 4
  %944 = alloca i32, align 4
  %945 = alloca ptr, align 8
  %946 = alloca ptr, align 8
  %947 = alloca i32, align 4
  %948 = alloca i32, align 4
  %949 = alloca ptr, align 8
  %950 = alloca ptr, align 8
  %951 = alloca ptr, align 8
  %952 = alloca i32, align 4
  %953 = alloca i32, align 4
  %954 = alloca i32, align 4
  %955 = alloca i32, align 4
  %956 = alloca ptr, align 8
  %957 = alloca ptr, align 8
  %958 = alloca i32, align 4
  %959 = alloca i32, align 4
  %960 = alloca i32, align 4
  %961 = alloca ptr, align 8
  %962 = alloca ptr, align 8
  %963 = alloca i32, align 4
  %964 = alloca i32, align 4
  %965 = alloca i32, align 4
  %966 = alloca i32, align 4
  %967 = alloca i32, align 4
  %968 = alloca i32, align 4
  %969 = alloca i32, align 4
  %970 = alloca ptr, align 8
  %971 = alloca ptr, align 8
  %972 = alloca i32, align 4
  %973 = alloca i32, align 4
  %974 = alloca i32, align 4
  %975 = alloca i32, align 4
  %976 = alloca i32, align 4
  %977 = alloca ptr, align 8
  %978 = alloca ptr, align 8
  %979 = alloca i16, align 2
  %980 = alloca i16, align 2
  %981 = alloca i16, align 2
  %982 = alloca i16, align 2
  %983 = alloca i32, align 4
  %984 = alloca i32, align 4
  %985 = alloca i32, align 4
  %986 = alloca i32, align 4
  %987 = alloca i32, align 4
  %988 = alloca i32, align 4
  %989 = alloca i32, align 4
  %990 = alloca i32, align 4
  %991 = alloca ptr, align 8
  %992 = alloca ptr, align 8
  %993 = alloca i32, align 4
  %994 = alloca i32, align 4
  %995 = alloca i32, align 4
  %996 = alloca i32, align 4
  %997 = alloca ptr, align 8
  %998 = alloca ptr, align 8
  %999 = alloca i32, align 4
  %1000 = alloca i32, align 4
  %1001 = alloca i32, align 4
  %1002 = alloca i32, align 4
  %1003 = alloca i32, align 4
  %1004 = alloca i32, align 4
  %1005 = alloca i32, align 4
  %1006 = alloca i32, align 4
  %1007 = alloca i32, align 4
  %1008 = alloca i32, align 4
  %1009 = alloca i32, align 4
  %1010 = alloca i32, align 4
  %1011 = alloca i32, align 4
  %1012 = alloca i32, align 4
  %1013 = alloca ptr, align 8
  %1014 = alloca ptr, align 8
  %1015 = alloca i16, align 2
  %1016 = alloca i16, align 2
  %1017 = alloca i16, align 2
  %1018 = alloca i16, align 2
  %1019 = alloca i32, align 4
  %1020 = alloca i32, align 4
  %1021 = alloca i32, align 4
  %1022 = alloca i32, align 4
  %1023 = alloca i32, align 4
  %1024 = alloca i32, align 4
  %1025 = alloca ptr, align 8
  %1026 = alloca ptr, align 8
  %1027 = alloca i16, align 2
  %1028 = alloca i16, align 2
  %1029 = alloca i16, align 2
  %1030 = alloca i16, align 2
  %1031 = alloca i32, align 4
  %1032 = alloca i32, align 4
  %1033 = alloca i32, align 4
  %1034 = alloca i32, align 4
  %1035 = alloca i32, align 4
  %1036 = alloca i32, align 4
  %1037 = alloca i32, align 4
  %1038 = alloca i32, align 4
  %1039 = alloca ptr, align 8
  %1040 = alloca ptr, align 8
  %1041 = alloca i32, align 4
  %1042 = alloca i32, align 4
  %1043 = alloca i32, align 4
  %1044 = alloca i32, align 4
  %1045 = alloca ptr, align 8
  %1046 = alloca ptr, align 8
  %1047 = alloca ptr, align 8
  %1048 = alloca i32, align 4
  %1049 = alloca i32, align 4
  %1050 = alloca i32, align 4
  %1051 = alloca i32, align 4
  %1052 = alloca i32, align 4
  %1053 = alloca i32, align 4
  %1054 = alloca i32, align 4
  %1055 = alloca i32, align 4
  %1056 = alloca i32, align 4
  %1057 = alloca i32, align 4
  %1058 = alloca ptr, align 8
  %1059 = alloca ptr, align 8
  %1060 = alloca ptr, align 8
  %1061 = alloca i32, align 4
  %1062 = alloca i32, align 4
  %1063 = alloca i32, align 4
  %1064 = alloca i32, align 4
  %1065 = alloca i32, align 4
  %1066 = alloca i32, align 4
  %1067 = alloca i32, align 4
  %1068 = alloca i32, align 4
  %1069 = alloca i32, align 4
  %1070 = alloca i32, align 4
  %1071 = alloca i32, align 4
  %1072 = alloca ptr, align 8
  %1073 = alloca ptr, align 8
  %1074 = alloca ptr, align 8
  %1075 = alloca i32, align 4
  %1076 = alloca i32, align 4
  %1077 = alloca i32, align 4
  %1078 = alloca i32, align 4
  %1079 = alloca i32, align 4
  %1080 = alloca i32, align 4
  %1081 = alloca i32, align 4
  %1082 = alloca ptr, align 8
  %1083 = alloca ptr, align 8
  %1084 = alloca i16, align 2
  %1085 = alloca i16, align 2
  %1086 = alloca i16, align 2
  %1087 = alloca i16, align 2
  %1088 = alloca i32, align 4
  %1089 = alloca i32, align 4
  %1090 = alloca i32, align 4
  %1091 = alloca i32, align 4
  %1092 = alloca i32, align 4
  %1093 = alloca i32, align 4
  %1094 = alloca i32, align 4
  %1095 = alloca i32, align 4
  %1096 = alloca ptr, align 8
  %1097 = alloca ptr, align 8
  %1098 = alloca i32, align 4
  %1099 = alloca i32, align 4
  %1100 = alloca i32, align 4
  %1101 = alloca i32, align 4
  %1102 = alloca ptr, align 8
  %1103 = alloca ptr, align 8
  %1104 = alloca i32, align 4
  %1105 = alloca i32, align 4
  %1106 = alloca i32, align 4
  %1107 = alloca i32, align 4
  %1108 = alloca i32, align 4
  %1109 = alloca i32, align 4
  %1110 = alloca i32, align 4
  %1111 = alloca i32, align 4
  %1112 = alloca i32, align 4
  %1113 = alloca i32, align 4
  %1114 = alloca i32, align 4
  %1115 = alloca i32, align 4
  %1116 = alloca i32, align 4
  %1117 = alloca i32, align 4
  %1118 = alloca ptr, align 8
  %1119 = alloca ptr, align 8
  %1120 = alloca i16, align 2
  %1121 = alloca i16, align 2
  %1122 = alloca i16, align 2
  %1123 = alloca i16, align 2
  %1124 = alloca i32, align 4
  %1125 = alloca i32, align 4
  %1126 = alloca i32, align 4
  %1127 = alloca i32, align 4
  %1128 = alloca i32, align 4
  %1129 = alloca i32, align 4
  %1130 = alloca ptr, align 8
  %1131 = alloca ptr, align 8
  %1132 = alloca i16, align 2
  %1133 = alloca i16, align 2
  %1134 = alloca i16, align 2
  %1135 = alloca i16, align 2
  %1136 = alloca i32, align 4
  %1137 = alloca i32, align 4
  %1138 = alloca i32, align 4
  %1139 = alloca i32, align 4
  %1140 = alloca i32, align 4
  %1141 = alloca i32, align 4
  %1142 = alloca i32, align 4
  %1143 = alloca i32, align 4
  %1144 = alloca ptr, align 8
  %1145 = alloca ptr, align 8
  %1146 = alloca i32, align 4
  %1147 = alloca i32, align 4
  %1148 = alloca i32, align 4
  %1149 = alloca i32, align 4
  %1150 = alloca ptr, align 8
  %1151 = alloca ptr, align 8
  %1152 = alloca ptr, align 8
  %1153 = alloca i32, align 4
  %1154 = alloca i32, align 4
  %1155 = alloca i32, align 4
  %1156 = alloca i32, align 4
  %1157 = alloca i32, align 4
  %1158 = alloca i32, align 4
  %1159 = alloca i32, align 4
  %1160 = alloca i32, align 4
  %1161 = alloca i32, align 4
  %1162 = alloca i32, align 4
  %1163 = alloca ptr, align 8
  %1164 = alloca ptr, align 8
  %1165 = alloca ptr, align 8
  %1166 = alloca i32, align 4
  %1167 = alloca i32, align 4
  %1168 = alloca i32, align 4
  %1169 = alloca i32, align 4
  %1170 = alloca i32, align 4
  %1171 = alloca i32, align 4
  %1172 = alloca i32, align 4
  %1173 = alloca i32, align 4
  %1174 = alloca i32, align 4
  %1175 = alloca i32, align 4
  %1176 = alloca i32, align 4
  %1177 = alloca ptr, align 8
  %1178 = alloca ptr, align 8
  %1179 = alloca ptr, align 8
  %1180 = alloca i32, align 4
  %1181 = alloca i32, align 4
  %1182 = alloca i32, align 4
  %1183 = alloca i32, align 4
  %1184 = alloca i32, align 4
  %1185 = alloca i32, align 4
  %1186 = alloca i32, align 4
  %1187 = alloca i32, align 4
  %1188 = alloca i32, align 4
  %1189 = alloca ptr, align 8
  %1190 = alloca ptr, align 8
  %1191 = alloca ptr, align 8
  %1192 = alloca i32, align 4
  %1193 = alloca i32, align 4
  %1194 = alloca i32, align 4
  %1195 = alloca i32, align 4
  %1196 = alloca i32, align 4
  %1197 = alloca i32, align 4
  %1198 = alloca i32, align 4
  %1199 = alloca i32, align 4
  %1200 = alloca i32, align 4
  %1201 = alloca %struct.float64, align 4
  %1202 = alloca i32, align 4
  %1203 = alloca i32, align 4
  %1204 = alloca i32, align 4
  %1205 = alloca i32, align 4
  %1206 = alloca %struct.float64, align 4
  %1207 = alloca i32, align 4
  %1208 = alloca i32, align 4
  %1209 = alloca i32, align 4
  %1210 = alloca i32, align 4
  %1211 = alloca i32, align 4
  %1212 = alloca i32, align 4
  %1213 = alloca i32, align 4
  %1214 = alloca i32, align 4
  %1215 = alloca i32, align 4
  %1216 = alloca i32, align 4
  %1217 = alloca i32, align 4
  %1218 = alloca i32, align 4
  %1219 = alloca ptr, align 8
  %1220 = alloca ptr, align 8
  %1221 = alloca ptr, align 8
  %1222 = alloca i32, align 4
  %1223 = alloca i32, align 4
  %1224 = alloca i32, align 4
  %1225 = alloca i32, align 4
  %1226 = alloca i32, align 4
  %1227 = alloca i32, align 4
  %1228 = alloca i32, align 4
  %1229 = alloca i32, align 4
  %1230 = alloca i32, align 4
  %1231 = alloca ptr, align 8
  %1232 = alloca ptr, align 8
  %1233 = alloca i32, align 4
  %1234 = alloca %struct.float64, align 4
  %1235 = alloca i32, align 4
  %1236 = alloca i32, align 4
  %1237 = alloca i32, align 4
  %1238 = alloca i32, align 4
  %1239 = alloca %struct.float64, align 4
  %1240 = alloca i32, align 4
  %1241 = alloca i32, align 4
  %1242 = alloca i32, align 4
  %1243 = alloca i32, align 4
  %1244 = alloca i32, align 4
  %1245 = alloca i32, align 4
  %1246 = alloca i32, align 4
  %1247 = alloca i32, align 4
  %1248 = alloca i32, align 4
  %1249 = alloca %struct.float64, align 4
  %1250 = alloca %struct.float64, align 4
  %1251 = alloca %struct.float64, align 4
  %1252 = alloca i32, align 4
  %1253 = alloca i32, align 4
  %1254 = alloca i32, align 4
  %1255 = alloca i32, align 4
  %1256 = alloca i32, align 4
  %1257 = alloca i32, align 4
  %1258 = alloca i32, align 4
  %1259 = alloca i32, align 4
  %1260 = alloca i32, align 4
  %1261 = alloca i32, align 4
  %1262 = alloca i32, align 4
  %1263 = alloca i32, align 4
  %1264 = alloca i32, align 4
  %1265 = alloca i32, align 4
  %1266 = alloca i32, align 4
  %1267 = alloca i32, align 4
  %1268 = alloca i32, align 4
  %1269 = alloca i32, align 4
  %1270 = alloca i32, align 4
  %1271 = alloca i32, align 4
  %1272 = alloca i32, align 4
  %1273 = alloca %struct.float64, align 4
  %1274 = alloca %struct.float64, align 4
  %1275 = alloca %struct.float64, align 4
  %1276 = alloca %struct.float64, align 4
  %1277 = alloca %struct.float64, align 4
  %1278 = alloca %struct.float64, align 4
  %1279 = alloca %struct.float64, align 4
  %1280 = alloca %struct.float64, align 4
  %1281 = alloca %struct.float64, align 4
  %1282 = alloca %struct.float64, align 4
  %1283 = alloca %struct.float64, align 4
  %1284 = alloca %struct.float64, align 4
  %1285 = alloca %struct.float64, align 4
  %1286 = alloca i32, align 4
  %1287 = alloca i32, align 4
  %1288 = alloca i32, align 4
  %1289 = alloca i32, align 4
  %1290 = alloca i32, align 4
  %1291 = alloca i32, align 4
  %1292 = alloca i32, align 4
  %1293 = alloca i32, align 4
  %1294 = alloca i32, align 4
  %1295 = alloca %struct.float64, align 4
  %1296 = alloca %struct.float64, align 4
  %1297 = alloca %struct.float64, align 4
  %1298 = alloca i32, align 4
  %1299 = alloca i32, align 4
  %1300 = alloca i32, align 4
  %1301 = alloca i32, align 4
  %1302 = alloca %struct.float64, align 4
  %1303 = alloca i32, align 4
  %1304 = alloca i32, align 4
  %1305 = alloca i32, align 4
  %1306 = alloca i32, align 4
  %1307 = alloca %struct.float64, align 4
  %1308 = alloca %struct.float64, align 4
  %1309 = alloca %struct.float64, align 4
  %1310 = alloca %struct.float64, align 4
  %1311 = alloca i32, align 4
  %1312 = alloca i32, align 4
  %1313 = alloca i32, align 4
  %1314 = alloca i32, align 4
  %1315 = alloca i32, align 4
  %1316 = alloca i32, align 4
  %1317 = alloca i32, align 4
  %1318 = alloca i32, align 4
  %1319 = alloca i32, align 4
  %1320 = alloca %struct.float64, align 4
  %1321 = alloca %struct.float64, align 4
  %1322 = alloca %struct.float64, align 4
  %1323 = alloca i32, align 4
  %1324 = alloca i32, align 4
  %1325 = alloca i32, align 4
  %1326 = alloca i32, align 4
  %1327 = alloca i32, align 4
  %1328 = alloca %struct.float64, align 4
  %1329 = alloca i32, align 4
  %1330 = alloca i32, align 4
  %1331 = alloca i32, align 4
  %1332 = alloca i32, align 4
  %1333 = alloca %struct.float64, align 4
  %1334 = alloca i32, align 4
  %1335 = alloca i32, align 4
  %1336 = alloca i32, align 4
  %1337 = alloca i32, align 4
  %1338 = alloca i32, align 4
  %1339 = alloca i32, align 4
  %1340 = alloca i32, align 4
  %1341 = alloca i32, align 4
  %1342 = alloca i32, align 4
  %1343 = alloca i32, align 4
  %1344 = alloca i32, align 4
  %1345 = alloca ptr, align 8
  %1346 = alloca ptr, align 8
  %1347 = alloca i32, align 4
  %1348 = alloca i32, align 4
  %1349 = alloca ptr, align 8
  %1350 = alloca ptr, align 8
  %1351 = alloca ptr, align 8
  %1352 = alloca i32, align 4
  %1353 = alloca %struct.float64, align 4
  %1354 = alloca i32, align 4
  %1355 = alloca i32, align 4
  %1356 = alloca i32, align 4
  %1357 = alloca i32, align 4
  %1358 = alloca i32, align 4
  %1359 = alloca i32, align 4
  %1360 = alloca i32, align 4
  %1361 = alloca i32, align 4
  %1362 = alloca i32, align 4
  %1363 = alloca i32, align 4
  %1364 = alloca i32, align 4
  %1365 = alloca ptr, align 8
  %1366 = alloca ptr, align 8
  %1367 = alloca i32, align 4
  %1368 = alloca i32, align 4
  %1369 = alloca ptr, align 8
  %1370 = alloca ptr, align 8
  %1371 = alloca ptr, align 8
  %1372 = alloca i32, align 4
  %1373 = alloca i32, align 4
  %1374 = alloca i32, align 4
  %1375 = alloca i32, align 4
  %1376 = alloca ptr, align 8
  %1377 = alloca ptr, align 8
  %1378 = alloca i32, align 4
  %1379 = alloca i32, align 4
  %1380 = alloca ptr, align 8
  %1381 = alloca ptr, align 8
  %1382 = alloca i16, align 2
  %1383 = alloca i16, align 2
  %1384 = alloca i16, align 2
  %1385 = alloca i16, align 2
  %1386 = alloca i32, align 4
  %1387 = alloca i32, align 4
  %1388 = alloca i32, align 4
  %1389 = alloca i32, align 4
  %1390 = alloca i32, align 4
  %1391 = alloca i32, align 4
  %1392 = alloca ptr, align 8
  %1393 = alloca ptr, align 8
  %1394 = alloca i16, align 2
  %1395 = alloca i16, align 2
  %1396 = alloca i16, align 2
  %1397 = alloca i16, align 2
  %1398 = alloca i32, align 4
  %1399 = alloca i32, align 4
  %1400 = alloca i32, align 4
  %1401 = alloca i32, align 4
  %1402 = alloca i32, align 4
  %1403 = alloca i32, align 4
  %1404 = alloca i32, align 4
  %1405 = alloca i32, align 4
  %1406 = alloca ptr, align 8
  %1407 = alloca ptr, align 8
  %1408 = alloca i32, align 4
  %1409 = alloca i32, align 4
  %1410 = alloca i32, align 4
  %1411 = alloca ptr, align 8
  %1412 = alloca ptr, align 8
  %1413 = alloca i16, align 2
  %1414 = alloca i16, align 2
  %1415 = alloca i16, align 2
  %1416 = alloca i16, align 2
  %1417 = alloca i32, align 4
  %1418 = alloca i32, align 4
  %1419 = alloca i32, align 4
  %1420 = alloca i32, align 4
  %1421 = alloca i32, align 4
  %1422 = alloca i32, align 4
  %1423 = alloca i32, align 4
  %1424 = alloca i32, align 4
  %1425 = alloca ptr, align 8
  %1426 = alloca ptr, align 8
  %1427 = alloca i32, align 4
  %1428 = alloca i32, align 4
  %1429 = alloca i32, align 4
  %1430 = alloca ptr, align 8
  %1431 = alloca ptr, align 8
  %1432 = alloca i16, align 2
  %1433 = alloca i16, align 2
  %1434 = alloca i16, align 2
  %1435 = alloca i16, align 2
  %1436 = alloca i32, align 4
  %1437 = alloca i32, align 4
  %1438 = alloca i32, align 4
  %1439 = alloca i32, align 4
  %1440 = alloca i32, align 4
  %1441 = alloca i32, align 4
  %1442 = alloca i32, align 4
  %1443 = alloca i32, align 4
  %1444 = alloca ptr, align 8
  %1445 = alloca ptr, align 8
  %1446 = alloca i32, align 4
  %1447 = alloca i32, align 4
  %1448 = alloca i32, align 4
  %1449 = alloca i32, align 4
  %1450 = alloca i32, align 4
  %1451 = alloca ptr, align 8
  %1452 = alloca ptr, align 8
  %1453 = alloca i32, align 4
  %1454 = alloca i32, align 4
  %1455 = alloca i32, align 4
  %1456 = alloca i32, align 4
  %1457 = alloca i32, align 4
  %1458 = alloca ptr, align 8
  %1459 = alloca ptr, align 8
  %1460 = alloca ptr, align 8
  %1461 = alloca ptr, align 8
  %1462 = alloca i32, align 4
  %1463 = alloca i32, align 4
  %1464 = alloca i32, align 4
  %1465 = alloca i32, align 4
  %1466 = alloca i32, align 4
  %1467 = alloca i32, align 4
  %1468 = alloca i32, align 4
  %1469 = alloca i32, align 4
  %1470 = alloca i32, align 4
  %1471 = alloca i32, align 4
  %1472 = alloca ptr, align 8
  %1473 = alloca ptr, align 8
  %1474 = alloca i32, align 4
  %1475 = alloca i32, align 4
  %1476 = alloca i32, align 4
  %1477 = alloca i32, align 4
  %1478 = alloca i32, align 4
  %1479 = alloca ptr, align 8
  %1480 = alloca ptr, align 8
  %1481 = alloca ptr, align 8
  %1482 = alloca i32, align 4
  %1483 = alloca i32, align 4
  %1484 = alloca i32, align 4
  %1485 = alloca i32, align 4
  %1486 = alloca i32, align 4
  %1487 = alloca i32, align 4
  %1488 = alloca i32, align 4
  %1489 = alloca i32, align 4
  %1490 = alloca i32, align 4
  %1491 = alloca %struct.float64, align 4
  %1492 = alloca i32, align 4
  %1493 = alloca i32, align 4
  %1494 = alloca i32, align 4
  %1495 = alloca i32, align 4
  %1496 = alloca %struct.float64, align 4
  %1497 = alloca i32, align 4
  %1498 = alloca i32, align 4
  %1499 = alloca i32, align 4
  %1500 = alloca i32, align 4
  %1501 = alloca i32, align 4
  %1502 = alloca i32, align 4
  %1503 = alloca i32, align 4
  %1504 = alloca i32, align 4
  %1505 = alloca i32, align 4
  %1506 = alloca i32, align 4
  %1507 = alloca i32, align 4
  %1508 = alloca i32, align 4
  %1509 = alloca ptr, align 8
  %1510 = alloca ptr, align 8
  %1511 = alloca ptr, align 8
  %1512 = alloca i32, align 4
  %1513 = alloca i32, align 4
  %1514 = alloca i32, align 4
  %1515 = alloca i32, align 4
  %1516 = alloca i32, align 4
  %1517 = alloca i32, align 4
  %1518 = alloca i32, align 4
  %1519 = alloca i32, align 4
  %1520 = alloca i32, align 4
  %1521 = alloca ptr, align 8
  %1522 = alloca ptr, align 8
  %1523 = alloca i32, align 4
  %1524 = alloca %struct.float64, align 4
  %1525 = alloca i32, align 4
  %1526 = alloca i32, align 4
  %1527 = alloca i32, align 4
  %1528 = alloca i32, align 4
  %1529 = alloca %struct.float64, align 4
  %1530 = alloca i32, align 4
  %1531 = alloca i32, align 4
  %1532 = alloca i32, align 4
  %1533 = alloca i32, align 4
  %1534 = alloca i32, align 4
  %1535 = alloca i32, align 4
  %1536 = alloca i32, align 4
  %1537 = alloca i32, align 4
  %1538 = alloca i32, align 4
  %1539 = alloca %struct.float64, align 4
  %1540 = alloca %struct.float64, align 4
  %1541 = alloca %struct.float64, align 4
  %1542 = alloca i32, align 4
  %1543 = alloca i32, align 4
  %1544 = alloca i32, align 4
  %1545 = alloca i32, align 4
  %1546 = alloca i32, align 4
  %1547 = alloca i32, align 4
  %1548 = alloca i32, align 4
  %1549 = alloca i32, align 4
  %1550 = alloca i32, align 4
  %1551 = alloca i32, align 4
  %1552 = alloca i32, align 4
  %1553 = alloca i32, align 4
  %1554 = alloca i32, align 4
  %1555 = alloca i32, align 4
  %1556 = alloca %struct.float64, align 4
  %1557 = alloca %struct.float64, align 4
  %1558 = alloca %struct.float64, align 4
  %1559 = alloca %struct.float64, align 4
  %1560 = alloca %struct.float64, align 4
  %1561 = alloca %struct.float64, align 4
  %1562 = alloca %struct.float64, align 4
  %1563 = alloca %struct.float64, align 4
  %1564 = alloca %struct.float64, align 4
  %1565 = alloca i32, align 4
  %1566 = alloca i32, align 4
  %1567 = alloca %struct.float64, align 4
  %1568 = alloca %struct.float64, align 4
  %1569 = alloca i32, align 4
  %1570 = alloca i32, align 4
  %1571 = alloca i32, align 4
  %1572 = alloca double, align 8
  %1573 = alloca double, align 8
  store i32 0, ptr %1569, align 4
  store i32 2, ptr %1570, align 4
  store i32 8, ptr %1571, align 4
  %1574 = load i32, ptr %1570, align 4
  store i32 %1574, ptr %22, align 4
  %1575 = load i32, ptr %22, align 4
  %1576 = icmp eq i32 %1575, 0
  br i1 %1576, label %1577, label %1588

1577:                                             ; preds = %0
  store i32 0, ptr %2, align 4
  store i32 0, ptr %3, align 4
  store i32 0, ptr %4, align 4
  store i32 0, ptr %5, align 4
  %1578 = load i32, ptr %5, align 4
  %1579 = getelementptr inbounds nuw %struct.float64, ptr %1, i32 0, i32 1
  store i32 %1578, ptr %1579, align 4
  %1580 = load i32, ptr %2, align 4
  %1581 = shl i32 %1580, 31
  %1582 = load i32, ptr %3, align 4
  %1583 = shl i32 %1582, 20
  %1584 = add i32 %1581, %1583
  %1585 = load i32, ptr %4, align 4
  %1586 = add i32 %1584, %1585
  store i32 %1586, ptr %1, align 4
  %1587 = load i64, ptr %1, align 4
  store i64 %1587, ptr %21, align 4
  br label %int32_to_float64.exit136

1588:                                             ; preds = %0
  %1589 = load i32, ptr %22, align 4
  %1590 = icmp slt i32 %1589, 0
  %1591 = zext i1 %1590 to i32
  store i32 %1591, ptr %23, align 4
  %1592 = load i32, ptr %23, align 4
  %1593 = icmp ne i32 %1592, 0
  br i1 %1593, label %1594, label %1597

1594:                                             ; preds = %1588
  %1595 = load i32, ptr %22, align 4
  %1596 = sub nsw i32 0, %1595
  br label %1599

1597:                                             ; preds = %1588
  %1598 = load i32, ptr %22, align 4
  br label %1599

1599:                                             ; preds = %1597, %1594
  %1600 = phi i32 [ %1596, %1594 ], [ %1598, %1597 ]
  store i32 %1600, ptr %24, align 4
  %1601 = load i32, ptr %24, align 4
  store i32 %1601, ptr %6, align 4
  store i32 0, ptr %7, align 4
  %1602 = load i32, ptr %6, align 4
  %1603 = icmp ult i32 %1602, 65536
  br i1 %1603, label %1604, label %1609

1604:                                             ; preds = %1599
  %1605 = load i32, ptr %7, align 4
  %1606 = add nsw i32 %1605, 16
  store i32 %1606, ptr %7, align 4
  %1607 = load i32, ptr %6, align 4
  %1608 = shl i32 %1607, 16
  store i32 %1608, ptr %6, align 4
  br label %1609

1609:                                             ; preds = %1604, %1599
  %1610 = load i32, ptr %6, align 4
  %1611 = icmp ult i32 %1610, 16777216
  br i1 %1611, label %1612, label %countLeadingZeros32.exit138

1612:                                             ; preds = %1609
  %1613 = load i32, ptr %7, align 4
  %1614 = add nsw i32 %1613, 8
  store i32 %1614, ptr %7, align 4
  %1615 = load i32, ptr %6, align 4
  %1616 = shl i32 %1615, 8
  store i32 %1616, ptr %6, align 4
  br label %countLeadingZeros32.exit138

countLeadingZeros32.exit138:                      ; preds = %1609, %1612
  %1617 = load i32, ptr %6, align 4
  %1618 = lshr i32 %1617, 24
  %1619 = zext i32 %1618 to i64
  %1620 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %1619
  %1621 = load i32, ptr %1620, align 4
  %1622 = load i32, ptr %7, align 4
  %1623 = add nsw i32 %1622, %1621
  store i32 %1623, ptr %7, align 4
  %1624 = load i32, ptr %7, align 4
  %1625 = sub nsw i32 %1624, 11
  store i32 %1625, ptr %25, align 4
  %1626 = load i32, ptr %25, align 4
  %1627 = icmp sle i32 0, %1626
  br i1 %1627, label %1628, label %1632

1628:                                             ; preds = %countLeadingZeros32.exit138
  %1629 = load i32, ptr %24, align 4
  %1630 = load i32, ptr %25, align 4
  %1631 = shl i32 %1629, %1630
  store i32 %1631, ptr %26, align 4
  store i32 0, ptr %27, align 4
  br label %1674

1632:                                             ; preds = %countLeadingZeros32.exit138
  %1633 = load i32, ptr %24, align 4
  %1634 = load i32, ptr %25, align 4
  %1635 = sub nsw i32 0, %1634
  store i32 %1633, ptr %8, align 4
  store i32 0, ptr %9, align 4
  store i32 %1635, ptr %10, align 4
  store ptr %26, ptr %11, align 8
  store ptr %27, ptr %12, align 8
  %1636 = load i32, ptr %10, align 4
  %1637 = sub nsw i32 0, %1636
  %1638 = and i32 %1637, 31
  store i32 %1638, ptr %15, align 4
  %1639 = load i32, ptr %10, align 4
  %1640 = icmp eq i32 %1639, 0
  br i1 %1640, label %1641, label %1644

1641:                                             ; preds = %1632
  %1642 = load i32, ptr %9, align 4
  store i32 %1642, ptr %14, align 4
  %1643 = load i32, ptr %8, align 4
  store i32 %1643, ptr %13, align 4
  br label %shift64Right.exit137

1644:                                             ; preds = %1632
  %1645 = load i32, ptr %10, align 4
  %1646 = icmp slt i32 %1645, 32
  br i1 %1646, label %1647, label %1658

1647:                                             ; preds = %1644
  %1648 = load i32, ptr %8, align 4
  %1649 = load i32, ptr %15, align 4
  %1650 = shl i32 %1648, %1649
  %1651 = load i32, ptr %9, align 4
  %1652 = load i32, ptr %10, align 4
  %1653 = lshr i32 %1651, %1652
  %1654 = or i32 %1650, %1653
  store i32 %1654, ptr %14, align 4
  %1655 = load i32, ptr %8, align 4
  %1656 = load i32, ptr %10, align 4
  %1657 = lshr i32 %1655, %1656
  store i32 %1657, ptr %13, align 4
  br label %1669

1658:                                             ; preds = %1644
  %1659 = load i32, ptr %10, align 4
  %1660 = icmp slt i32 %1659, 64
  br i1 %1660, label %1661, label %1666

1661:                                             ; preds = %1658
  %1662 = load i32, ptr %8, align 4
  %1663 = load i32, ptr %10, align 4
  %1664 = and i32 %1663, 31
  %1665 = lshr i32 %1662, %1664
  br label %1667

1666:                                             ; preds = %1658
  br label %1667

1667:                                             ; preds = %1666, %1661
  %1668 = phi i32 [ %1665, %1661 ], [ 0, %1666 ]
  store i32 %1668, ptr %14, align 4
  store i32 0, ptr %13, align 4
  br label %1669

1669:                                             ; preds = %1667, %1647
  br label %shift64Right.exit137

shift64Right.exit137:                             ; preds = %1641, %1669
  %1670 = load i32, ptr %14, align 4
  %1671 = load ptr, ptr %12, align 8
  store i32 %1670, ptr %1671, align 4
  %1672 = load i32, ptr %13, align 4
  %1673 = load ptr, ptr %11, align 8
  store i32 %1672, ptr %1673, align 4
  br label %1674

1674:                                             ; preds = %shift64Right.exit137, %1628
  %1675 = load i32, ptr %23, align 4
  %1676 = load i32, ptr %25, align 4
  %1677 = sub nsw i32 1042, %1676
  %1678 = load i32, ptr %26, align 4
  %1679 = load i32, ptr %27, align 4
  store i32 %1675, ptr %17, align 4
  store i32 %1677, ptr %18, align 4
  store i32 %1678, ptr %19, align 4
  store i32 %1679, ptr %20, align 4
  %1680 = load i32, ptr %20, align 4
  %1681 = getelementptr inbounds nuw %struct.float64, ptr %16, i32 0, i32 1
  store i32 %1680, ptr %1681, align 4
  %1682 = load i32, ptr %17, align 4
  %1683 = shl i32 %1682, 31
  %1684 = load i32, ptr %18, align 4
  %1685 = shl i32 %1684, 20
  %1686 = add i32 %1683, %1685
  %1687 = load i32, ptr %19, align 4
  %1688 = add i32 %1686, %1687
  store i32 %1688, ptr %16, align 4
  %1689 = load i64, ptr %16, align 4
  store i64 %1689, ptr %21, align 4
  br label %int32_to_float64.exit136

int32_to_float64.exit136:                         ; preds = %1577, %1674
  %1690 = load i64, ptr %21, align 4
  %1691 = shl i64 %1690, 32
  %1692 = lshr i64 %1690, 32
  %1693 = or i64 %1691, %1692
  %1694 = bitcast i64 %1693 to double
  %1695 = load i32, ptr %1571, align 4
  store i32 %1695, ptr %49, align 4
  %1696 = load i32, ptr %49, align 4
  %1697 = icmp eq i32 %1696, 0
  br i1 %1697, label %1698, label %1709

1698:                                             ; preds = %int32_to_float64.exit136
  store i32 0, ptr %29, align 4
  store i32 0, ptr %30, align 4
  store i32 0, ptr %31, align 4
  store i32 0, ptr %32, align 4
  %1699 = load i32, ptr %32, align 4
  %1700 = getelementptr inbounds nuw %struct.float64, ptr %28, i32 0, i32 1
  store i32 %1699, ptr %1700, align 4
  %1701 = load i32, ptr %29, align 4
  %1702 = shl i32 %1701, 31
  %1703 = load i32, ptr %30, align 4
  %1704 = shl i32 %1703, 20
  %1705 = add i32 %1702, %1704
  %1706 = load i32, ptr %31, align 4
  %1707 = add i32 %1705, %1706
  store i32 %1707, ptr %28, align 4
  %1708 = load i64, ptr %28, align 4
  store i64 %1708, ptr %48, align 4
  br label %int32_to_float64.exit133

1709:                                             ; preds = %int32_to_float64.exit136
  %1710 = load i32, ptr %49, align 4
  %1711 = icmp slt i32 %1710, 0
  %1712 = zext i1 %1711 to i32
  store i32 %1712, ptr %50, align 4
  %1713 = load i32, ptr %50, align 4
  %1714 = icmp ne i32 %1713, 0
  br i1 %1714, label %1715, label %1718

1715:                                             ; preds = %1709
  %1716 = load i32, ptr %49, align 4
  %1717 = sub nsw i32 0, %1716
  br label %1720

1718:                                             ; preds = %1709
  %1719 = load i32, ptr %49, align 4
  br label %1720

1720:                                             ; preds = %1718, %1715
  %1721 = phi i32 [ %1717, %1715 ], [ %1719, %1718 ]
  store i32 %1721, ptr %51, align 4
  %1722 = load i32, ptr %51, align 4
  store i32 %1722, ptr %33, align 4
  store i32 0, ptr %34, align 4
  %1723 = load i32, ptr %33, align 4
  %1724 = icmp ult i32 %1723, 65536
  br i1 %1724, label %1725, label %1730

1725:                                             ; preds = %1720
  %1726 = load i32, ptr %34, align 4
  %1727 = add nsw i32 %1726, 16
  store i32 %1727, ptr %34, align 4
  %1728 = load i32, ptr %33, align 4
  %1729 = shl i32 %1728, 16
  store i32 %1729, ptr %33, align 4
  br label %1730

1730:                                             ; preds = %1725, %1720
  %1731 = load i32, ptr %33, align 4
  %1732 = icmp ult i32 %1731, 16777216
  br i1 %1732, label %1733, label %countLeadingZeros32.exit135

1733:                                             ; preds = %1730
  %1734 = load i32, ptr %34, align 4
  %1735 = add nsw i32 %1734, 8
  store i32 %1735, ptr %34, align 4
  %1736 = load i32, ptr %33, align 4
  %1737 = shl i32 %1736, 8
  store i32 %1737, ptr %33, align 4
  br label %countLeadingZeros32.exit135

countLeadingZeros32.exit135:                      ; preds = %1730, %1733
  %1738 = load i32, ptr %33, align 4
  %1739 = lshr i32 %1738, 24
  %1740 = zext i32 %1739 to i64
  %1741 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %1740
  %1742 = load i32, ptr %1741, align 4
  %1743 = load i32, ptr %34, align 4
  %1744 = add nsw i32 %1743, %1742
  store i32 %1744, ptr %34, align 4
  %1745 = load i32, ptr %34, align 4
  %1746 = sub nsw i32 %1745, 11
  store i32 %1746, ptr %52, align 4
  %1747 = load i32, ptr %52, align 4
  %1748 = icmp sle i32 0, %1747
  br i1 %1748, label %1749, label %1753

1749:                                             ; preds = %countLeadingZeros32.exit135
  %1750 = load i32, ptr %51, align 4
  %1751 = load i32, ptr %52, align 4
  %1752 = shl i32 %1750, %1751
  store i32 %1752, ptr %53, align 4
  store i32 0, ptr %54, align 4
  br label %1795

1753:                                             ; preds = %countLeadingZeros32.exit135
  %1754 = load i32, ptr %51, align 4
  %1755 = load i32, ptr %52, align 4
  %1756 = sub nsw i32 0, %1755
  store i32 %1754, ptr %35, align 4
  store i32 0, ptr %36, align 4
  store i32 %1756, ptr %37, align 4
  store ptr %53, ptr %38, align 8
  store ptr %54, ptr %39, align 8
  %1757 = load i32, ptr %37, align 4
  %1758 = sub nsw i32 0, %1757
  %1759 = and i32 %1758, 31
  store i32 %1759, ptr %42, align 4
  %1760 = load i32, ptr %37, align 4
  %1761 = icmp eq i32 %1760, 0
  br i1 %1761, label %1762, label %1765

1762:                                             ; preds = %1753
  %1763 = load i32, ptr %36, align 4
  store i32 %1763, ptr %41, align 4
  %1764 = load i32, ptr %35, align 4
  store i32 %1764, ptr %40, align 4
  br label %shift64Right.exit134

1765:                                             ; preds = %1753
  %1766 = load i32, ptr %37, align 4
  %1767 = icmp slt i32 %1766, 32
  br i1 %1767, label %1768, label %1779

1768:                                             ; preds = %1765
  %1769 = load i32, ptr %35, align 4
  %1770 = load i32, ptr %42, align 4
  %1771 = shl i32 %1769, %1770
  %1772 = load i32, ptr %36, align 4
  %1773 = load i32, ptr %37, align 4
  %1774 = lshr i32 %1772, %1773
  %1775 = or i32 %1771, %1774
  store i32 %1775, ptr %41, align 4
  %1776 = load i32, ptr %35, align 4
  %1777 = load i32, ptr %37, align 4
  %1778 = lshr i32 %1776, %1777
  store i32 %1778, ptr %40, align 4
  br label %1790

1779:                                             ; preds = %1765
  %1780 = load i32, ptr %37, align 4
  %1781 = icmp slt i32 %1780, 64
  br i1 %1781, label %1782, label %1787

1782:                                             ; preds = %1779
  %1783 = load i32, ptr %35, align 4
  %1784 = load i32, ptr %37, align 4
  %1785 = and i32 %1784, 31
  %1786 = lshr i32 %1783, %1785
  br label %1788

1787:                                             ; preds = %1779
  br label %1788

1788:                                             ; preds = %1787, %1782
  %1789 = phi i32 [ %1786, %1782 ], [ 0, %1787 ]
  store i32 %1789, ptr %41, align 4
  store i32 0, ptr %40, align 4
  br label %1790

1790:                                             ; preds = %1788, %1768
  br label %shift64Right.exit134

shift64Right.exit134:                             ; preds = %1762, %1790
  %1791 = load i32, ptr %41, align 4
  %1792 = load ptr, ptr %39, align 8
  store i32 %1791, ptr %1792, align 4
  %1793 = load i32, ptr %40, align 4
  %1794 = load ptr, ptr %38, align 8
  store i32 %1793, ptr %1794, align 4
  br label %1795

1795:                                             ; preds = %shift64Right.exit134, %1749
  %1796 = load i32, ptr %50, align 4
  %1797 = load i32, ptr %52, align 4
  %1798 = sub nsw i32 1042, %1797
  %1799 = load i32, ptr %53, align 4
  %1800 = load i32, ptr %54, align 4
  store i32 %1796, ptr %44, align 4
  store i32 %1798, ptr %45, align 4
  store i32 %1799, ptr %46, align 4
  store i32 %1800, ptr %47, align 4
  %1801 = load i32, ptr %47, align 4
  %1802 = getelementptr inbounds nuw %struct.float64, ptr %43, i32 0, i32 1
  store i32 %1801, ptr %1802, align 4
  %1803 = load i32, ptr %44, align 4
  %1804 = shl i32 %1803, 31
  %1805 = load i32, ptr %45, align 4
  %1806 = shl i32 %1805, 20
  %1807 = add i32 %1804, %1806
  %1808 = load i32, ptr %46, align 4
  %1809 = add i32 %1807, %1808
  store i32 %1809, ptr %43, align 4
  %1810 = load i64, ptr %43, align 4
  store i64 %1810, ptr %48, align 4
  br label %int32_to_float64.exit133

int32_to_float64.exit133:                         ; preds = %1698, %1795
  %1811 = load i64, ptr %48, align 4
  %1812 = shl i64 %1811, 32
  %1813 = lshr i64 %1811, 32
  %1814 = or i64 %1812, %1813
  %1815 = bitcast i64 %1814 to double
  %1816 = bitcast double %1694 to i64
  %1817 = shl i64 %1816, 32
  %1818 = lshr i64 %1816, 32
  %1819 = or i64 %1817, %1818
  %1820 = bitcast double %1815 to i64
  %1821 = shl i64 %1820, 32
  %1822 = lshr i64 %1820, 32
  %1823 = or i64 %1821, %1822
  store i64 %1819, ptr %472, align 4
  store i64 %1823, ptr %473, align 4
  %1824 = load i64, ptr %472, align 4
  store i64 %1824, ptr %55, align 4
  %1825 = getelementptr inbounds nuw %struct.float64, ptr %55, i32 0, i32 1
  %1826 = load i32, ptr %1825, align 4
  store i32 %1826, ptr %481, align 4
  %1827 = load i64, ptr %472, align 4
  store i64 %1827, ptr %56, align 4
  %1828 = load i32, ptr %56, align 4
  %1829 = and i32 %1828, 1048575
  store i32 %1829, ptr %480, align 4
  %1830 = load i64, ptr %472, align 4
  store i64 %1830, ptr %57, align 4
  %1831 = load i32, ptr %57, align 4
  %1832 = lshr i32 %1831, 20
  %1833 = and i32 %1832, 2047
  store i32 %1833, ptr %477, align 4
  %1834 = load i64, ptr %472, align 4
  store i64 %1834, ptr %58, align 4
  %1835 = load i32, ptr %58, align 4
  %1836 = lshr i32 %1835, 31
  store i32 %1836, ptr %474, align 4
  %1837 = load i64, ptr %473, align 4
  store i64 %1837, ptr %59, align 4
  %1838 = getelementptr inbounds nuw %struct.float64, ptr %59, i32 0, i32 1
  %1839 = load i32, ptr %1838, align 4
  store i32 %1839, ptr %483, align 4
  %1840 = load i64, ptr %473, align 4
  store i64 %1840, ptr %60, align 4
  %1841 = load i32, ptr %60, align 4
  %1842 = and i32 %1841, 1048575
  store i32 %1842, ptr %482, align 4
  %1843 = load i64, ptr %473, align 4
  store i64 %1843, ptr %61, align 4
  %1844 = load i32, ptr %61, align 4
  %1845 = lshr i32 %1844, 20
  %1846 = and i32 %1845, 2047
  store i32 %1846, ptr %478, align 4
  %1847 = load i64, ptr %473, align 4
  store i64 %1847, ptr %62, align 4
  %1848 = load i32, ptr %62, align 4
  %1849 = lshr i32 %1848, 31
  store i32 %1849, ptr %475, align 4
  %1850 = load i32, ptr %474, align 4
  %1851 = load i32, ptr %475, align 4
  %1852 = xor i32 %1850, %1851
  store i32 %1852, ptr %476, align 4
  %1853 = load i32, ptr %477, align 4
  %1854 = icmp eq i32 %1853, 2047
  br i1 %1854, label %1855, label %2217

1855:                                             ; preds = %int32_to_float64.exit133
  %1856 = load i32, ptr %480, align 4
  %1857 = load i32, ptr %481, align 4
  %1858 = or i32 %1856, %1857
  %1859 = icmp ne i32 %1858, 0
  br i1 %1859, label %1860, label %2028

1860:                                             ; preds = %1855
  %1861 = load i64, ptr %472, align 4
  %1862 = load i64, ptr %473, align 4
  store i64 %1861, ptr %77, align 4
  store i64 %1862, ptr %78, align 4
  %1863 = load i64, ptr %77, align 4
  store i64 %1863, ptr %63, align 4
  %1864 = load i32, ptr %63, align 4
  %1865 = shl i32 %1864, 1
  %1866 = icmp ule i32 -2097152, %1865
  br i1 %1866, label %1867, label %float64_is_nan.exit132

1867:                                             ; preds = %1860
  %1868 = getelementptr inbounds nuw %struct.float64, ptr %63, i32 0, i32 1
  %1869 = load i32, ptr %1868, align 4
  %1870 = icmp ne i32 %1869, 0
  br i1 %1870, label %1875, label %1871

1871:                                             ; preds = %1867
  %1872 = load i32, ptr %63, align 4
  %1873 = and i32 %1872, 1048575
  %1874 = icmp ne i32 %1873, 0
  br label %1875

1875:                                             ; preds = %1871, %1867
  %1876 = phi i1 [ true, %1867 ], [ %1874, %1871 ]
  br label %float64_is_nan.exit132

float64_is_nan.exit132:                           ; preds = %1860, %1875
  %1877 = phi i1 [ false, %1860 ], [ %1876, %1875 ]
  %1878 = zext i1 %1877 to i32
  store i32 %1878, ptr %79, align 4
  %1879 = load i64, ptr %77, align 4
  store i64 %1879, ptr %64, align 4
  %1880 = load i32, ptr %64, align 4
  %1881 = lshr i32 %1880, 19
  %1882 = and i32 %1881, 4095
  %1883 = icmp eq i32 %1882, 4094
  br i1 %1883, label %1884, label %float64_is_signaling_nan.exit131

1884:                                             ; preds = %float64_is_nan.exit132
  %1885 = getelementptr inbounds nuw %struct.float64, ptr %64, i32 0, i32 1
  %1886 = load i32, ptr %1885, align 4
  %1887 = icmp ne i32 %1886, 0
  br i1 %1887, label %1892, label %1888

1888:                                             ; preds = %1884
  %1889 = load i32, ptr %64, align 4
  %1890 = and i32 %1889, 524287
  %1891 = icmp ne i32 %1890, 0
  br label %1892

1892:                                             ; preds = %1888, %1884
  %1893 = phi i1 [ true, %1884 ], [ %1891, %1888 ]
  br label %float64_is_signaling_nan.exit131

float64_is_signaling_nan.exit131:                 ; preds = %float64_is_nan.exit132, %1892
  %1894 = phi i1 [ false, %float64_is_nan.exit132 ], [ %1893, %1892 ]
  %1895 = zext i1 %1894 to i32
  store i32 %1895, ptr %80, align 4
  %1896 = load i64, ptr %78, align 4
  store i64 %1896, ptr %65, align 4
  %1897 = load i32, ptr %65, align 4
  %1898 = shl i32 %1897, 1
  %1899 = icmp ule i32 -2097152, %1898
  br i1 %1899, label %1900, label %float64_is_nan.exit130

1900:                                             ; preds = %float64_is_signaling_nan.exit131
  %1901 = getelementptr inbounds nuw %struct.float64, ptr %65, i32 0, i32 1
  %1902 = load i32, ptr %1901, align 4
  %1903 = icmp ne i32 %1902, 0
  br i1 %1903, label %1908, label %1904

1904:                                             ; preds = %1900
  %1905 = load i32, ptr %65, align 4
  %1906 = and i32 %1905, 1048575
  %1907 = icmp ne i32 %1906, 0
  br label %1908

1908:                                             ; preds = %1904, %1900
  %1909 = phi i1 [ true, %1900 ], [ %1907, %1904 ]
  br label %float64_is_nan.exit130

float64_is_nan.exit130:                           ; preds = %float64_is_signaling_nan.exit131, %1908
  %1910 = phi i1 [ false, %float64_is_signaling_nan.exit131 ], [ %1909, %1908 ]
  %1911 = zext i1 %1910 to i32
  store i32 %1911, ptr %81, align 4
  %1912 = load i64, ptr %78, align 4
  store i64 %1912, ptr %66, align 4
  %1913 = load i32, ptr %66, align 4
  %1914 = lshr i32 %1913, 19
  %1915 = and i32 %1914, 4095
  %1916 = icmp eq i32 %1915, 4094
  br i1 %1916, label %1917, label %float64_is_signaling_nan.exit129

1917:                                             ; preds = %float64_is_nan.exit130
  %1918 = getelementptr inbounds nuw %struct.float64, ptr %66, i32 0, i32 1
  %1919 = load i32, ptr %1918, align 4
  %1920 = icmp ne i32 %1919, 0
  br i1 %1920, label %1925, label %1921

1921:                                             ; preds = %1917
  %1922 = load i32, ptr %66, align 4
  %1923 = and i32 %1922, 524287
  %1924 = icmp ne i32 %1923, 0
  br label %1925

1925:                                             ; preds = %1921, %1917
  %1926 = phi i1 [ true, %1917 ], [ %1924, %1921 ]
  br label %float64_is_signaling_nan.exit129

float64_is_signaling_nan.exit129:                 ; preds = %float64_is_nan.exit130, %1925
  %1927 = phi i1 [ false, %float64_is_nan.exit130 ], [ %1926, %1925 ]
  %1928 = zext i1 %1927 to i32
  store i32 %1928, ptr %82, align 4
  %1929 = load i32, ptr %77, align 4
  %1930 = or i32 %1929, 524288
  store i32 %1930, ptr %77, align 4
  %1931 = load i32, ptr %78, align 4
  %1932 = or i32 %1931, 524288
  store i32 %1932, ptr %78, align 4
  %1933 = load i32, ptr %80, align 4
  %1934 = load i32, ptr %82, align 4
  %1935 = or i32 %1933, %1934
  %1936 = icmp ne i32 %1935, 0
  br i1 %1936, label %1937, label %1941

1937:                                             ; preds = %float64_is_signaling_nan.exit129
  store i32 16, ptr %67, align 4
  %1938 = load i32, ptr %67, align 4
  %1939 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1940 = or i32 %1939, %1938
  store i32 %1940, ptr @movlite_inline_float_exception_flags, align 4
  br label %1941

1941:                                             ; preds = %1937, %float64_is_signaling_nan.exit129
  %1942 = load i32, ptr %80, align 4
  %1943 = icmp ne i32 %1942, 0
  br i1 %1943, label %1944, label %1954

1944:                                             ; preds = %1941
  %1945 = load i32, ptr %82, align 4
  %1946 = icmp ne i32 %1945, 0
  br i1 %1946, label %1947, label %1948

1947:                                             ; preds = %1944
  br label %1967

1948:                                             ; preds = %1944
  %1949 = load i32, ptr %81, align 4
  %1950 = icmp ne i32 %1949, 0
  br i1 %1950, label %1951, label %1952

1951:                                             ; preds = %1948
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %76, ptr align 4 %78, i64 8, i1 false)
  br label %1953

1952:                                             ; preds = %1948
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %76, ptr align 4 %77, i64 8, i1 false)
  br label %1953

1953:                                             ; preds = %1952, %1951
  br label %propagateFloat64NaN.exit126

1954:                                             ; preds = %1941
  %1955 = load i32, ptr %79, align 4
  %1956 = icmp ne i32 %1955, 0
  br i1 %1956, label %1957, label %2026

1957:                                             ; preds = %1954
  %1958 = load i32, ptr %82, align 4
  %1959 = load i32, ptr %81, align 4
  %1960 = icmp ne i32 %1959, 0
  %1961 = xor i1 %1960, true
  %1962 = zext i1 %1961 to i32
  %1963 = or i32 %1958, %1962
  %1964 = icmp ne i32 %1963, 0
  br i1 %1964, label %1965, label %1966

1965:                                             ; preds = %1957
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %76, ptr align 4 %77, i64 8, i1 false)
  br label %propagateFloat64NaN.exit126

1966:                                             ; preds = %1957
  br label %1967

1967:                                             ; preds = %1966, %1947
  %1968 = load i32, ptr %77, align 4
  %1969 = shl i32 %1968, 1
  %1970 = getelementptr inbounds nuw %struct.float64, ptr %77, i32 0, i32 1
  %1971 = load i32, ptr %1970, align 4
  %1972 = load i32, ptr %78, align 4
  %1973 = shl i32 %1972, 1
  %1974 = getelementptr inbounds nuw %struct.float64, ptr %78, i32 0, i32 1
  %1975 = load i32, ptr %1974, align 4
  store i32 %1969, ptr %68, align 4
  store i32 %1971, ptr %69, align 4
  store i32 %1973, ptr %70, align 4
  store i32 %1975, ptr %71, align 4
  %1976 = load i32, ptr %68, align 4
  %1977 = load i32, ptr %70, align 4
  %1978 = icmp ult i32 %1976, %1977
  br i1 %1978, label %lt64.exit128, label %1979

1979:                                             ; preds = %1967
  %1980 = load i32, ptr %68, align 4
  %1981 = load i32, ptr %70, align 4
  %1982 = icmp eq i32 %1980, %1981
  br i1 %1982, label %1983, label %1987

1983:                                             ; preds = %1979
  %1984 = load i32, ptr %69, align 4
  %1985 = load i32, ptr %71, align 4
  %1986 = icmp ult i32 %1984, %1985
  br label %1987

1987:                                             ; preds = %1983, %1979
  %1988 = phi i1 [ false, %1979 ], [ %1986, %1983 ]
  br label %lt64.exit128

lt64.exit128:                                     ; preds = %1967, %1987
  %1989 = phi i1 [ true, %1967 ], [ %1988, %1987 ]
  %1990 = zext i1 %1989 to i32
  %1991 = icmp ne i32 %1990, 0
  br i1 %1991, label %1992, label %1993

1992:                                             ; preds = %lt64.exit128
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %76, ptr align 4 %78, i64 8, i1 false)
  br label %propagateFloat64NaN.exit126

1993:                                             ; preds = %lt64.exit128
  %1994 = load i32, ptr %78, align 4
  %1995 = shl i32 %1994, 1
  %1996 = getelementptr inbounds nuw %struct.float64, ptr %78, i32 0, i32 1
  %1997 = load i32, ptr %1996, align 4
  %1998 = load i32, ptr %77, align 4
  %1999 = shl i32 %1998, 1
  %2000 = getelementptr inbounds nuw %struct.float64, ptr %77, i32 0, i32 1
  %2001 = load i32, ptr %2000, align 4
  store i32 %1995, ptr %72, align 4
  store i32 %1997, ptr %73, align 4
  store i32 %1999, ptr %74, align 4
  store i32 %2001, ptr %75, align 4
  %2002 = load i32, ptr %72, align 4
  %2003 = load i32, ptr %74, align 4
  %2004 = icmp ult i32 %2002, %2003
  br i1 %2004, label %lt64.exit127, label %2005

2005:                                             ; preds = %1993
  %2006 = load i32, ptr %72, align 4
  %2007 = load i32, ptr %74, align 4
  %2008 = icmp eq i32 %2006, %2007
  br i1 %2008, label %2009, label %2013

2009:                                             ; preds = %2005
  %2010 = load i32, ptr %73, align 4
  %2011 = load i32, ptr %75, align 4
  %2012 = icmp ult i32 %2010, %2011
  br label %2013

2013:                                             ; preds = %2009, %2005
  %2014 = phi i1 [ false, %2005 ], [ %2012, %2009 ]
  br label %lt64.exit127

lt64.exit127:                                     ; preds = %1993, %2013
  %2015 = phi i1 [ true, %1993 ], [ %2014, %2013 ]
  %2016 = zext i1 %2015 to i32
  %2017 = icmp ne i32 %2016, 0
  br i1 %2017, label %2018, label %2019

2018:                                             ; preds = %lt64.exit127
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %76, ptr align 4 %77, i64 8, i1 false)
  br label %propagateFloat64NaN.exit126

2019:                                             ; preds = %lt64.exit127
  %2020 = load i32, ptr %77, align 4
  %2021 = load i32, ptr %78, align 4
  %2022 = icmp ult i32 %2020, %2021
  br i1 %2022, label %2023, label %2024

2023:                                             ; preds = %2019
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %76, ptr align 4 %77, i64 8, i1 false)
  br label %2025

2024:                                             ; preds = %2019
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %76, ptr align 4 %78, i64 8, i1 false)
  br label %2025

2025:                                             ; preds = %2024, %2023
  br label %propagateFloat64NaN.exit126

2026:                                             ; preds = %1954
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %76, ptr align 4 %78, i64 8, i1 false)
  br label %propagateFloat64NaN.exit126

propagateFloat64NaN.exit126:                      ; preds = %1953, %1965, %1992, %2018, %2025, %2026
  %2027 = load i64, ptr %76, align 4
  store i64 %2027, ptr %471, align 4
  br label %float64_div.exit92

2028:                                             ; preds = %1855
  %2029 = load i32, ptr %478, align 4
  %2030 = icmp eq i32 %2029, 2047
  br i1 %2030, label %2031, label %2205

2031:                                             ; preds = %2028
  %2032 = load i32, ptr %482, align 4
  %2033 = load i32, ptr %483, align 4
  %2034 = or i32 %2032, %2033
  %2035 = icmp ne i32 %2034, 0
  br i1 %2035, label %2036, label %2204

2036:                                             ; preds = %2031
  %2037 = load i64, ptr %472, align 4
  %2038 = load i64, ptr %473, align 4
  store i64 %2037, ptr %97, align 4
  store i64 %2038, ptr %98, align 4
  %2039 = load i64, ptr %97, align 4
  store i64 %2039, ptr %83, align 4
  %2040 = load i32, ptr %83, align 4
  %2041 = shl i32 %2040, 1
  %2042 = icmp ule i32 -2097152, %2041
  br i1 %2042, label %2043, label %float64_is_nan.exit125

2043:                                             ; preds = %2036
  %2044 = getelementptr inbounds nuw %struct.float64, ptr %83, i32 0, i32 1
  %2045 = load i32, ptr %2044, align 4
  %2046 = icmp ne i32 %2045, 0
  br i1 %2046, label %2051, label %2047

2047:                                             ; preds = %2043
  %2048 = load i32, ptr %83, align 4
  %2049 = and i32 %2048, 1048575
  %2050 = icmp ne i32 %2049, 0
  br label %2051

2051:                                             ; preds = %2047, %2043
  %2052 = phi i1 [ true, %2043 ], [ %2050, %2047 ]
  br label %float64_is_nan.exit125

float64_is_nan.exit125:                           ; preds = %2036, %2051
  %2053 = phi i1 [ false, %2036 ], [ %2052, %2051 ]
  %2054 = zext i1 %2053 to i32
  store i32 %2054, ptr %99, align 4
  %2055 = load i64, ptr %97, align 4
  store i64 %2055, ptr %84, align 4
  %2056 = load i32, ptr %84, align 4
  %2057 = lshr i32 %2056, 19
  %2058 = and i32 %2057, 4095
  %2059 = icmp eq i32 %2058, 4094
  br i1 %2059, label %2060, label %float64_is_signaling_nan.exit124

2060:                                             ; preds = %float64_is_nan.exit125
  %2061 = getelementptr inbounds nuw %struct.float64, ptr %84, i32 0, i32 1
  %2062 = load i32, ptr %2061, align 4
  %2063 = icmp ne i32 %2062, 0
  br i1 %2063, label %2068, label %2064

2064:                                             ; preds = %2060
  %2065 = load i32, ptr %84, align 4
  %2066 = and i32 %2065, 524287
  %2067 = icmp ne i32 %2066, 0
  br label %2068

2068:                                             ; preds = %2064, %2060
  %2069 = phi i1 [ true, %2060 ], [ %2067, %2064 ]
  br label %float64_is_signaling_nan.exit124

float64_is_signaling_nan.exit124:                 ; preds = %float64_is_nan.exit125, %2068
  %2070 = phi i1 [ false, %float64_is_nan.exit125 ], [ %2069, %2068 ]
  %2071 = zext i1 %2070 to i32
  store i32 %2071, ptr %100, align 4
  %2072 = load i64, ptr %98, align 4
  store i64 %2072, ptr %85, align 4
  %2073 = load i32, ptr %85, align 4
  %2074 = shl i32 %2073, 1
  %2075 = icmp ule i32 -2097152, %2074
  br i1 %2075, label %2076, label %float64_is_nan.exit123

2076:                                             ; preds = %float64_is_signaling_nan.exit124
  %2077 = getelementptr inbounds nuw %struct.float64, ptr %85, i32 0, i32 1
  %2078 = load i32, ptr %2077, align 4
  %2079 = icmp ne i32 %2078, 0
  br i1 %2079, label %2084, label %2080

2080:                                             ; preds = %2076
  %2081 = load i32, ptr %85, align 4
  %2082 = and i32 %2081, 1048575
  %2083 = icmp ne i32 %2082, 0
  br label %2084

2084:                                             ; preds = %2080, %2076
  %2085 = phi i1 [ true, %2076 ], [ %2083, %2080 ]
  br label %float64_is_nan.exit123

float64_is_nan.exit123:                           ; preds = %float64_is_signaling_nan.exit124, %2084
  %2086 = phi i1 [ false, %float64_is_signaling_nan.exit124 ], [ %2085, %2084 ]
  %2087 = zext i1 %2086 to i32
  store i32 %2087, ptr %101, align 4
  %2088 = load i64, ptr %98, align 4
  store i64 %2088, ptr %86, align 4
  %2089 = load i32, ptr %86, align 4
  %2090 = lshr i32 %2089, 19
  %2091 = and i32 %2090, 4095
  %2092 = icmp eq i32 %2091, 4094
  br i1 %2092, label %2093, label %float64_is_signaling_nan.exit122

2093:                                             ; preds = %float64_is_nan.exit123
  %2094 = getelementptr inbounds nuw %struct.float64, ptr %86, i32 0, i32 1
  %2095 = load i32, ptr %2094, align 4
  %2096 = icmp ne i32 %2095, 0
  br i1 %2096, label %2101, label %2097

2097:                                             ; preds = %2093
  %2098 = load i32, ptr %86, align 4
  %2099 = and i32 %2098, 524287
  %2100 = icmp ne i32 %2099, 0
  br label %2101

2101:                                             ; preds = %2097, %2093
  %2102 = phi i1 [ true, %2093 ], [ %2100, %2097 ]
  br label %float64_is_signaling_nan.exit122

float64_is_signaling_nan.exit122:                 ; preds = %float64_is_nan.exit123, %2101
  %2103 = phi i1 [ false, %float64_is_nan.exit123 ], [ %2102, %2101 ]
  %2104 = zext i1 %2103 to i32
  store i32 %2104, ptr %102, align 4
  %2105 = load i32, ptr %97, align 4
  %2106 = or i32 %2105, 524288
  store i32 %2106, ptr %97, align 4
  %2107 = load i32, ptr %98, align 4
  %2108 = or i32 %2107, 524288
  store i32 %2108, ptr %98, align 4
  %2109 = load i32, ptr %100, align 4
  %2110 = load i32, ptr %102, align 4
  %2111 = or i32 %2109, %2110
  %2112 = icmp ne i32 %2111, 0
  br i1 %2112, label %2113, label %2117

2113:                                             ; preds = %float64_is_signaling_nan.exit122
  store i32 16, ptr %87, align 4
  %2114 = load i32, ptr %87, align 4
  %2115 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2116 = or i32 %2115, %2114
  store i32 %2116, ptr @movlite_inline_float_exception_flags, align 4
  br label %2117

2117:                                             ; preds = %2113, %float64_is_signaling_nan.exit122
  %2118 = load i32, ptr %100, align 4
  %2119 = icmp ne i32 %2118, 0
  br i1 %2119, label %2120, label %2130

2120:                                             ; preds = %2117
  %2121 = load i32, ptr %102, align 4
  %2122 = icmp ne i32 %2121, 0
  br i1 %2122, label %2123, label %2124

2123:                                             ; preds = %2120
  br label %2143

2124:                                             ; preds = %2120
  %2125 = load i32, ptr %101, align 4
  %2126 = icmp ne i32 %2125, 0
  br i1 %2126, label %2127, label %2128

2127:                                             ; preds = %2124
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %96, ptr align 4 %98, i64 8, i1 false)
  br label %2129

2128:                                             ; preds = %2124
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %96, ptr align 4 %97, i64 8, i1 false)
  br label %2129

2129:                                             ; preds = %2128, %2127
  br label %propagateFloat64NaN.exit119

2130:                                             ; preds = %2117
  %2131 = load i32, ptr %99, align 4
  %2132 = icmp ne i32 %2131, 0
  br i1 %2132, label %2133, label %2202

2133:                                             ; preds = %2130
  %2134 = load i32, ptr %102, align 4
  %2135 = load i32, ptr %101, align 4
  %2136 = icmp ne i32 %2135, 0
  %2137 = xor i1 %2136, true
  %2138 = zext i1 %2137 to i32
  %2139 = or i32 %2134, %2138
  %2140 = icmp ne i32 %2139, 0
  br i1 %2140, label %2141, label %2142

2141:                                             ; preds = %2133
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %96, ptr align 4 %97, i64 8, i1 false)
  br label %propagateFloat64NaN.exit119

2142:                                             ; preds = %2133
  br label %2143

2143:                                             ; preds = %2142, %2123
  %2144 = load i32, ptr %97, align 4
  %2145 = shl i32 %2144, 1
  %2146 = getelementptr inbounds nuw %struct.float64, ptr %97, i32 0, i32 1
  %2147 = load i32, ptr %2146, align 4
  %2148 = load i32, ptr %98, align 4
  %2149 = shl i32 %2148, 1
  %2150 = getelementptr inbounds nuw %struct.float64, ptr %98, i32 0, i32 1
  %2151 = load i32, ptr %2150, align 4
  store i32 %2145, ptr %88, align 4
  store i32 %2147, ptr %89, align 4
  store i32 %2149, ptr %90, align 4
  store i32 %2151, ptr %91, align 4
  %2152 = load i32, ptr %88, align 4
  %2153 = load i32, ptr %90, align 4
  %2154 = icmp ult i32 %2152, %2153
  br i1 %2154, label %lt64.exit121, label %2155

2155:                                             ; preds = %2143
  %2156 = load i32, ptr %88, align 4
  %2157 = load i32, ptr %90, align 4
  %2158 = icmp eq i32 %2156, %2157
  br i1 %2158, label %2159, label %2163

2159:                                             ; preds = %2155
  %2160 = load i32, ptr %89, align 4
  %2161 = load i32, ptr %91, align 4
  %2162 = icmp ult i32 %2160, %2161
  br label %2163

2163:                                             ; preds = %2159, %2155
  %2164 = phi i1 [ false, %2155 ], [ %2162, %2159 ]
  br label %lt64.exit121

lt64.exit121:                                     ; preds = %2143, %2163
  %2165 = phi i1 [ true, %2143 ], [ %2164, %2163 ]
  %2166 = zext i1 %2165 to i32
  %2167 = icmp ne i32 %2166, 0
  br i1 %2167, label %2168, label %2169

2168:                                             ; preds = %lt64.exit121
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %96, ptr align 4 %98, i64 8, i1 false)
  br label %propagateFloat64NaN.exit119

2169:                                             ; preds = %lt64.exit121
  %2170 = load i32, ptr %98, align 4
  %2171 = shl i32 %2170, 1
  %2172 = getelementptr inbounds nuw %struct.float64, ptr %98, i32 0, i32 1
  %2173 = load i32, ptr %2172, align 4
  %2174 = load i32, ptr %97, align 4
  %2175 = shl i32 %2174, 1
  %2176 = getelementptr inbounds nuw %struct.float64, ptr %97, i32 0, i32 1
  %2177 = load i32, ptr %2176, align 4
  store i32 %2171, ptr %92, align 4
  store i32 %2173, ptr %93, align 4
  store i32 %2175, ptr %94, align 4
  store i32 %2177, ptr %95, align 4
  %2178 = load i32, ptr %92, align 4
  %2179 = load i32, ptr %94, align 4
  %2180 = icmp ult i32 %2178, %2179
  br i1 %2180, label %lt64.exit120, label %2181

2181:                                             ; preds = %2169
  %2182 = load i32, ptr %92, align 4
  %2183 = load i32, ptr %94, align 4
  %2184 = icmp eq i32 %2182, %2183
  br i1 %2184, label %2185, label %2189

2185:                                             ; preds = %2181
  %2186 = load i32, ptr %93, align 4
  %2187 = load i32, ptr %95, align 4
  %2188 = icmp ult i32 %2186, %2187
  br label %2189

2189:                                             ; preds = %2185, %2181
  %2190 = phi i1 [ false, %2181 ], [ %2188, %2185 ]
  br label %lt64.exit120

lt64.exit120:                                     ; preds = %2169, %2189
  %2191 = phi i1 [ true, %2169 ], [ %2190, %2189 ]
  %2192 = zext i1 %2191 to i32
  %2193 = icmp ne i32 %2192, 0
  br i1 %2193, label %2194, label %2195

2194:                                             ; preds = %lt64.exit120
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %96, ptr align 4 %97, i64 8, i1 false)
  br label %propagateFloat64NaN.exit119

2195:                                             ; preds = %lt64.exit120
  %2196 = load i32, ptr %97, align 4
  %2197 = load i32, ptr %98, align 4
  %2198 = icmp ult i32 %2196, %2197
  br i1 %2198, label %2199, label %2200

2199:                                             ; preds = %2195
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %96, ptr align 4 %97, i64 8, i1 false)
  br label %2201

2200:                                             ; preds = %2195
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %96, ptr align 4 %98, i64 8, i1 false)
  br label %2201

2201:                                             ; preds = %2200, %2199
  br label %propagateFloat64NaN.exit119

2202:                                             ; preds = %2130
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %96, ptr align 4 %98, i64 8, i1 false)
  br label %propagateFloat64NaN.exit119

propagateFloat64NaN.exit119:                      ; preds = %2129, %2141, %2168, %2194, %2201, %2202
  %2203 = load i64, ptr %96, align 4
  store i64 %2203, ptr %471, align 4
  br label %float64_div.exit92

2204:                                             ; preds = %2031
  br label %2421

2205:                                             ; preds = %2028
  %2206 = load i32, ptr %476, align 4
  store i32 %2206, ptr %104, align 4
  store i32 2047, ptr %105, align 4
  store i32 0, ptr %106, align 4
  store i32 0, ptr %107, align 4
  %2207 = load i32, ptr %107, align 4
  %2208 = getelementptr inbounds nuw %struct.float64, ptr %103, i32 0, i32 1
  store i32 %2207, ptr %2208, align 4
  %2209 = load i32, ptr %104, align 4
  %2210 = shl i32 %2209, 31
  %2211 = load i32, ptr %105, align 4
  %2212 = shl i32 %2211, 20
  %2213 = add i32 %2210, %2212
  %2214 = load i32, ptr %106, align 4
  %2215 = add i32 %2213, %2214
  store i32 %2215, ptr %103, align 4
  %2216 = load i64, ptr %103, align 4
  store i64 %2216, ptr %471, align 4
  br label %float64_div.exit92

2217:                                             ; preds = %int32_to_float64.exit133
  %2218 = load i32, ptr %478, align 4
  %2219 = icmp eq i32 %2218, 2047
  br i1 %2219, label %2220, label %2405

2220:                                             ; preds = %2217
  %2221 = load i32, ptr %482, align 4
  %2222 = load i32, ptr %483, align 4
  %2223 = or i32 %2221, %2222
  %2224 = icmp ne i32 %2223, 0
  br i1 %2224, label %2225, label %2393

2225:                                             ; preds = %2220
  %2226 = load i64, ptr %472, align 4
  %2227 = load i64, ptr %473, align 4
  store i64 %2226, ptr %122, align 4
  store i64 %2227, ptr %123, align 4
  %2228 = load i64, ptr %122, align 4
  store i64 %2228, ptr %108, align 4
  %2229 = load i32, ptr %108, align 4
  %2230 = shl i32 %2229, 1
  %2231 = icmp ule i32 -2097152, %2230
  br i1 %2231, label %2232, label %float64_is_nan.exit118

2232:                                             ; preds = %2225
  %2233 = getelementptr inbounds nuw %struct.float64, ptr %108, i32 0, i32 1
  %2234 = load i32, ptr %2233, align 4
  %2235 = icmp ne i32 %2234, 0
  br i1 %2235, label %2240, label %2236

2236:                                             ; preds = %2232
  %2237 = load i32, ptr %108, align 4
  %2238 = and i32 %2237, 1048575
  %2239 = icmp ne i32 %2238, 0
  br label %2240

2240:                                             ; preds = %2236, %2232
  %2241 = phi i1 [ true, %2232 ], [ %2239, %2236 ]
  br label %float64_is_nan.exit118

float64_is_nan.exit118:                           ; preds = %2225, %2240
  %2242 = phi i1 [ false, %2225 ], [ %2241, %2240 ]
  %2243 = zext i1 %2242 to i32
  store i32 %2243, ptr %124, align 4
  %2244 = load i64, ptr %122, align 4
  store i64 %2244, ptr %109, align 4
  %2245 = load i32, ptr %109, align 4
  %2246 = lshr i32 %2245, 19
  %2247 = and i32 %2246, 4095
  %2248 = icmp eq i32 %2247, 4094
  br i1 %2248, label %2249, label %float64_is_signaling_nan.exit117

2249:                                             ; preds = %float64_is_nan.exit118
  %2250 = getelementptr inbounds nuw %struct.float64, ptr %109, i32 0, i32 1
  %2251 = load i32, ptr %2250, align 4
  %2252 = icmp ne i32 %2251, 0
  br i1 %2252, label %2257, label %2253

2253:                                             ; preds = %2249
  %2254 = load i32, ptr %109, align 4
  %2255 = and i32 %2254, 524287
  %2256 = icmp ne i32 %2255, 0
  br label %2257

2257:                                             ; preds = %2253, %2249
  %2258 = phi i1 [ true, %2249 ], [ %2256, %2253 ]
  br label %float64_is_signaling_nan.exit117

float64_is_signaling_nan.exit117:                 ; preds = %float64_is_nan.exit118, %2257
  %2259 = phi i1 [ false, %float64_is_nan.exit118 ], [ %2258, %2257 ]
  %2260 = zext i1 %2259 to i32
  store i32 %2260, ptr %125, align 4
  %2261 = load i64, ptr %123, align 4
  store i64 %2261, ptr %110, align 4
  %2262 = load i32, ptr %110, align 4
  %2263 = shl i32 %2262, 1
  %2264 = icmp ule i32 -2097152, %2263
  br i1 %2264, label %2265, label %float64_is_nan.exit116

2265:                                             ; preds = %float64_is_signaling_nan.exit117
  %2266 = getelementptr inbounds nuw %struct.float64, ptr %110, i32 0, i32 1
  %2267 = load i32, ptr %2266, align 4
  %2268 = icmp ne i32 %2267, 0
  br i1 %2268, label %2273, label %2269

2269:                                             ; preds = %2265
  %2270 = load i32, ptr %110, align 4
  %2271 = and i32 %2270, 1048575
  %2272 = icmp ne i32 %2271, 0
  br label %2273

2273:                                             ; preds = %2269, %2265
  %2274 = phi i1 [ true, %2265 ], [ %2272, %2269 ]
  br label %float64_is_nan.exit116

float64_is_nan.exit116:                           ; preds = %float64_is_signaling_nan.exit117, %2273
  %2275 = phi i1 [ false, %float64_is_signaling_nan.exit117 ], [ %2274, %2273 ]
  %2276 = zext i1 %2275 to i32
  store i32 %2276, ptr %126, align 4
  %2277 = load i64, ptr %123, align 4
  store i64 %2277, ptr %111, align 4
  %2278 = load i32, ptr %111, align 4
  %2279 = lshr i32 %2278, 19
  %2280 = and i32 %2279, 4095
  %2281 = icmp eq i32 %2280, 4094
  br i1 %2281, label %2282, label %float64_is_signaling_nan.exit115

2282:                                             ; preds = %float64_is_nan.exit116
  %2283 = getelementptr inbounds nuw %struct.float64, ptr %111, i32 0, i32 1
  %2284 = load i32, ptr %2283, align 4
  %2285 = icmp ne i32 %2284, 0
  br i1 %2285, label %2290, label %2286

2286:                                             ; preds = %2282
  %2287 = load i32, ptr %111, align 4
  %2288 = and i32 %2287, 524287
  %2289 = icmp ne i32 %2288, 0
  br label %2290

2290:                                             ; preds = %2286, %2282
  %2291 = phi i1 [ true, %2282 ], [ %2289, %2286 ]
  br label %float64_is_signaling_nan.exit115

float64_is_signaling_nan.exit115:                 ; preds = %float64_is_nan.exit116, %2290
  %2292 = phi i1 [ false, %float64_is_nan.exit116 ], [ %2291, %2290 ]
  %2293 = zext i1 %2292 to i32
  store i32 %2293, ptr %127, align 4
  %2294 = load i32, ptr %122, align 4
  %2295 = or i32 %2294, 524288
  store i32 %2295, ptr %122, align 4
  %2296 = load i32, ptr %123, align 4
  %2297 = or i32 %2296, 524288
  store i32 %2297, ptr %123, align 4
  %2298 = load i32, ptr %125, align 4
  %2299 = load i32, ptr %127, align 4
  %2300 = or i32 %2298, %2299
  %2301 = icmp ne i32 %2300, 0
  br i1 %2301, label %2302, label %2306

2302:                                             ; preds = %float64_is_signaling_nan.exit115
  store i32 16, ptr %112, align 4
  %2303 = load i32, ptr %112, align 4
  %2304 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2305 = or i32 %2304, %2303
  store i32 %2305, ptr @movlite_inline_float_exception_flags, align 4
  br label %2306

2306:                                             ; preds = %2302, %float64_is_signaling_nan.exit115
  %2307 = load i32, ptr %125, align 4
  %2308 = icmp ne i32 %2307, 0
  br i1 %2308, label %2309, label %2319

2309:                                             ; preds = %2306
  %2310 = load i32, ptr %127, align 4
  %2311 = icmp ne i32 %2310, 0
  br i1 %2311, label %2312, label %2313

2312:                                             ; preds = %2309
  br label %2332

2313:                                             ; preds = %2309
  %2314 = load i32, ptr %126, align 4
  %2315 = icmp ne i32 %2314, 0
  br i1 %2315, label %2316, label %2317

2316:                                             ; preds = %2313
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %121, ptr align 4 %123, i64 8, i1 false)
  br label %2318

2317:                                             ; preds = %2313
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %121, ptr align 4 %122, i64 8, i1 false)
  br label %2318

2318:                                             ; preds = %2317, %2316
  br label %propagateFloat64NaN.exit112

2319:                                             ; preds = %2306
  %2320 = load i32, ptr %124, align 4
  %2321 = icmp ne i32 %2320, 0
  br i1 %2321, label %2322, label %2391

2322:                                             ; preds = %2319
  %2323 = load i32, ptr %127, align 4
  %2324 = load i32, ptr %126, align 4
  %2325 = icmp ne i32 %2324, 0
  %2326 = xor i1 %2325, true
  %2327 = zext i1 %2326 to i32
  %2328 = or i32 %2323, %2327
  %2329 = icmp ne i32 %2328, 0
  br i1 %2329, label %2330, label %2331

2330:                                             ; preds = %2322
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %121, ptr align 4 %122, i64 8, i1 false)
  br label %propagateFloat64NaN.exit112

2331:                                             ; preds = %2322
  br label %2332

2332:                                             ; preds = %2331, %2312
  %2333 = load i32, ptr %122, align 4
  %2334 = shl i32 %2333, 1
  %2335 = getelementptr inbounds nuw %struct.float64, ptr %122, i32 0, i32 1
  %2336 = load i32, ptr %2335, align 4
  %2337 = load i32, ptr %123, align 4
  %2338 = shl i32 %2337, 1
  %2339 = getelementptr inbounds nuw %struct.float64, ptr %123, i32 0, i32 1
  %2340 = load i32, ptr %2339, align 4
  store i32 %2334, ptr %113, align 4
  store i32 %2336, ptr %114, align 4
  store i32 %2338, ptr %115, align 4
  store i32 %2340, ptr %116, align 4
  %2341 = load i32, ptr %113, align 4
  %2342 = load i32, ptr %115, align 4
  %2343 = icmp ult i32 %2341, %2342
  br i1 %2343, label %lt64.exit114, label %2344

2344:                                             ; preds = %2332
  %2345 = load i32, ptr %113, align 4
  %2346 = load i32, ptr %115, align 4
  %2347 = icmp eq i32 %2345, %2346
  br i1 %2347, label %2348, label %2352

2348:                                             ; preds = %2344
  %2349 = load i32, ptr %114, align 4
  %2350 = load i32, ptr %116, align 4
  %2351 = icmp ult i32 %2349, %2350
  br label %2352

2352:                                             ; preds = %2348, %2344
  %2353 = phi i1 [ false, %2344 ], [ %2351, %2348 ]
  br label %lt64.exit114

lt64.exit114:                                     ; preds = %2332, %2352
  %2354 = phi i1 [ true, %2332 ], [ %2353, %2352 ]
  %2355 = zext i1 %2354 to i32
  %2356 = icmp ne i32 %2355, 0
  br i1 %2356, label %2357, label %2358

2357:                                             ; preds = %lt64.exit114
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %121, ptr align 4 %123, i64 8, i1 false)
  br label %propagateFloat64NaN.exit112

2358:                                             ; preds = %lt64.exit114
  %2359 = load i32, ptr %123, align 4
  %2360 = shl i32 %2359, 1
  %2361 = getelementptr inbounds nuw %struct.float64, ptr %123, i32 0, i32 1
  %2362 = load i32, ptr %2361, align 4
  %2363 = load i32, ptr %122, align 4
  %2364 = shl i32 %2363, 1
  %2365 = getelementptr inbounds nuw %struct.float64, ptr %122, i32 0, i32 1
  %2366 = load i32, ptr %2365, align 4
  store i32 %2360, ptr %117, align 4
  store i32 %2362, ptr %118, align 4
  store i32 %2364, ptr %119, align 4
  store i32 %2366, ptr %120, align 4
  %2367 = load i32, ptr %117, align 4
  %2368 = load i32, ptr %119, align 4
  %2369 = icmp ult i32 %2367, %2368
  br i1 %2369, label %lt64.exit113, label %2370

2370:                                             ; preds = %2358
  %2371 = load i32, ptr %117, align 4
  %2372 = load i32, ptr %119, align 4
  %2373 = icmp eq i32 %2371, %2372
  br i1 %2373, label %2374, label %2378

2374:                                             ; preds = %2370
  %2375 = load i32, ptr %118, align 4
  %2376 = load i32, ptr %120, align 4
  %2377 = icmp ult i32 %2375, %2376
  br label %2378

2378:                                             ; preds = %2374, %2370
  %2379 = phi i1 [ false, %2370 ], [ %2377, %2374 ]
  br label %lt64.exit113

lt64.exit113:                                     ; preds = %2358, %2378
  %2380 = phi i1 [ true, %2358 ], [ %2379, %2378 ]
  %2381 = zext i1 %2380 to i32
  %2382 = icmp ne i32 %2381, 0
  br i1 %2382, label %2383, label %2384

2383:                                             ; preds = %lt64.exit113
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %121, ptr align 4 %122, i64 8, i1 false)
  br label %propagateFloat64NaN.exit112

2384:                                             ; preds = %lt64.exit113
  %2385 = load i32, ptr %122, align 4
  %2386 = load i32, ptr %123, align 4
  %2387 = icmp ult i32 %2385, %2386
  br i1 %2387, label %2388, label %2389

2388:                                             ; preds = %2384
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %121, ptr align 4 %122, i64 8, i1 false)
  br label %2390

2389:                                             ; preds = %2384
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %121, ptr align 4 %123, i64 8, i1 false)
  br label %2390

2390:                                             ; preds = %2389, %2388
  br label %propagateFloat64NaN.exit112

2391:                                             ; preds = %2319
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %121, ptr align 4 %123, i64 8, i1 false)
  br label %propagateFloat64NaN.exit112

propagateFloat64NaN.exit112:                      ; preds = %2318, %2330, %2357, %2383, %2390, %2391
  %2392 = load i64, ptr %121, align 4
  store i64 %2392, ptr %471, align 4
  br label %float64_div.exit92

2393:                                             ; preds = %2220
  %2394 = load i32, ptr %476, align 4
  store i32 %2394, ptr %129, align 4
  store i32 0, ptr %130, align 4
  store i32 0, ptr %131, align 4
  store i32 0, ptr %132, align 4
  %2395 = load i32, ptr %132, align 4
  %2396 = getelementptr inbounds nuw %struct.float64, ptr %128, i32 0, i32 1
  store i32 %2395, ptr %2396, align 4
  %2397 = load i32, ptr %129, align 4
  %2398 = shl i32 %2397, 31
  %2399 = load i32, ptr %130, align 4
  %2400 = shl i32 %2399, 20
  %2401 = add i32 %2398, %2400
  %2402 = load i32, ptr %131, align 4
  %2403 = add i32 %2401, %2402
  store i32 %2403, ptr %128, align 4
  %2404 = load i64, ptr %128, align 4
  store i64 %2404, ptr %471, align 4
  br label %float64_div.exit92

2405:                                             ; preds = %2217
  %2406 = load i32, ptr %478, align 4
  %2407 = icmp eq i32 %2406, 0
  br i1 %2407, label %2408, label %2550

2408:                                             ; preds = %2405
  %2409 = load i32, ptr %482, align 4
  %2410 = load i32, ptr %483, align 4
  %2411 = or i32 %2409, %2410
  %2412 = icmp eq i32 %2411, 0
  br i1 %2412, label %2413, label %2441

2413:                                             ; preds = %2408
  %2414 = load i32, ptr %477, align 4
  %2415 = load i32, ptr %480, align 4
  %2416 = or i32 %2414, %2415
  %2417 = load i32, ptr %481, align 4
  %2418 = or i32 %2416, %2417
  %2419 = icmp eq i32 %2418, 0
  br i1 %2419, label %2420, label %2426

2420:                                             ; preds = %2413
  br label %2421

2421:                                             ; preds = %2420, %2204
  store i32 16, ptr %133, align 4
  %2422 = load i32, ptr %133, align 4
  %2423 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2424 = or i32 %2423, %2422
  store i32 %2424, ptr @movlite_inline_float_exception_flags, align 4
  %2425 = getelementptr inbounds nuw %struct.float64, ptr %495, i32 0, i32 1
  store i32 0, ptr %2425, align 4
  store i32 -524288, ptr %495, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %471, ptr align 4 %495, i64 8, i1 false)
  br label %float64_div.exit92

2426:                                             ; preds = %2413
  store i32 8, ptr %134, align 4
  %2427 = load i32, ptr %134, align 4
  %2428 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2429 = or i32 %2428, %2427
  store i32 %2429, ptr @movlite_inline_float_exception_flags, align 4
  %2430 = load i32, ptr %476, align 4
  store i32 %2430, ptr %136, align 4
  store i32 2047, ptr %137, align 4
  store i32 0, ptr %138, align 4
  store i32 0, ptr %139, align 4
  %2431 = load i32, ptr %139, align 4
  %2432 = getelementptr inbounds nuw %struct.float64, ptr %135, i32 0, i32 1
  store i32 %2431, ptr %2432, align 4
  %2433 = load i32, ptr %136, align 4
  %2434 = shl i32 %2433, 31
  %2435 = load i32, ptr %137, align 4
  %2436 = shl i32 %2435, 20
  %2437 = add i32 %2434, %2436
  %2438 = load i32, ptr %138, align 4
  %2439 = add i32 %2437, %2438
  store i32 %2439, ptr %135, align 4
  %2440 = load i64, ptr %135, align 4
  store i64 %2440, ptr %471, align 4
  br label %float64_div.exit92

2441:                                             ; preds = %2408
  %2442 = load i32, ptr %482, align 4
  %2443 = load i32, ptr %483, align 4
  store i32 %2442, ptr %149, align 4
  store i32 %2443, ptr %150, align 4
  store ptr %478, ptr %151, align 8
  store ptr %482, ptr %152, align 8
  store ptr %483, ptr %153, align 8
  %2444 = load i32, ptr %149, align 4
  %2445 = icmp eq i32 %2444, 0
  br i1 %2445, label %2446, label %2496

2446:                                             ; preds = %2441
  %2447 = load i32, ptr %150, align 4
  store i32 %2447, ptr %140, align 4
  store i32 0, ptr %141, align 4
  %2448 = load i32, ptr %140, align 4
  %2449 = icmp ult i32 %2448, 65536
  br i1 %2449, label %2450, label %2455

2450:                                             ; preds = %2446
  %2451 = load i32, ptr %141, align 4
  %2452 = add nsw i32 %2451, 16
  store i32 %2452, ptr %141, align 4
  %2453 = load i32, ptr %140, align 4
  %2454 = shl i32 %2453, 16
  store i32 %2454, ptr %140, align 4
  br label %2455

2455:                                             ; preds = %2450, %2446
  %2456 = load i32, ptr %140, align 4
  %2457 = icmp ult i32 %2456, 16777216
  br i1 %2457, label %2458, label %countLeadingZeros32.exit111

2458:                                             ; preds = %2455
  %2459 = load i32, ptr %141, align 4
  %2460 = add nsw i32 %2459, 8
  store i32 %2460, ptr %141, align 4
  %2461 = load i32, ptr %140, align 4
  %2462 = shl i32 %2461, 8
  store i32 %2462, ptr %140, align 4
  br label %countLeadingZeros32.exit111

countLeadingZeros32.exit111:                      ; preds = %2455, %2458
  %2463 = load i32, ptr %140, align 4
  %2464 = lshr i32 %2463, 24
  %2465 = zext i32 %2464 to i64
  %2466 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %2465
  %2467 = load i32, ptr %2466, align 4
  %2468 = load i32, ptr %141, align 4
  %2469 = add nsw i32 %2468, %2467
  store i32 %2469, ptr %141, align 4
  %2470 = load i32, ptr %141, align 4
  %2471 = sub nsw i32 %2470, 11
  store i32 %2471, ptr %154, align 4
  %2472 = load i32, ptr %154, align 4
  %2473 = icmp slt i32 %2472, 0
  br i1 %2473, label %2474, label %2485

2474:                                             ; preds = %countLeadingZeros32.exit111
  %2475 = load i32, ptr %150, align 4
  %2476 = load i32, ptr %154, align 4
  %2477 = sub nsw i32 0, %2476
  %2478 = lshr i32 %2475, %2477
  %2479 = load ptr, ptr %152, align 8
  store i32 %2478, ptr %2479, align 4
  %2480 = load i32, ptr %150, align 4
  %2481 = load i32, ptr %154, align 4
  %2482 = and i32 %2481, 31
  %2483 = shl i32 %2480, %2482
  %2484 = load ptr, ptr %153, align 8
  store i32 %2483, ptr %2484, align 4
  br label %2491

2485:                                             ; preds = %countLeadingZeros32.exit111
  %2486 = load i32, ptr %150, align 4
  %2487 = load i32, ptr %154, align 4
  %2488 = shl i32 %2486, %2487
  %2489 = load ptr, ptr %152, align 8
  store i32 %2488, ptr %2489, align 4
  %2490 = load ptr, ptr %153, align 8
  store i32 0, ptr %2490, align 4
  br label %2491

2491:                                             ; preds = %2485, %2474
  %2492 = load i32, ptr %154, align 4
  %2493 = sub nsw i32 0, %2492
  %2494 = sub nsw i32 %2493, 31
  %2495 = load ptr, ptr %151, align 8
  store i32 %2494, ptr %2495, align 4
  br label %normalizeFloat64Subnormal.exit108

2496:                                             ; preds = %2441
  %2497 = load i32, ptr %149, align 4
  store i32 %2497, ptr %142, align 4
  store i32 0, ptr %143, align 4
  %2498 = load i32, ptr %142, align 4
  %2499 = icmp ult i32 %2498, 65536
  br i1 %2499, label %2500, label %2505

2500:                                             ; preds = %2496
  %2501 = load i32, ptr %143, align 4
  %2502 = add nsw i32 %2501, 16
  store i32 %2502, ptr %143, align 4
  %2503 = load i32, ptr %142, align 4
  %2504 = shl i32 %2503, 16
  store i32 %2504, ptr %142, align 4
  br label %2505

2505:                                             ; preds = %2500, %2496
  %2506 = load i32, ptr %142, align 4
  %2507 = icmp ult i32 %2506, 16777216
  br i1 %2507, label %2508, label %countLeadingZeros32.exit110

2508:                                             ; preds = %2505
  %2509 = load i32, ptr %143, align 4
  %2510 = add nsw i32 %2509, 8
  store i32 %2510, ptr %143, align 4
  %2511 = load i32, ptr %142, align 4
  %2512 = shl i32 %2511, 8
  store i32 %2512, ptr %142, align 4
  br label %countLeadingZeros32.exit110

countLeadingZeros32.exit110:                      ; preds = %2505, %2508
  %2513 = load i32, ptr %142, align 4
  %2514 = lshr i32 %2513, 24
  %2515 = zext i32 %2514 to i64
  %2516 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %2515
  %2517 = load i32, ptr %2516, align 4
  %2518 = load i32, ptr %143, align 4
  %2519 = add nsw i32 %2518, %2517
  store i32 %2519, ptr %143, align 4
  %2520 = load i32, ptr %143, align 4
  %2521 = sub nsw i32 %2520, 11
  store i32 %2521, ptr %154, align 4
  %2522 = load i32, ptr %149, align 4
  %2523 = load i32, ptr %150, align 4
  %2524 = load i32, ptr %154, align 4
  %2525 = load ptr, ptr %152, align 8
  %2526 = load ptr, ptr %153, align 8
  store i32 %2522, ptr %144, align 4
  store i32 %2523, ptr %145, align 4
  store i32 %2524, ptr %146, align 4
  store ptr %2525, ptr %147, align 8
  store ptr %2526, ptr %148, align 8
  %2527 = load i32, ptr %145, align 4
  %2528 = load i32, ptr %146, align 4
  %2529 = shl i32 %2527, %2528
  %2530 = load ptr, ptr %148, align 8
  store i32 %2529, ptr %2530, align 4
  %2531 = load i32, ptr %146, align 4
  %2532 = icmp eq i32 %2531, 0
  br i1 %2532, label %2533, label %2535

2533:                                             ; preds = %countLeadingZeros32.exit110
  %2534 = load i32, ptr %144, align 4
  br label %shortShift64Left.exit109

2535:                                             ; preds = %countLeadingZeros32.exit110
  %2536 = load i32, ptr %144, align 4
  %2537 = load i32, ptr %146, align 4
  %2538 = shl i32 %2536, %2537
  %2539 = load i32, ptr %145, align 4
  %2540 = load i32, ptr %146, align 4
  %2541 = sub nsw i32 0, %2540
  %2542 = and i32 %2541, 31
  %2543 = lshr i32 %2539, %2542
  %2544 = or i32 %2538, %2543
  br label %shortShift64Left.exit109

shortShift64Left.exit109:                         ; preds = %2533, %2535
  %2545 = phi i32 [ %2534, %2533 ], [ %2544, %2535 ]
  %2546 = load ptr, ptr %147, align 8
  store i32 %2545, ptr %2546, align 4
  %2547 = load i32, ptr %154, align 4
  %2548 = sub nsw i32 1, %2547
  %2549 = load ptr, ptr %151, align 8
  store i32 %2548, ptr %2549, align 4
  br label %normalizeFloat64Subnormal.exit108

normalizeFloat64Subnormal.exit108:                ; preds = %2491, %shortShift64Left.exit109
  br label %2550

2550:                                             ; preds = %normalizeFloat64Subnormal.exit108, %2405
  %2551 = load i32, ptr %477, align 4
  %2552 = icmp eq i32 %2551, 0
  br i1 %2552, label %2553, label %2679

2553:                                             ; preds = %2550
  %2554 = load i32, ptr %480, align 4
  %2555 = load i32, ptr %481, align 4
  %2556 = or i32 %2554, %2555
  %2557 = icmp eq i32 %2556, 0
  br i1 %2557, label %2558, label %2570

2558:                                             ; preds = %2553
  %2559 = load i32, ptr %476, align 4
  store i32 %2559, ptr %156, align 4
  store i32 0, ptr %157, align 4
  store i32 0, ptr %158, align 4
  store i32 0, ptr %159, align 4
  %2560 = load i32, ptr %159, align 4
  %2561 = getelementptr inbounds nuw %struct.float64, ptr %155, i32 0, i32 1
  store i32 %2560, ptr %2561, align 4
  %2562 = load i32, ptr %156, align 4
  %2563 = shl i32 %2562, 31
  %2564 = load i32, ptr %157, align 4
  %2565 = shl i32 %2564, 20
  %2566 = add i32 %2563, %2565
  %2567 = load i32, ptr %158, align 4
  %2568 = add i32 %2566, %2567
  store i32 %2568, ptr %155, align 4
  %2569 = load i64, ptr %155, align 4
  store i64 %2569, ptr %471, align 4
  br label %float64_div.exit92

2570:                                             ; preds = %2553
  %2571 = load i32, ptr %480, align 4
  %2572 = load i32, ptr %481, align 4
  store i32 %2571, ptr %169, align 4
  store i32 %2572, ptr %170, align 4
  store ptr %477, ptr %171, align 8
  store ptr %480, ptr %172, align 8
  store ptr %481, ptr %173, align 8
  %2573 = load i32, ptr %169, align 4
  %2574 = icmp eq i32 %2573, 0
  br i1 %2574, label %2575, label %2625

2575:                                             ; preds = %2570
  %2576 = load i32, ptr %170, align 4
  store i32 %2576, ptr %160, align 4
  store i32 0, ptr %161, align 4
  %2577 = load i32, ptr %160, align 4
  %2578 = icmp ult i32 %2577, 65536
  br i1 %2578, label %2579, label %2584

2579:                                             ; preds = %2575
  %2580 = load i32, ptr %161, align 4
  %2581 = add nsw i32 %2580, 16
  store i32 %2581, ptr %161, align 4
  %2582 = load i32, ptr %160, align 4
  %2583 = shl i32 %2582, 16
  store i32 %2583, ptr %160, align 4
  br label %2584

2584:                                             ; preds = %2579, %2575
  %2585 = load i32, ptr %160, align 4
  %2586 = icmp ult i32 %2585, 16777216
  br i1 %2586, label %2587, label %countLeadingZeros32.exit107

2587:                                             ; preds = %2584
  %2588 = load i32, ptr %161, align 4
  %2589 = add nsw i32 %2588, 8
  store i32 %2589, ptr %161, align 4
  %2590 = load i32, ptr %160, align 4
  %2591 = shl i32 %2590, 8
  store i32 %2591, ptr %160, align 4
  br label %countLeadingZeros32.exit107

countLeadingZeros32.exit107:                      ; preds = %2584, %2587
  %2592 = load i32, ptr %160, align 4
  %2593 = lshr i32 %2592, 24
  %2594 = zext i32 %2593 to i64
  %2595 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %2594
  %2596 = load i32, ptr %2595, align 4
  %2597 = load i32, ptr %161, align 4
  %2598 = add nsw i32 %2597, %2596
  store i32 %2598, ptr %161, align 4
  %2599 = load i32, ptr %161, align 4
  %2600 = sub nsw i32 %2599, 11
  store i32 %2600, ptr %174, align 4
  %2601 = load i32, ptr %174, align 4
  %2602 = icmp slt i32 %2601, 0
  br i1 %2602, label %2603, label %2614

2603:                                             ; preds = %countLeadingZeros32.exit107
  %2604 = load i32, ptr %170, align 4
  %2605 = load i32, ptr %174, align 4
  %2606 = sub nsw i32 0, %2605
  %2607 = lshr i32 %2604, %2606
  %2608 = load ptr, ptr %172, align 8
  store i32 %2607, ptr %2608, align 4
  %2609 = load i32, ptr %170, align 4
  %2610 = load i32, ptr %174, align 4
  %2611 = and i32 %2610, 31
  %2612 = shl i32 %2609, %2611
  %2613 = load ptr, ptr %173, align 8
  store i32 %2612, ptr %2613, align 4
  br label %2620

2614:                                             ; preds = %countLeadingZeros32.exit107
  %2615 = load i32, ptr %170, align 4
  %2616 = load i32, ptr %174, align 4
  %2617 = shl i32 %2615, %2616
  %2618 = load ptr, ptr %172, align 8
  store i32 %2617, ptr %2618, align 4
  %2619 = load ptr, ptr %173, align 8
  store i32 0, ptr %2619, align 4
  br label %2620

2620:                                             ; preds = %2614, %2603
  %2621 = load i32, ptr %174, align 4
  %2622 = sub nsw i32 0, %2621
  %2623 = sub nsw i32 %2622, 31
  %2624 = load ptr, ptr %171, align 8
  store i32 %2623, ptr %2624, align 4
  br label %normalizeFloat64Subnormal.exit104

2625:                                             ; preds = %2570
  %2626 = load i32, ptr %169, align 4
  store i32 %2626, ptr %162, align 4
  store i32 0, ptr %163, align 4
  %2627 = load i32, ptr %162, align 4
  %2628 = icmp ult i32 %2627, 65536
  br i1 %2628, label %2629, label %2634

2629:                                             ; preds = %2625
  %2630 = load i32, ptr %163, align 4
  %2631 = add nsw i32 %2630, 16
  store i32 %2631, ptr %163, align 4
  %2632 = load i32, ptr %162, align 4
  %2633 = shl i32 %2632, 16
  store i32 %2633, ptr %162, align 4
  br label %2634

2634:                                             ; preds = %2629, %2625
  %2635 = load i32, ptr %162, align 4
  %2636 = icmp ult i32 %2635, 16777216
  br i1 %2636, label %2637, label %countLeadingZeros32.exit106

2637:                                             ; preds = %2634
  %2638 = load i32, ptr %163, align 4
  %2639 = add nsw i32 %2638, 8
  store i32 %2639, ptr %163, align 4
  %2640 = load i32, ptr %162, align 4
  %2641 = shl i32 %2640, 8
  store i32 %2641, ptr %162, align 4
  br label %countLeadingZeros32.exit106

countLeadingZeros32.exit106:                      ; preds = %2634, %2637
  %2642 = load i32, ptr %162, align 4
  %2643 = lshr i32 %2642, 24
  %2644 = zext i32 %2643 to i64
  %2645 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %2644
  %2646 = load i32, ptr %2645, align 4
  %2647 = load i32, ptr %163, align 4
  %2648 = add nsw i32 %2647, %2646
  store i32 %2648, ptr %163, align 4
  %2649 = load i32, ptr %163, align 4
  %2650 = sub nsw i32 %2649, 11
  store i32 %2650, ptr %174, align 4
  %2651 = load i32, ptr %169, align 4
  %2652 = load i32, ptr %170, align 4
  %2653 = load i32, ptr %174, align 4
  %2654 = load ptr, ptr %172, align 8
  %2655 = load ptr, ptr %173, align 8
  store i32 %2651, ptr %164, align 4
  store i32 %2652, ptr %165, align 4
  store i32 %2653, ptr %166, align 4
  store ptr %2654, ptr %167, align 8
  store ptr %2655, ptr %168, align 8
  %2656 = load i32, ptr %165, align 4
  %2657 = load i32, ptr %166, align 4
  %2658 = shl i32 %2656, %2657
  %2659 = load ptr, ptr %168, align 8
  store i32 %2658, ptr %2659, align 4
  %2660 = load i32, ptr %166, align 4
  %2661 = icmp eq i32 %2660, 0
  br i1 %2661, label %2662, label %2664

2662:                                             ; preds = %countLeadingZeros32.exit106
  %2663 = load i32, ptr %164, align 4
  br label %shortShift64Left.exit105

2664:                                             ; preds = %countLeadingZeros32.exit106
  %2665 = load i32, ptr %164, align 4
  %2666 = load i32, ptr %166, align 4
  %2667 = shl i32 %2665, %2666
  %2668 = load i32, ptr %165, align 4
  %2669 = load i32, ptr %166, align 4
  %2670 = sub nsw i32 0, %2669
  %2671 = and i32 %2670, 31
  %2672 = lshr i32 %2668, %2671
  %2673 = or i32 %2667, %2672
  br label %shortShift64Left.exit105

shortShift64Left.exit105:                         ; preds = %2662, %2664
  %2674 = phi i32 [ %2663, %2662 ], [ %2673, %2664 ]
  %2675 = load ptr, ptr %167, align 8
  store i32 %2674, ptr %2675, align 4
  %2676 = load i32, ptr %174, align 4
  %2677 = sub nsw i32 1, %2676
  %2678 = load ptr, ptr %171, align 8
  store i32 %2677, ptr %2678, align 4
  br label %normalizeFloat64Subnormal.exit104

normalizeFloat64Subnormal.exit104:                ; preds = %2620, %shortShift64Left.exit105
  br label %2679

2679:                                             ; preds = %normalizeFloat64Subnormal.exit104, %2550
  %2680 = load i32, ptr %477, align 4
  %2681 = load i32, ptr %478, align 4
  %2682 = sub nsw i32 %2680, %2681
  %2683 = add nsw i32 %2682, 1021
  store i32 %2683, ptr %479, align 4
  %2684 = load i32, ptr %480, align 4
  %2685 = or i32 %2684, 1048576
  %2686 = load i32, ptr %481, align 4
  store i32 %2685, ptr %175, align 4
  store i32 %2686, ptr %176, align 4
  store i32 11, ptr %177, align 4
  store ptr %480, ptr %178, align 8
  store ptr %481, ptr %179, align 8
  %2687 = load i32, ptr %176, align 4
  %2688 = load i32, ptr %177, align 4
  %2689 = shl i32 %2687, %2688
  %2690 = load ptr, ptr %179, align 8
  store i32 %2689, ptr %2690, align 4
  %2691 = load i32, ptr %177, align 4
  %2692 = icmp eq i32 %2691, 0
  br i1 %2692, label %2693, label %2695

2693:                                             ; preds = %2679
  %2694 = load i32, ptr %175, align 4
  br label %shortShift64Left.exit103

2695:                                             ; preds = %2679
  %2696 = load i32, ptr %175, align 4
  %2697 = load i32, ptr %177, align 4
  %2698 = shl i32 %2696, %2697
  %2699 = load i32, ptr %176, align 4
  %2700 = load i32, ptr %177, align 4
  %2701 = sub nsw i32 0, %2700
  %2702 = and i32 %2701, 31
  %2703 = lshr i32 %2699, %2702
  %2704 = or i32 %2698, %2703
  br label %shortShift64Left.exit103

shortShift64Left.exit103:                         ; preds = %2693, %2695
  %2705 = phi i32 [ %2694, %2693 ], [ %2704, %2695 ]
  %2706 = load ptr, ptr %178, align 8
  store i32 %2705, ptr %2706, align 4
  %2707 = load i32, ptr %482, align 4
  %2708 = or i32 %2707, 1048576
  %2709 = load i32, ptr %483, align 4
  store i32 %2708, ptr %180, align 4
  store i32 %2709, ptr %181, align 4
  store i32 11, ptr %182, align 4
  store ptr %482, ptr %183, align 8
  store ptr %483, ptr %184, align 8
  %2710 = load i32, ptr %181, align 4
  %2711 = load i32, ptr %182, align 4
  %2712 = shl i32 %2710, %2711
  %2713 = load ptr, ptr %184, align 8
  store i32 %2712, ptr %2713, align 4
  %2714 = load i32, ptr %182, align 4
  %2715 = icmp eq i32 %2714, 0
  br i1 %2715, label %2716, label %2718

2716:                                             ; preds = %shortShift64Left.exit103
  %2717 = load i32, ptr %180, align 4
  br label %shortShift64Left.exit102

2718:                                             ; preds = %shortShift64Left.exit103
  %2719 = load i32, ptr %180, align 4
  %2720 = load i32, ptr %182, align 4
  %2721 = shl i32 %2719, %2720
  %2722 = load i32, ptr %181, align 4
  %2723 = load i32, ptr %182, align 4
  %2724 = sub nsw i32 0, %2723
  %2725 = and i32 %2724, 31
  %2726 = lshr i32 %2722, %2725
  %2727 = or i32 %2721, %2726
  br label %shortShift64Left.exit102

shortShift64Left.exit102:                         ; preds = %2716, %2718
  %2728 = phi i32 [ %2717, %2716 ], [ %2727, %2718 ]
  %2729 = load ptr, ptr %183, align 8
  store i32 %2728, ptr %2729, align 4
  %2730 = load i32, ptr %482, align 4
  %2731 = load i32, ptr %483, align 4
  %2732 = load i32, ptr %480, align 4
  %2733 = load i32, ptr %481, align 4
  store i32 %2730, ptr %185, align 4
  store i32 %2731, ptr %186, align 4
  store i32 %2732, ptr %187, align 4
  store i32 %2733, ptr %188, align 4
  %2734 = load i32, ptr %185, align 4
  %2735 = load i32, ptr %187, align 4
  %2736 = icmp ult i32 %2734, %2735
  br i1 %2736, label %le64.exit101, label %2737

2737:                                             ; preds = %shortShift64Left.exit102
  %2738 = load i32, ptr %185, align 4
  %2739 = load i32, ptr %187, align 4
  %2740 = icmp eq i32 %2738, %2739
  br i1 %2740, label %2741, label %2745

2741:                                             ; preds = %2737
  %2742 = load i32, ptr %186, align 4
  %2743 = load i32, ptr %188, align 4
  %2744 = icmp ule i32 %2742, %2743
  br label %2745

2745:                                             ; preds = %2741, %2737
  %2746 = phi i1 [ false, %2737 ], [ %2744, %2741 ]
  br label %le64.exit101

le64.exit101:                                     ; preds = %shortShift64Left.exit102, %2745
  %2747 = phi i1 [ true, %shortShift64Left.exit102 ], [ %2746, %2745 ]
  %2748 = zext i1 %2747 to i32
  %2749 = icmp ne i32 %2748, 0
  br i1 %2749, label %2750, label %2793

2750:                                             ; preds = %le64.exit101
  %2751 = load i32, ptr %480, align 4
  %2752 = load i32, ptr %481, align 4
  store i32 %2751, ptr %189, align 4
  store i32 %2752, ptr %190, align 4
  store i32 1, ptr %191, align 4
  store ptr %480, ptr %192, align 8
  store ptr %481, ptr %193, align 8
  %2753 = load i32, ptr %191, align 4
  %2754 = sub nsw i32 0, %2753
  %2755 = and i32 %2754, 31
  store i32 %2755, ptr %196, align 4
  %2756 = load i32, ptr %191, align 4
  %2757 = icmp eq i32 %2756, 0
  br i1 %2757, label %2758, label %2761

2758:                                             ; preds = %2750
  %2759 = load i32, ptr %190, align 4
  store i32 %2759, ptr %195, align 4
  %2760 = load i32, ptr %189, align 4
  store i32 %2760, ptr %194, align 4
  br label %shift64Right.exit100

2761:                                             ; preds = %2750
  %2762 = load i32, ptr %191, align 4
  %2763 = icmp slt i32 %2762, 32
  br i1 %2763, label %2764, label %2775

2764:                                             ; preds = %2761
  %2765 = load i32, ptr %189, align 4
  %2766 = load i32, ptr %196, align 4
  %2767 = shl i32 %2765, %2766
  %2768 = load i32, ptr %190, align 4
  %2769 = load i32, ptr %191, align 4
  %2770 = lshr i32 %2768, %2769
  %2771 = or i32 %2767, %2770
  store i32 %2771, ptr %195, align 4
  %2772 = load i32, ptr %189, align 4
  %2773 = load i32, ptr %191, align 4
  %2774 = lshr i32 %2772, %2773
  store i32 %2774, ptr %194, align 4
  br label %2786

2775:                                             ; preds = %2761
  %2776 = load i32, ptr %191, align 4
  %2777 = icmp slt i32 %2776, 64
  br i1 %2777, label %2778, label %2783

2778:                                             ; preds = %2775
  %2779 = load i32, ptr %189, align 4
  %2780 = load i32, ptr %191, align 4
  %2781 = and i32 %2780, 31
  %2782 = lshr i32 %2779, %2781
  br label %2784

2783:                                             ; preds = %2775
  br label %2784

2784:                                             ; preds = %2783, %2778
  %2785 = phi i32 [ %2782, %2778 ], [ 0, %2783 ]
  store i32 %2785, ptr %195, align 4
  store i32 0, ptr %194, align 4
  br label %2786

2786:                                             ; preds = %2784, %2764
  br label %shift64Right.exit100

shift64Right.exit100:                             ; preds = %2758, %2786
  %2787 = load i32, ptr %195, align 4
  %2788 = load ptr, ptr %193, align 8
  store i32 %2787, ptr %2788, align 4
  %2789 = load i32, ptr %194, align 4
  %2790 = load ptr, ptr %192, align 8
  store i32 %2789, ptr %2790, align 4
  %2791 = load i32, ptr %479, align 4
  %2792 = add nsw i32 %2791, 1
  store i32 %2792, ptr %479, align 4
  br label %2793

2793:                                             ; preds = %shift64Right.exit100, %le64.exit101
  %2794 = load i32, ptr %480, align 4
  %2795 = load i32, ptr %481, align 4
  %2796 = load i32, ptr %482, align 4
  store i32 %2794, ptr %223, align 4
  store i32 %2795, ptr %224, align 4
  store i32 %2796, ptr %225, align 4
  %2797 = load i32, ptr %225, align 4
  %2798 = load i32, ptr %223, align 4
  %2799 = icmp ule i32 %2797, %2798
  br i1 %2799, label %2800, label %2801

2800:                                             ; preds = %2793
  store i32 -1, ptr %222, align 4
  br label %estimateDiv64To32.exit99

2801:                                             ; preds = %2793
  %2802 = load i32, ptr %225, align 4
  %2803 = lshr i32 %2802, 16
  store i32 %2803, ptr %226, align 4
  %2804 = load i32, ptr %226, align 4
  %2805 = shl i32 %2804, 16
  %2806 = load i32, ptr %223, align 4
  %2807 = icmp ule i32 %2805, %2806
  br i1 %2807, label %2808, label %2809

2808:                                             ; preds = %2801
  br label %2814

2809:                                             ; preds = %2801
  %2810 = load i32, ptr %223, align 4
  %2811 = load i32, ptr %226, align 4
  %2812 = udiv i32 %2810, %2811
  %2813 = shl i32 %2812, 16
  br label %2814

2814:                                             ; preds = %2809, %2808
  %2815 = phi i32 [ -65536, %2808 ], [ %2813, %2809 ]
  store i32 %2815, ptr %232, align 4
  %2816 = load i32, ptr %225, align 4
  %2817 = load i32, ptr %232, align 4
  store i32 %2816, ptr %197, align 4
  store i32 %2817, ptr %198, align 4
  store ptr %230, ptr %199, align 8
  store ptr %231, ptr %200, align 8
  %2818 = load i32, ptr %197, align 4
  %2819 = trunc i32 %2818 to i16
  store i16 %2819, ptr %202, align 2
  %2820 = load i32, ptr %197, align 4
  %2821 = lshr i32 %2820, 16
  %2822 = trunc i32 %2821 to i16
  store i16 %2822, ptr %201, align 2
  %2823 = load i32, ptr %198, align 4
  %2824 = trunc i32 %2823 to i16
  store i16 %2824, ptr %204, align 2
  %2825 = load i32, ptr %198, align 4
  %2826 = lshr i32 %2825, 16
  %2827 = trunc i32 %2826 to i16
  store i16 %2827, ptr %203, align 2
  %2828 = load i16, ptr %202, align 2
  %2829 = zext i16 %2828 to i32
  %2830 = load i16, ptr %204, align 2
  %2831 = zext i16 %2830 to i32
  %2832 = mul i32 %2829, %2831
  store i32 %2832, ptr %208, align 4
  %2833 = load i16, ptr %202, align 2
  %2834 = zext i16 %2833 to i32
  %2835 = load i16, ptr %203, align 2
  %2836 = zext i16 %2835 to i32
  %2837 = mul i32 %2834, %2836
  store i32 %2837, ptr %206, align 4
  %2838 = load i16, ptr %201, align 2
  %2839 = zext i16 %2838 to i32
  %2840 = load i16, ptr %204, align 2
  %2841 = zext i16 %2840 to i32
  %2842 = mul i32 %2839, %2841
  store i32 %2842, ptr %207, align 4
  %2843 = load i16, ptr %201, align 2
  %2844 = zext i16 %2843 to i32
  %2845 = load i16, ptr %203, align 2
  %2846 = zext i16 %2845 to i32
  %2847 = mul i32 %2844, %2846
  store i32 %2847, ptr %205, align 4
  %2848 = load i32, ptr %207, align 4
  %2849 = load i32, ptr %206, align 4
  %2850 = add i32 %2849, %2848
  store i32 %2850, ptr %206, align 4
  %2851 = load i32, ptr %206, align 4
  %2852 = load i32, ptr %207, align 4
  %2853 = icmp ult i32 %2851, %2852
  %2854 = zext i1 %2853 to i32
  %2855 = shl i32 %2854, 16
  %2856 = load i32, ptr %206, align 4
  %2857 = lshr i32 %2856, 16
  %2858 = add i32 %2855, %2857
  %2859 = load i32, ptr %205, align 4
  %2860 = add i32 %2859, %2858
  store i32 %2860, ptr %205, align 4
  %2861 = load i32, ptr %206, align 4
  %2862 = shl i32 %2861, 16
  store i32 %2862, ptr %206, align 4
  %2863 = load i32, ptr %206, align 4
  %2864 = load i32, ptr %208, align 4
  %2865 = add i32 %2864, %2863
  store i32 %2865, ptr %208, align 4
  %2866 = load i32, ptr %208, align 4
  %2867 = load i32, ptr %206, align 4
  %2868 = icmp ult i32 %2866, %2867
  %2869 = zext i1 %2868 to i32
  %2870 = load i32, ptr %205, align 4
  %2871 = add i32 %2870, %2869
  store i32 %2871, ptr %205, align 4
  %2872 = load i32, ptr %208, align 4
  %2873 = load ptr, ptr %200, align 8
  store i32 %2872, ptr %2873, align 4
  %2874 = load i32, ptr %205, align 4
  %2875 = load ptr, ptr %199, align 8
  store i32 %2874, ptr %2875, align 4
  %2876 = load i32, ptr %223, align 4
  %2877 = load i32, ptr %224, align 4
  %2878 = load i32, ptr %230, align 4
  %2879 = load i32, ptr %231, align 4
  store i32 %2876, ptr %209, align 4
  store i32 %2877, ptr %210, align 4
  store i32 %2878, ptr %211, align 4
  store i32 %2879, ptr %212, align 4
  store ptr %228, ptr %213, align 8
  store ptr %229, ptr %214, align 8
  %2880 = load i32, ptr %210, align 4
  %2881 = load i32, ptr %212, align 4
  %2882 = sub i32 %2880, %2881
  %2883 = load ptr, ptr %214, align 8
  store i32 %2882, ptr %2883, align 4
  %2884 = load i32, ptr %209, align 4
  %2885 = load i32, ptr %211, align 4
  %2886 = sub i32 %2884, %2885
  %2887 = load i32, ptr %210, align 4
  %2888 = load i32, ptr %212, align 4
  %2889 = icmp ult i32 %2887, %2888
  %2890 = zext i1 %2889 to i32
  %2891 = sub i32 %2886, %2890
  %2892 = load ptr, ptr %213, align 8
  store i32 %2891, ptr %2892, align 4
  br label %2893

2893:                                             ; preds = %2896, %2814
  %2894 = load i32, ptr %228, align 4
  %2895 = icmp slt i32 %2894, 0
  br i1 %2895, label %2896, label %2919

2896:                                             ; preds = %2893
  %2897 = load i32, ptr %232, align 4
  %2898 = sub i32 %2897, 65536
  store i32 %2898, ptr %232, align 4
  %2899 = load i32, ptr %225, align 4
  %2900 = shl i32 %2899, 16
  store i32 %2900, ptr %227, align 4
  %2901 = load i32, ptr %228, align 4
  %2902 = load i32, ptr %229, align 4
  %2903 = load i32, ptr %226, align 4
  %2904 = load i32, ptr %227, align 4
  store i32 %2901, ptr %215, align 4
  store i32 %2902, ptr %216, align 4
  store i32 %2903, ptr %217, align 4
  store i32 %2904, ptr %218, align 4
  store ptr %228, ptr %219, align 8
  store ptr %229, ptr %220, align 8
  %2905 = load i32, ptr %216, align 4
  %2906 = load i32, ptr %218, align 4
  %2907 = add i32 %2905, %2906
  store i32 %2907, ptr %221, align 4
  %2908 = load i32, ptr %221, align 4
  %2909 = load ptr, ptr %220, align 8
  store i32 %2908, ptr %2909, align 4
  %2910 = load i32, ptr %215, align 4
  %2911 = load i32, ptr %217, align 4
  %2912 = add i32 %2910, %2911
  %2913 = load i32, ptr %221, align 4
  %2914 = load i32, ptr %216, align 4
  %2915 = icmp ult i32 %2913, %2914
  %2916 = zext i1 %2915 to i32
  %2917 = add i32 %2912, %2916
  %2918 = load ptr, ptr %219, align 8
  store i32 %2917, ptr %2918, align 4
  br label %2893, !llvm.loop !6

2919:                                             ; preds = %2893
  %2920 = load i32, ptr %228, align 4
  %2921 = shl i32 %2920, 16
  %2922 = load i32, ptr %229, align 4
  %2923 = lshr i32 %2922, 16
  %2924 = or i32 %2921, %2923
  store i32 %2924, ptr %228, align 4
  %2925 = load i32, ptr %226, align 4
  %2926 = shl i32 %2925, 16
  %2927 = load i32, ptr %228, align 4
  %2928 = icmp ule i32 %2926, %2927
  br i1 %2928, label %2929, label %2930

2929:                                             ; preds = %2919
  br label %2934

2930:                                             ; preds = %2919
  %2931 = load i32, ptr %228, align 4
  %2932 = load i32, ptr %226, align 4
  %2933 = udiv i32 %2931, %2932
  br label %2934

2934:                                             ; preds = %2930, %2929
  %2935 = phi i32 [ 65535, %2929 ], [ %2933, %2930 ]
  %2936 = load i32, ptr %232, align 4
  %2937 = or i32 %2936, %2935
  store i32 %2937, ptr %232, align 4
  %2938 = load i32, ptr %232, align 4
  store i32 %2938, ptr %222, align 4
  br label %estimateDiv64To32.exit99

estimateDiv64To32.exit99:                         ; preds = %2800, %2934
  %2939 = load i32, ptr %222, align 4
  store i32 %2939, ptr %484, align 4
  %2940 = load i32, ptr %482, align 4
  %2941 = load i32, ptr %483, align 4
  %2942 = load i32, ptr %484, align 4
  store i32 %2940, ptr %264, align 4
  store i32 %2941, ptr %265, align 4
  store i32 %2942, ptr %266, align 4
  store ptr %491, ptr %267, align 8
  store ptr %492, ptr %268, align 8
  store ptr %493, ptr %269, align 8
  %2943 = load i32, ptr %265, align 4
  %2944 = load i32, ptr %266, align 4
  store i32 %2943, ptr %233, align 4
  store i32 %2944, ptr %234, align 4
  store ptr %271, ptr %235, align 8
  store ptr %272, ptr %236, align 8
  %2945 = load i32, ptr %233, align 4
  %2946 = trunc i32 %2945 to i16
  store i16 %2946, ptr %238, align 2
  %2947 = load i32, ptr %233, align 4
  %2948 = lshr i32 %2947, 16
  %2949 = trunc i32 %2948 to i16
  store i16 %2949, ptr %237, align 2
  %2950 = load i32, ptr %234, align 4
  %2951 = trunc i32 %2950 to i16
  store i16 %2951, ptr %240, align 2
  %2952 = load i32, ptr %234, align 4
  %2953 = lshr i32 %2952, 16
  %2954 = trunc i32 %2953 to i16
  store i16 %2954, ptr %239, align 2
  %2955 = load i16, ptr %238, align 2
  %2956 = zext i16 %2955 to i32
  %2957 = load i16, ptr %240, align 2
  %2958 = zext i16 %2957 to i32
  %2959 = mul i32 %2956, %2958
  store i32 %2959, ptr %244, align 4
  %2960 = load i16, ptr %238, align 2
  %2961 = zext i16 %2960 to i32
  %2962 = load i16, ptr %239, align 2
  %2963 = zext i16 %2962 to i32
  %2964 = mul i32 %2961, %2963
  store i32 %2964, ptr %242, align 4
  %2965 = load i16, ptr %237, align 2
  %2966 = zext i16 %2965 to i32
  %2967 = load i16, ptr %240, align 2
  %2968 = zext i16 %2967 to i32
  %2969 = mul i32 %2966, %2968
  store i32 %2969, ptr %243, align 4
  %2970 = load i16, ptr %237, align 2
  %2971 = zext i16 %2970 to i32
  %2972 = load i16, ptr %239, align 2
  %2973 = zext i16 %2972 to i32
  %2974 = mul i32 %2971, %2973
  store i32 %2974, ptr %241, align 4
  %2975 = load i32, ptr %243, align 4
  %2976 = load i32, ptr %242, align 4
  %2977 = add i32 %2976, %2975
  store i32 %2977, ptr %242, align 4
  %2978 = load i32, ptr %242, align 4
  %2979 = load i32, ptr %243, align 4
  %2980 = icmp ult i32 %2978, %2979
  %2981 = zext i1 %2980 to i32
  %2982 = shl i32 %2981, 16
  %2983 = load i32, ptr %242, align 4
  %2984 = lshr i32 %2983, 16
  %2985 = add i32 %2982, %2984
  %2986 = load i32, ptr %241, align 4
  %2987 = add i32 %2986, %2985
  store i32 %2987, ptr %241, align 4
  %2988 = load i32, ptr %242, align 4
  %2989 = shl i32 %2988, 16
  store i32 %2989, ptr %242, align 4
  %2990 = load i32, ptr %242, align 4
  %2991 = load i32, ptr %244, align 4
  %2992 = add i32 %2991, %2990
  store i32 %2992, ptr %244, align 4
  %2993 = load i32, ptr %244, align 4
  %2994 = load i32, ptr %242, align 4
  %2995 = icmp ult i32 %2993, %2994
  %2996 = zext i1 %2995 to i32
  %2997 = load i32, ptr %241, align 4
  %2998 = add i32 %2997, %2996
  store i32 %2998, ptr %241, align 4
  %2999 = load i32, ptr %244, align 4
  %3000 = load ptr, ptr %236, align 8
  store i32 %2999, ptr %3000, align 4
  %3001 = load i32, ptr %241, align 4
  %3002 = load ptr, ptr %235, align 8
  store i32 %3001, ptr %3002, align 4
  %3003 = load i32, ptr %264, align 4
  %3004 = load i32, ptr %266, align 4
  store i32 %3003, ptr %245, align 4
  store i32 %3004, ptr %246, align 4
  store ptr %270, ptr %247, align 8
  store ptr %273, ptr %248, align 8
  %3005 = load i32, ptr %245, align 4
  %3006 = trunc i32 %3005 to i16
  store i16 %3006, ptr %250, align 2
  %3007 = load i32, ptr %245, align 4
  %3008 = lshr i32 %3007, 16
  %3009 = trunc i32 %3008 to i16
  store i16 %3009, ptr %249, align 2
  %3010 = load i32, ptr %246, align 4
  %3011 = trunc i32 %3010 to i16
  store i16 %3011, ptr %252, align 2
  %3012 = load i32, ptr %246, align 4
  %3013 = lshr i32 %3012, 16
  %3014 = trunc i32 %3013 to i16
  store i16 %3014, ptr %251, align 2
  %3015 = load i16, ptr %250, align 2
  %3016 = zext i16 %3015 to i32
  %3017 = load i16, ptr %252, align 2
  %3018 = zext i16 %3017 to i32
  %3019 = mul i32 %3016, %3018
  store i32 %3019, ptr %256, align 4
  %3020 = load i16, ptr %250, align 2
  %3021 = zext i16 %3020 to i32
  %3022 = load i16, ptr %251, align 2
  %3023 = zext i16 %3022 to i32
  %3024 = mul i32 %3021, %3023
  store i32 %3024, ptr %254, align 4
  %3025 = load i16, ptr %249, align 2
  %3026 = zext i16 %3025 to i32
  %3027 = load i16, ptr %252, align 2
  %3028 = zext i16 %3027 to i32
  %3029 = mul i32 %3026, %3028
  store i32 %3029, ptr %255, align 4
  %3030 = load i16, ptr %249, align 2
  %3031 = zext i16 %3030 to i32
  %3032 = load i16, ptr %251, align 2
  %3033 = zext i16 %3032 to i32
  %3034 = mul i32 %3031, %3033
  store i32 %3034, ptr %253, align 4
  %3035 = load i32, ptr %255, align 4
  %3036 = load i32, ptr %254, align 4
  %3037 = add i32 %3036, %3035
  store i32 %3037, ptr %254, align 4
  %3038 = load i32, ptr %254, align 4
  %3039 = load i32, ptr %255, align 4
  %3040 = icmp ult i32 %3038, %3039
  %3041 = zext i1 %3040 to i32
  %3042 = shl i32 %3041, 16
  %3043 = load i32, ptr %254, align 4
  %3044 = lshr i32 %3043, 16
  %3045 = add i32 %3042, %3044
  %3046 = load i32, ptr %253, align 4
  %3047 = add i32 %3046, %3045
  store i32 %3047, ptr %253, align 4
  %3048 = load i32, ptr %254, align 4
  %3049 = shl i32 %3048, 16
  store i32 %3049, ptr %254, align 4
  %3050 = load i32, ptr %254, align 4
  %3051 = load i32, ptr %256, align 4
  %3052 = add i32 %3051, %3050
  store i32 %3052, ptr %256, align 4
  %3053 = load i32, ptr %256, align 4
  %3054 = load i32, ptr %254, align 4
  %3055 = icmp ult i32 %3053, %3054
  %3056 = zext i1 %3055 to i32
  %3057 = load i32, ptr %253, align 4
  %3058 = add i32 %3057, %3056
  store i32 %3058, ptr %253, align 4
  %3059 = load i32, ptr %256, align 4
  %3060 = load ptr, ptr %248, align 8
  store i32 %3059, ptr %3060, align 4
  %3061 = load i32, ptr %253, align 4
  %3062 = load ptr, ptr %247, align 8
  store i32 %3061, ptr %3062, align 4
  %3063 = load i32, ptr %270, align 4
  %3064 = load i32, ptr %273, align 4
  %3065 = load i32, ptr %271, align 4
  store i32 %3063, ptr %257, align 4
  store i32 %3064, ptr %258, align 4
  store i32 0, ptr %259, align 4
  store i32 %3065, ptr %260, align 4
  store ptr %270, ptr %261, align 8
  store ptr %271, ptr %262, align 8
  %3066 = load i32, ptr %258, align 4
  %3067 = load i32, ptr %260, align 4
  %3068 = add i32 %3066, %3067
  store i32 %3068, ptr %263, align 4
  %3069 = load i32, ptr %263, align 4
  %3070 = load ptr, ptr %262, align 8
  store i32 %3069, ptr %3070, align 4
  %3071 = load i32, ptr %257, align 4
  %3072 = load i32, ptr %259, align 4
  %3073 = add i32 %3071, %3072
  %3074 = load i32, ptr %263, align 4
  %3075 = load i32, ptr %258, align 4
  %3076 = icmp ult i32 %3074, %3075
  %3077 = zext i1 %3076 to i32
  %3078 = add i32 %3073, %3077
  %3079 = load ptr, ptr %261, align 8
  store i32 %3078, ptr %3079, align 4
  %3080 = load i32, ptr %272, align 4
  %3081 = load ptr, ptr %269, align 8
  store i32 %3080, ptr %3081, align 4
  %3082 = load i32, ptr %271, align 4
  %3083 = load ptr, ptr %268, align 8
  store i32 %3082, ptr %3083, align 4
  %3084 = load i32, ptr %270, align 4
  %3085 = load ptr, ptr %267, align 8
  store i32 %3084, ptr %3085, align 4
  %3086 = load i32, ptr %480, align 4
  %3087 = load i32, ptr %481, align 4
  %3088 = load i32, ptr %491, align 4
  %3089 = load i32, ptr %492, align 4
  %3090 = load i32, ptr %493, align 4
  store i32 %3086, ptr %274, align 4
  store i32 %3087, ptr %275, align 4
  store i32 0, ptr %276, align 4
  store i32 %3088, ptr %277, align 4
  store i32 %3089, ptr %278, align 4
  store i32 %3090, ptr %279, align 4
  store ptr %487, ptr %280, align 8
  store ptr %488, ptr %281, align 8
  store ptr %489, ptr %282, align 8
  %3091 = load i32, ptr %276, align 4
  %3092 = load i32, ptr %279, align 4
  %3093 = sub i32 %3091, %3092
  store i32 %3093, ptr %285, align 4
  %3094 = load i32, ptr %276, align 4
  %3095 = load i32, ptr %279, align 4
  %3096 = icmp ult i32 %3094, %3095
  %3097 = zext i1 %3096 to i32
  store i32 %3097, ptr %287, align 4
  %3098 = load i32, ptr %275, align 4
  %3099 = load i32, ptr %278, align 4
  %3100 = sub i32 %3098, %3099
  store i32 %3100, ptr %284, align 4
  %3101 = load i32, ptr %275, align 4
  %3102 = load i32, ptr %278, align 4
  %3103 = icmp ult i32 %3101, %3102
  %3104 = zext i1 %3103 to i32
  store i32 %3104, ptr %286, align 4
  %3105 = load i32, ptr %274, align 4
  %3106 = load i32, ptr %277, align 4
  %3107 = sub i32 %3105, %3106
  store i32 %3107, ptr %283, align 4
  %3108 = load i32, ptr %284, align 4
  %3109 = load i32, ptr %287, align 4
  %3110 = icmp ult i32 %3108, %3109
  %3111 = zext i1 %3110 to i32
  %3112 = load i32, ptr %283, align 4
  %3113 = sub i32 %3112, %3111
  store i32 %3113, ptr %283, align 4
  %3114 = load i32, ptr %287, align 4
  %3115 = load i32, ptr %284, align 4
  %3116 = sub i32 %3115, %3114
  store i32 %3116, ptr %284, align 4
  %3117 = load i32, ptr %286, align 4
  %3118 = load i32, ptr %283, align 4
  %3119 = sub i32 %3118, %3117
  store i32 %3119, ptr %283, align 4
  %3120 = load i32, ptr %285, align 4
  %3121 = load ptr, ptr %282, align 8
  store i32 %3120, ptr %3121, align 4
  %3122 = load i32, ptr %284, align 4
  %3123 = load ptr, ptr %281, align 8
  store i32 %3122, ptr %3123, align 4
  %3124 = load i32, ptr %283, align 4
  %3125 = load ptr, ptr %280, align 8
  store i32 %3124, ptr %3125, align 4
  br label %3126

3126:                                             ; preds = %3129, %estimateDiv64To32.exit99
  %3127 = load i32, ptr %487, align 4
  %3128 = icmp slt i32 %3127, 0
  br i1 %3128, label %3129, label %3172

3129:                                             ; preds = %3126
  %3130 = load i32, ptr %484, align 4
  %3131 = add i32 %3130, -1
  store i32 %3131, ptr %484, align 4
  %3132 = load i32, ptr %487, align 4
  %3133 = load i32, ptr %488, align 4
  %3134 = load i32, ptr %489, align 4
  %3135 = load i32, ptr %482, align 4
  %3136 = load i32, ptr %483, align 4
  store i32 %3132, ptr %288, align 4
  store i32 %3133, ptr %289, align 4
  store i32 %3134, ptr %290, align 4
  store i32 0, ptr %291, align 4
  store i32 %3135, ptr %292, align 4
  store i32 %3136, ptr %293, align 4
  store ptr %487, ptr %294, align 8
  store ptr %488, ptr %295, align 8
  store ptr %489, ptr %296, align 8
  %3137 = load i32, ptr %290, align 4
  %3138 = load i32, ptr %293, align 4
  %3139 = add i32 %3137, %3138
  store i32 %3139, ptr %299, align 4
  %3140 = load i32, ptr %299, align 4
  %3141 = load i32, ptr %290, align 4
  %3142 = icmp ult i32 %3140, %3141
  %3143 = zext i1 %3142 to i32
  store i32 %3143, ptr %301, align 4
  %3144 = load i32, ptr %289, align 4
  %3145 = load i32, ptr %292, align 4
  %3146 = add i32 %3144, %3145
  store i32 %3146, ptr %298, align 4
  %3147 = load i32, ptr %298, align 4
  %3148 = load i32, ptr %289, align 4
  %3149 = icmp ult i32 %3147, %3148
  %3150 = zext i1 %3149 to i32
  store i32 %3150, ptr %300, align 4
  %3151 = load i32, ptr %288, align 4
  %3152 = load i32, ptr %291, align 4
  %3153 = add i32 %3151, %3152
  store i32 %3153, ptr %297, align 4
  %3154 = load i32, ptr %301, align 4
  %3155 = load i32, ptr %298, align 4
  %3156 = add i32 %3155, %3154
  store i32 %3156, ptr %298, align 4
  %3157 = load i32, ptr %298, align 4
  %3158 = load i32, ptr %301, align 4
  %3159 = icmp ult i32 %3157, %3158
  %3160 = zext i1 %3159 to i32
  %3161 = load i32, ptr %297, align 4
  %3162 = add i32 %3161, %3160
  store i32 %3162, ptr %297, align 4
  %3163 = load i32, ptr %300, align 4
  %3164 = load i32, ptr %297, align 4
  %3165 = add i32 %3164, %3163
  store i32 %3165, ptr %297, align 4
  %3166 = load i32, ptr %299, align 4
  %3167 = load ptr, ptr %296, align 8
  store i32 %3166, ptr %3167, align 4
  %3168 = load i32, ptr %298, align 4
  %3169 = load ptr, ptr %295, align 8
  store i32 %3168, ptr %3169, align 4
  %3170 = load i32, ptr %297, align 4
  %3171 = load ptr, ptr %294, align 8
  store i32 %3170, ptr %3171, align 4
  br label %3126, !llvm.loop !8

3172:                                             ; preds = %3126
  %3173 = load i32, ptr %488, align 4
  %3174 = load i32, ptr %489, align 4
  %3175 = load i32, ptr %482, align 4
  store i32 %3173, ptr %328, align 4
  store i32 %3174, ptr %329, align 4
  store i32 %3175, ptr %330, align 4
  %3176 = load i32, ptr %330, align 4
  %3177 = load i32, ptr %328, align 4
  %3178 = icmp ule i32 %3176, %3177
  br i1 %3178, label %3179, label %3180

3179:                                             ; preds = %3172
  store i32 -1, ptr %327, align 4
  br label %estimateDiv64To32.exit98

3180:                                             ; preds = %3172
  %3181 = load i32, ptr %330, align 4
  %3182 = lshr i32 %3181, 16
  store i32 %3182, ptr %331, align 4
  %3183 = load i32, ptr %331, align 4
  %3184 = shl i32 %3183, 16
  %3185 = load i32, ptr %328, align 4
  %3186 = icmp ule i32 %3184, %3185
  br i1 %3186, label %3187, label %3188

3187:                                             ; preds = %3180
  br label %3193

3188:                                             ; preds = %3180
  %3189 = load i32, ptr %328, align 4
  %3190 = load i32, ptr %331, align 4
  %3191 = udiv i32 %3189, %3190
  %3192 = shl i32 %3191, 16
  br label %3193

3193:                                             ; preds = %3188, %3187
  %3194 = phi i32 [ -65536, %3187 ], [ %3192, %3188 ]
  store i32 %3194, ptr %337, align 4
  %3195 = load i32, ptr %330, align 4
  %3196 = load i32, ptr %337, align 4
  store i32 %3195, ptr %302, align 4
  store i32 %3196, ptr %303, align 4
  store ptr %335, ptr %304, align 8
  store ptr %336, ptr %305, align 8
  %3197 = load i32, ptr %302, align 4
  %3198 = trunc i32 %3197 to i16
  store i16 %3198, ptr %307, align 2
  %3199 = load i32, ptr %302, align 4
  %3200 = lshr i32 %3199, 16
  %3201 = trunc i32 %3200 to i16
  store i16 %3201, ptr %306, align 2
  %3202 = load i32, ptr %303, align 4
  %3203 = trunc i32 %3202 to i16
  store i16 %3203, ptr %309, align 2
  %3204 = load i32, ptr %303, align 4
  %3205 = lshr i32 %3204, 16
  %3206 = trunc i32 %3205 to i16
  store i16 %3206, ptr %308, align 2
  %3207 = load i16, ptr %307, align 2
  %3208 = zext i16 %3207 to i32
  %3209 = load i16, ptr %309, align 2
  %3210 = zext i16 %3209 to i32
  %3211 = mul i32 %3208, %3210
  store i32 %3211, ptr %313, align 4
  %3212 = load i16, ptr %307, align 2
  %3213 = zext i16 %3212 to i32
  %3214 = load i16, ptr %308, align 2
  %3215 = zext i16 %3214 to i32
  %3216 = mul i32 %3213, %3215
  store i32 %3216, ptr %311, align 4
  %3217 = load i16, ptr %306, align 2
  %3218 = zext i16 %3217 to i32
  %3219 = load i16, ptr %309, align 2
  %3220 = zext i16 %3219 to i32
  %3221 = mul i32 %3218, %3220
  store i32 %3221, ptr %312, align 4
  %3222 = load i16, ptr %306, align 2
  %3223 = zext i16 %3222 to i32
  %3224 = load i16, ptr %308, align 2
  %3225 = zext i16 %3224 to i32
  %3226 = mul i32 %3223, %3225
  store i32 %3226, ptr %310, align 4
  %3227 = load i32, ptr %312, align 4
  %3228 = load i32, ptr %311, align 4
  %3229 = add i32 %3228, %3227
  store i32 %3229, ptr %311, align 4
  %3230 = load i32, ptr %311, align 4
  %3231 = load i32, ptr %312, align 4
  %3232 = icmp ult i32 %3230, %3231
  %3233 = zext i1 %3232 to i32
  %3234 = shl i32 %3233, 16
  %3235 = load i32, ptr %311, align 4
  %3236 = lshr i32 %3235, 16
  %3237 = add i32 %3234, %3236
  %3238 = load i32, ptr %310, align 4
  %3239 = add i32 %3238, %3237
  store i32 %3239, ptr %310, align 4
  %3240 = load i32, ptr %311, align 4
  %3241 = shl i32 %3240, 16
  store i32 %3241, ptr %311, align 4
  %3242 = load i32, ptr %311, align 4
  %3243 = load i32, ptr %313, align 4
  %3244 = add i32 %3243, %3242
  store i32 %3244, ptr %313, align 4
  %3245 = load i32, ptr %313, align 4
  %3246 = load i32, ptr %311, align 4
  %3247 = icmp ult i32 %3245, %3246
  %3248 = zext i1 %3247 to i32
  %3249 = load i32, ptr %310, align 4
  %3250 = add i32 %3249, %3248
  store i32 %3250, ptr %310, align 4
  %3251 = load i32, ptr %313, align 4
  %3252 = load ptr, ptr %305, align 8
  store i32 %3251, ptr %3252, align 4
  %3253 = load i32, ptr %310, align 4
  %3254 = load ptr, ptr %304, align 8
  store i32 %3253, ptr %3254, align 4
  %3255 = load i32, ptr %328, align 4
  %3256 = load i32, ptr %329, align 4
  %3257 = load i32, ptr %335, align 4
  %3258 = load i32, ptr %336, align 4
  store i32 %3255, ptr %314, align 4
  store i32 %3256, ptr %315, align 4
  store i32 %3257, ptr %316, align 4
  store i32 %3258, ptr %317, align 4
  store ptr %333, ptr %318, align 8
  store ptr %334, ptr %319, align 8
  %3259 = load i32, ptr %315, align 4
  %3260 = load i32, ptr %317, align 4
  %3261 = sub i32 %3259, %3260
  %3262 = load ptr, ptr %319, align 8
  store i32 %3261, ptr %3262, align 4
  %3263 = load i32, ptr %314, align 4
  %3264 = load i32, ptr %316, align 4
  %3265 = sub i32 %3263, %3264
  %3266 = load i32, ptr %315, align 4
  %3267 = load i32, ptr %317, align 4
  %3268 = icmp ult i32 %3266, %3267
  %3269 = zext i1 %3268 to i32
  %3270 = sub i32 %3265, %3269
  %3271 = load ptr, ptr %318, align 8
  store i32 %3270, ptr %3271, align 4
  br label %3272

3272:                                             ; preds = %3275, %3193
  %3273 = load i32, ptr %333, align 4
  %3274 = icmp slt i32 %3273, 0
  br i1 %3274, label %3275, label %3298

3275:                                             ; preds = %3272
  %3276 = load i32, ptr %337, align 4
  %3277 = sub i32 %3276, 65536
  store i32 %3277, ptr %337, align 4
  %3278 = load i32, ptr %330, align 4
  %3279 = shl i32 %3278, 16
  store i32 %3279, ptr %332, align 4
  %3280 = load i32, ptr %333, align 4
  %3281 = load i32, ptr %334, align 4
  %3282 = load i32, ptr %331, align 4
  %3283 = load i32, ptr %332, align 4
  store i32 %3280, ptr %320, align 4
  store i32 %3281, ptr %321, align 4
  store i32 %3282, ptr %322, align 4
  store i32 %3283, ptr %323, align 4
  store ptr %333, ptr %324, align 8
  store ptr %334, ptr %325, align 8
  %3284 = load i32, ptr %321, align 4
  %3285 = load i32, ptr %323, align 4
  %3286 = add i32 %3284, %3285
  store i32 %3286, ptr %326, align 4
  %3287 = load i32, ptr %326, align 4
  %3288 = load ptr, ptr %325, align 8
  store i32 %3287, ptr %3288, align 4
  %3289 = load i32, ptr %320, align 4
  %3290 = load i32, ptr %322, align 4
  %3291 = add i32 %3289, %3290
  %3292 = load i32, ptr %326, align 4
  %3293 = load i32, ptr %321, align 4
  %3294 = icmp ult i32 %3292, %3293
  %3295 = zext i1 %3294 to i32
  %3296 = add i32 %3291, %3295
  %3297 = load ptr, ptr %324, align 8
  store i32 %3296, ptr %3297, align 4
  br label %3272, !llvm.loop !6

3298:                                             ; preds = %3272
  %3299 = load i32, ptr %333, align 4
  %3300 = shl i32 %3299, 16
  %3301 = load i32, ptr %334, align 4
  %3302 = lshr i32 %3301, 16
  %3303 = or i32 %3300, %3302
  store i32 %3303, ptr %333, align 4
  %3304 = load i32, ptr %331, align 4
  %3305 = shl i32 %3304, 16
  %3306 = load i32, ptr %333, align 4
  %3307 = icmp ule i32 %3305, %3306
  br i1 %3307, label %3308, label %3309

3308:                                             ; preds = %3298
  br label %3313

3309:                                             ; preds = %3298
  %3310 = load i32, ptr %333, align 4
  %3311 = load i32, ptr %331, align 4
  %3312 = udiv i32 %3310, %3311
  br label %3313

3313:                                             ; preds = %3309, %3308
  %3314 = phi i32 [ 65535, %3308 ], [ %3312, %3309 ]
  %3315 = load i32, ptr %337, align 4
  %3316 = or i32 %3315, %3314
  store i32 %3316, ptr %337, align 4
  %3317 = load i32, ptr %337, align 4
  store i32 %3317, ptr %327, align 4
  br label %estimateDiv64To32.exit98

estimateDiv64To32.exit98:                         ; preds = %3179, %3313
  %3318 = load i32, ptr %327, align 4
  store i32 %3318, ptr %485, align 4
  %3319 = load i32, ptr %485, align 4
  %3320 = and i32 %3319, 1023
  %3321 = icmp ule i32 %3320, 4
  br i1 %3321, label %3322, label %3565

3322:                                             ; preds = %estimateDiv64To32.exit98
  %3323 = load i32, ptr %482, align 4
  %3324 = load i32, ptr %483, align 4
  %3325 = load i32, ptr %485, align 4
  store i32 %3323, ptr %369, align 4
  store i32 %3324, ptr %370, align 4
  store i32 %3325, ptr %371, align 4
  store ptr %492, ptr %372, align 8
  store ptr %493, ptr %373, align 8
  store ptr %494, ptr %374, align 8
  %3326 = load i32, ptr %370, align 4
  %3327 = load i32, ptr %371, align 4
  store i32 %3326, ptr %338, align 4
  store i32 %3327, ptr %339, align 4
  store ptr %376, ptr %340, align 8
  store ptr %377, ptr %341, align 8
  %3328 = load i32, ptr %338, align 4
  %3329 = trunc i32 %3328 to i16
  store i16 %3329, ptr %343, align 2
  %3330 = load i32, ptr %338, align 4
  %3331 = lshr i32 %3330, 16
  %3332 = trunc i32 %3331 to i16
  store i16 %3332, ptr %342, align 2
  %3333 = load i32, ptr %339, align 4
  %3334 = trunc i32 %3333 to i16
  store i16 %3334, ptr %345, align 2
  %3335 = load i32, ptr %339, align 4
  %3336 = lshr i32 %3335, 16
  %3337 = trunc i32 %3336 to i16
  store i16 %3337, ptr %344, align 2
  %3338 = load i16, ptr %343, align 2
  %3339 = zext i16 %3338 to i32
  %3340 = load i16, ptr %345, align 2
  %3341 = zext i16 %3340 to i32
  %3342 = mul i32 %3339, %3341
  store i32 %3342, ptr %349, align 4
  %3343 = load i16, ptr %343, align 2
  %3344 = zext i16 %3343 to i32
  %3345 = load i16, ptr %344, align 2
  %3346 = zext i16 %3345 to i32
  %3347 = mul i32 %3344, %3346
  store i32 %3347, ptr %347, align 4
  %3348 = load i16, ptr %342, align 2
  %3349 = zext i16 %3348 to i32
  %3350 = load i16, ptr %345, align 2
  %3351 = zext i16 %3350 to i32
  %3352 = mul i32 %3349, %3351
  store i32 %3352, ptr %348, align 4
  %3353 = load i16, ptr %342, align 2
  %3354 = zext i16 %3353 to i32
  %3355 = load i16, ptr %344, align 2
  %3356 = zext i16 %3355 to i32
  %3357 = mul i32 %3354, %3356
  store i32 %3357, ptr %346, align 4
  %3358 = load i32, ptr %348, align 4
  %3359 = load i32, ptr %347, align 4
  %3360 = add i32 %3359, %3358
  store i32 %3360, ptr %347, align 4
  %3361 = load i32, ptr %347, align 4
  %3362 = load i32, ptr %348, align 4
  %3363 = icmp ult i32 %3361, %3362
  %3364 = zext i1 %3363 to i32
  %3365 = shl i32 %3364, 16
  %3366 = load i32, ptr %347, align 4
  %3367 = lshr i32 %3366, 16
  %3368 = add i32 %3365, %3367
  %3369 = load i32, ptr %346, align 4
  %3370 = add i32 %3369, %3368
  store i32 %3370, ptr %346, align 4
  %3371 = load i32, ptr %347, align 4
  %3372 = shl i32 %3371, 16
  store i32 %3372, ptr %347, align 4
  %3373 = load i32, ptr %347, align 4
  %3374 = load i32, ptr %349, align 4
  %3375 = add i32 %3374, %3373
  store i32 %3375, ptr %349, align 4
  %3376 = load i32, ptr %349, align 4
  %3377 = load i32, ptr %347, align 4
  %3378 = icmp ult i32 %3376, %3377
  %3379 = zext i1 %3378 to i32
  %3380 = load i32, ptr %346, align 4
  %3381 = add i32 %3380, %3379
  store i32 %3381, ptr %346, align 4
  %3382 = load i32, ptr %349, align 4
  %3383 = load ptr, ptr %341, align 8
  store i32 %3382, ptr %3383, align 4
  %3384 = load i32, ptr %346, align 4
  %3385 = load ptr, ptr %340, align 8
  store i32 %3384, ptr %3385, align 4
  %3386 = load i32, ptr %369, align 4
  %3387 = load i32, ptr %371, align 4
  store i32 %3386, ptr %350, align 4
  store i32 %3387, ptr %351, align 4
  store ptr %375, ptr %352, align 8
  store ptr %378, ptr %353, align 8
  %3388 = load i32, ptr %350, align 4
  %3389 = trunc i32 %3388 to i16
  store i16 %3389, ptr %355, align 2
  %3390 = load i32, ptr %350, align 4
  %3391 = lshr i32 %3390, 16
  %3392 = trunc i32 %3391 to i16
  store i16 %3392, ptr %354, align 2
  %3393 = load i32, ptr %351, align 4
  %3394 = trunc i32 %3393 to i16
  store i16 %3394, ptr %357, align 2
  %3395 = load i32, ptr %351, align 4
  %3396 = lshr i32 %3395, 16
  %3397 = trunc i32 %3396 to i16
  store i16 %3397, ptr %356, align 2
  %3398 = load i16, ptr %355, align 2
  %3399 = zext i16 %3398 to i32
  %3400 = load i16, ptr %357, align 2
  %3401 = zext i16 %3400 to i32
  %3402 = mul i32 %3399, %3401
  store i32 %3402, ptr %361, align 4
  %3403 = load i16, ptr %355, align 2
  %3404 = zext i16 %3403 to i32
  %3405 = load i16, ptr %356, align 2
  %3406 = zext i16 %3405 to i32
  %3407 = mul i32 %3404, %3406
  store i32 %3407, ptr %359, align 4
  %3408 = load i16, ptr %354, align 2
  %3409 = zext i16 %3408 to i32
  %3410 = load i16, ptr %357, align 2
  %3411 = zext i16 %3410 to i32
  %3412 = mul i32 %3409, %3411
  store i32 %3412, ptr %360, align 4
  %3413 = load i16, ptr %354, align 2
  %3414 = zext i16 %3413 to i32
  %3415 = load i16, ptr %356, align 2
  %3416 = zext i16 %3415 to i32
  %3417 = mul i32 %3414, %3416
  store i32 %3417, ptr %358, align 4
  %3418 = load i32, ptr %360, align 4
  %3419 = load i32, ptr %359, align 4
  %3420 = add i32 %3419, %3418
  store i32 %3420, ptr %359, align 4
  %3421 = load i32, ptr %359, align 4
  %3422 = load i32, ptr %360, align 4
  %3423 = icmp ult i32 %3421, %3422
  %3424 = zext i1 %3423 to i32
  %3425 = shl i32 %3424, 16
  %3426 = load i32, ptr %359, align 4
  %3427 = lshr i32 %3426, 16
  %3428 = add i32 %3425, %3427
  %3429 = load i32, ptr %358, align 4
  %3430 = add i32 %3429, %3428
  store i32 %3430, ptr %358, align 4
  %3431 = load i32, ptr %359, align 4
  %3432 = shl i32 %3431, 16
  store i32 %3432, ptr %359, align 4
  %3433 = load i32, ptr %359, align 4
  %3434 = load i32, ptr %361, align 4
  %3435 = add i32 %3434, %3433
  store i32 %3435, ptr %361, align 4
  %3436 = load i32, ptr %361, align 4
  %3437 = load i32, ptr %359, align 4
  %3438 = icmp ult i32 %3436, %3437
  %3439 = zext i1 %3438 to i32
  %3440 = load i32, ptr %358, align 4
  %3441 = add i32 %3440, %3439
  store i32 %3441, ptr %358, align 4
  %3442 = load i32, ptr %361, align 4
  %3443 = load ptr, ptr %353, align 8
  store i32 %3442, ptr %3443, align 4
  %3444 = load i32, ptr %358, align 4
  %3445 = load ptr, ptr %352, align 8
  store i32 %3444, ptr %3445, align 4
  %3446 = load i32, ptr %375, align 4
  %3447 = load i32, ptr %378, align 4
  %3448 = load i32, ptr %376, align 4
  store i32 %3446, ptr %362, align 4
  store i32 %3447, ptr %363, align 4
  store i32 0, ptr %364, align 4
  store i32 %3448, ptr %365, align 4
  store ptr %375, ptr %366, align 8
  store ptr %376, ptr %367, align 8
  %3449 = load i32, ptr %363, align 4
  %3450 = load i32, ptr %365, align 4
  %3451 = add i32 %3449, %3450
  store i32 %3451, ptr %368, align 4
  %3452 = load i32, ptr %368, align 4
  %3453 = load ptr, ptr %367, align 8
  store i32 %3452, ptr %3453, align 4
  %3454 = load i32, ptr %362, align 4
  %3455 = load i32, ptr %364, align 4
  %3456 = add i32 %3454, %3455
  %3457 = load i32, ptr %368, align 4
  %3458 = load i32, ptr %363, align 4
  %3459 = icmp ult i32 %3457, %3458
  %3460 = zext i1 %3459 to i32
  %3461 = add i32 %3456, %3460
  %3462 = load ptr, ptr %366, align 8
  store i32 %3461, ptr %3462, align 4
  %3463 = load i32, ptr %377, align 4
  %3464 = load ptr, ptr %374, align 8
  store i32 %3463, ptr %3464, align 4
  %3465 = load i32, ptr %376, align 4
  %3466 = load ptr, ptr %373, align 8
  store i32 %3465, ptr %3466, align 4
  %3467 = load i32, ptr %375, align 4
  %3468 = load ptr, ptr %372, align 8
  store i32 %3467, ptr %3468, align 4
  %3469 = load i32, ptr %488, align 4
  %3470 = load i32, ptr %489, align 4
  %3471 = load i32, ptr %492, align 4
  %3472 = load i32, ptr %493, align 4
  %3473 = load i32, ptr %494, align 4
  store i32 %3469, ptr %379, align 4
  store i32 %3470, ptr %380, align 4
  store i32 0, ptr %381, align 4
  store i32 %3471, ptr %382, align 4
  store i32 %3472, ptr %383, align 4
  store i32 %3473, ptr %384, align 4
  store ptr %488, ptr %385, align 8
  store ptr %489, ptr %386, align 8
  store ptr %490, ptr %387, align 8
  %3474 = load i32, ptr %381, align 4
  %3475 = load i32, ptr %384, align 4
  %3476 = sub i32 %3474, %3475
  store i32 %3476, ptr %390, align 4
  %3477 = load i32, ptr %381, align 4
  %3478 = load i32, ptr %384, align 4
  %3479 = icmp ult i32 %3477, %3478
  %3480 = zext i1 %3479 to i32
  store i32 %3480, ptr %392, align 4
  %3481 = load i32, ptr %380, align 4
  %3482 = load i32, ptr %383, align 4
  %3483 = sub i32 %3481, %3482
  store i32 %3483, ptr %389, align 4
  %3484 = load i32, ptr %380, align 4
  %3485 = load i32, ptr %383, align 4
  %3486 = icmp ult i32 %3484, %3485
  %3487 = zext i1 %3486 to i32
  store i32 %3487, ptr %391, align 4
  %3488 = load i32, ptr %379, align 4
  %3489 = load i32, ptr %382, align 4
  %3490 = sub i32 %3488, %3489
  store i32 %3490, ptr %388, align 4
  %3491 = load i32, ptr %389, align 4
  %3492 = load i32, ptr %392, align 4
  %3493 = icmp ult i32 %3491, %3492
  %3494 = zext i1 %3493 to i32
  %3495 = load i32, ptr %388, align 4
  %3496 = sub i32 %3495, %3494
  store i32 %3496, ptr %388, align 4
  %3497 = load i32, ptr %392, align 4
  %3498 = load i32, ptr %389, align 4
  %3499 = sub i32 %3498, %3497
  store i32 %3499, ptr %389, align 4
  %3500 = load i32, ptr %391, align 4
  %3501 = load i32, ptr %388, align 4
  %3502 = sub i32 %3501, %3500
  store i32 %3502, ptr %388, align 4
  %3503 = load i32, ptr %390, align 4
  %3504 = load ptr, ptr %387, align 8
  store i32 %3503, ptr %3504, align 4
  %3505 = load i32, ptr %389, align 4
  %3506 = load ptr, ptr %386, align 8
  store i32 %3505, ptr %3506, align 4
  %3507 = load i32, ptr %388, align 4
  %3508 = load ptr, ptr %385, align 8
  store i32 %3507, ptr %3508, align 4
  br label %3509

3509:                                             ; preds = %3512, %3322
  %3510 = load i32, ptr %488, align 4
  %3511 = icmp slt i32 %3510, 0
  br i1 %3511, label %3512, label %3555

3512:                                             ; preds = %3509
  %3513 = load i32, ptr %485, align 4
  %3514 = add i32 %3513, -1
  store i32 %3514, ptr %485, align 4
  %3515 = load i32, ptr %488, align 4
  %3516 = load i32, ptr %489, align 4
  %3517 = load i32, ptr %490, align 4
  %3518 = load i32, ptr %482, align 4
  %3519 = load i32, ptr %483, align 4
  store i32 %3515, ptr %393, align 4
  store i32 %3516, ptr %394, align 4
  store i32 %3517, ptr %395, align 4
  store i32 0, ptr %396, align 4
  store i32 %3518, ptr %397, align 4
  store i32 %3519, ptr %398, align 4
  store ptr %488, ptr %399, align 8
  store ptr %489, ptr %400, align 8
  store ptr %490, ptr %401, align 8
  %3520 = load i32, ptr %395, align 4
  %3521 = load i32, ptr %398, align 4
  %3522 = add i32 %3520, %3521
  store i32 %3522, ptr %404, align 4
  %3523 = load i32, ptr %404, align 4
  %3524 = load i32, ptr %395, align 4
  %3525 = icmp ult i32 %3523, %3524
  %3526 = zext i1 %3525 to i32
  store i32 %3526, ptr %406, align 4
  %3527 = load i32, ptr %394, align 4
  %3528 = load i32, ptr %397, align 4
  %3529 = add i32 %3527, %3528
  store i32 %3529, ptr %403, align 4
  %3530 = load i32, ptr %403, align 4
  %3531 = load i32, ptr %394, align 4
  %3532 = icmp ult i32 %3530, %3531
  %3533 = zext i1 %3532 to i32
  store i32 %3533, ptr %405, align 4
  %3534 = load i32, ptr %393, align 4
  %3535 = load i32, ptr %396, align 4
  %3536 = add i32 %3534, %3535
  store i32 %3536, ptr %402, align 4
  %3537 = load i32, ptr %406, align 4
  %3538 = load i32, ptr %403, align 4
  %3539 = add i32 %3538, %3537
  store i32 %3539, ptr %403, align 4
  %3540 = load i32, ptr %403, align 4
  %3541 = load i32, ptr %406, align 4
  %3542 = icmp ult i32 %3540, %3541
  %3543 = zext i1 %3542 to i32
  %3544 = load i32, ptr %402, align 4
  %3545 = add i32 %3544, %3543
  store i32 %3545, ptr %402, align 4
  %3546 = load i32, ptr %405, align 4
  %3547 = load i32, ptr %402, align 4
  %3548 = add i32 %3547, %3546
  store i32 %3548, ptr %402, align 4
  %3549 = load i32, ptr %404, align 4
  %3550 = load ptr, ptr %401, align 8
  store i32 %3549, ptr %3550, align 4
  %3551 = load i32, ptr %403, align 4
  %3552 = load ptr, ptr %400, align 8
  store i32 %3551, ptr %3552, align 4
  %3553 = load i32, ptr %402, align 4
  %3554 = load ptr, ptr %399, align 8
  store i32 %3553, ptr %3554, align 4
  br label %3509, !llvm.loop !9

3555:                                             ; preds = %3509
  %3556 = load i32, ptr %488, align 4
  %3557 = load i32, ptr %489, align 4
  %3558 = or i32 %3556, %3557
  %3559 = load i32, ptr %490, align 4
  %3560 = or i32 %3558, %3559
  %3561 = icmp ne i32 %3560, 0
  %3562 = zext i1 %3561 to i32
  %3563 = load i32, ptr %485, align 4
  %3564 = or i32 %3563, %3562
  store i32 %3564, ptr %485, align 4
  br label %3565

3565:                                             ; preds = %3555, %estimateDiv64To32.exit98
  %3566 = load i32, ptr %484, align 4
  %3567 = load i32, ptr %485, align 4
  store i32 %3566, ptr %407, align 4
  store i32 %3567, ptr %408, align 4
  store i32 0, ptr %409, align 4
  store i32 11, ptr %410, align 4
  store ptr %484, ptr %411, align 8
  store ptr %485, ptr %412, align 8
  store ptr %486, ptr %413, align 8
  %3568 = load i32, ptr %410, align 4
  %3569 = sub nsw i32 0, %3568
  %3570 = and i32 %3569, 31
  store i32 %3570, ptr %417, align 4
  %3571 = load i32, ptr %410, align 4
  %3572 = icmp eq i32 %3571, 0
  br i1 %3572, label %3573, label %3577

3573:                                             ; preds = %3565
  %3574 = load i32, ptr %409, align 4
  store i32 %3574, ptr %416, align 4
  %3575 = load i32, ptr %408, align 4
  store i32 %3575, ptr %415, align 4
  %3576 = load i32, ptr %407, align 4
  store i32 %3576, ptr %414, align 4
  br label %shift64ExtraRightJamming.exit97

3577:                                             ; preds = %3565
  %3578 = load i32, ptr %410, align 4
  %3579 = icmp slt i32 %3578, 32
  br i1 %3579, label %3580, label %3594

3580:                                             ; preds = %3577
  %3581 = load i32, ptr %408, align 4
  %3582 = load i32, ptr %417, align 4
  %3583 = shl i32 %3581, %3582
  store i32 %3583, ptr %416, align 4
  %3584 = load i32, ptr %407, align 4
  %3585 = load i32, ptr %417, align 4
  %3586 = shl i32 %3584, %3585
  %3587 = load i32, ptr %408, align 4
  %3588 = load i32, ptr %410, align 4
  %3589 = lshr i32 %3587, %3588
  %3590 = or i32 %3586, %3589
  store i32 %3590, ptr %415, align 4
  %3591 = load i32, ptr %407, align 4
  %3592 = load i32, ptr %410, align 4
  %3593 = lshr i32 %3591, %3592
  store i32 %3593, ptr %414, align 4
  br label %3627

3594:                                             ; preds = %3577
  %3595 = load i32, ptr %410, align 4
  %3596 = icmp eq i32 %3595, 32
  br i1 %3596, label %3597, label %3600

3597:                                             ; preds = %3594
  %3598 = load i32, ptr %408, align 4
  store i32 %3598, ptr %416, align 4
  %3599 = load i32, ptr %407, align 4
  store i32 %3599, ptr %415, align 4
  br label %3626

3600:                                             ; preds = %3594
  %3601 = load i32, ptr %408, align 4
  %3602 = load i32, ptr %409, align 4
  %3603 = or i32 %3602, %3601
  store i32 %3603, ptr %409, align 4
  %3604 = load i32, ptr %410, align 4
  %3605 = icmp slt i32 %3604, 64
  br i1 %3605, label %3606, label %3614

3606:                                             ; preds = %3600
  %3607 = load i32, ptr %407, align 4
  %3608 = load i32, ptr %417, align 4
  %3609 = shl i32 %3607, %3608
  store i32 %3609, ptr %416, align 4
  %3610 = load i32, ptr %407, align 4
  %3611 = load i32, ptr %410, align 4
  %3612 = and i32 %3611, 31
  %3613 = lshr i32 %3610, %3612
  store i32 %3613, ptr %415, align 4
  br label %3625

3614:                                             ; preds = %3600
  %3615 = load i32, ptr %410, align 4
  %3616 = icmp eq i32 %3615, 64
  br i1 %3616, label %3617, label %3619

3617:                                             ; preds = %3614
  %3618 = load i32, ptr %407, align 4
  br label %3623

3619:                                             ; preds = %3614
  %3620 = load i32, ptr %407, align 4
  %3621 = icmp ne i32 %3620, 0
  %3622 = zext i1 %3621 to i32
  br label %3623

3623:                                             ; preds = %3619, %3617
  %3624 = phi i32 [ %3618, %3617 ], [ %3622, %3619 ]
  store i32 %3624, ptr %416, align 4
  store i32 0, ptr %415, align 4
  br label %3625

3625:                                             ; preds = %3623, %3606
  br label %3626

3626:                                             ; preds = %3625, %3597
  store i32 0, ptr %414, align 4
  br label %3627

3627:                                             ; preds = %3626, %3580
  %3628 = load i32, ptr %409, align 4
  %3629 = icmp ne i32 %3628, 0
  %3630 = zext i1 %3629 to i32
  %3631 = load i32, ptr %416, align 4
  %3632 = or i32 %3631, %3630
  store i32 %3632, ptr %416, align 4
  br label %shift64ExtraRightJamming.exit97

shift64ExtraRightJamming.exit97:                  ; preds = %3573, %3627
  %3633 = load i32, ptr %416, align 4
  %3634 = load ptr, ptr %413, align 8
  store i32 %3633, ptr %3634, align 4
  %3635 = load i32, ptr %415, align 4
  %3636 = load ptr, ptr %412, align 8
  store i32 %3635, ptr %3636, align 4
  %3637 = load i32, ptr %414, align 4
  %3638 = load ptr, ptr %411, align 8
  store i32 %3637, ptr %3638, align 4
  %3639 = load i32, ptr %476, align 4
  %3640 = load i32, ptr %479, align 4
  %3641 = load i32, ptr %484, align 4
  %3642 = load i32, ptr %485, align 4
  %3643 = load i32, ptr %486, align 4
  store i32 %3639, ptr %462, align 4
  store i32 %3640, ptr %463, align 4
  store i32 %3641, ptr %464, align 4
  store i32 %3642, ptr %465, align 4
  store i32 %3643, ptr %466, align 4
  %3644 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %3644, ptr %467, align 4
  %3645 = load i32, ptr %467, align 4
  %3646 = icmp eq i32 %3645, 0
  %3647 = zext i1 %3646 to i32
  store i32 %3647, ptr %468, align 4
  %3648 = load i32, ptr %466, align 4
  %3649 = icmp slt i32 %3648, 0
  %3650 = zext i1 %3649 to i32
  store i32 %3650, ptr %469, align 4
  %3651 = load i32, ptr %468, align 4
  %3652 = icmp ne i32 %3651, 0
  br i1 %3652, label %3680, label %3653

3653:                                             ; preds = %shift64ExtraRightJamming.exit97
  %3654 = load i32, ptr %467, align 4
  %3655 = icmp eq i32 %3654, 1
  br i1 %3655, label %3656, label %3657

3656:                                             ; preds = %3653
  store i32 0, ptr %469, align 4
  br label %3679

3657:                                             ; preds = %3653
  %3658 = load i32, ptr %462, align 4
  %3659 = icmp ne i32 %3658, 0
  br i1 %3659, label %3660, label %3669

3660:                                             ; preds = %3657
  %3661 = load i32, ptr %467, align 4
  %3662 = icmp eq i32 %3661, 2
  br i1 %3662, label %3663, label %3666

3663:                                             ; preds = %3660
  %3664 = load i32, ptr %466, align 4
  %3665 = icmp ne i32 %3664, 0
  br label %3666

3666:                                             ; preds = %3663, %3660
  %3667 = phi i1 [ false, %3660 ], [ %3665, %3663 ]
  %3668 = zext i1 %3667 to i32
  store i32 %3668, ptr %469, align 4
  br label %3678

3669:                                             ; preds = %3657
  %3670 = load i32, ptr %467, align 4
  %3671 = icmp eq i32 %3670, 3
  br i1 %3671, label %3672, label %3675

3672:                                             ; preds = %3669
  %3673 = load i32, ptr %466, align 4
  %3674 = icmp ne i32 %3673, 0
  br label %3675

3675:                                             ; preds = %3672, %3669
  %3676 = phi i1 [ false, %3669 ], [ %3674, %3672 ]
  %3677 = zext i1 %3676 to i32
  store i32 %3677, ptr %469, align 4
  br label %3678

3678:                                             ; preds = %3675, %3666
  br label %3679

3679:                                             ; preds = %3678, %3656
  br label %3680

3680:                                             ; preds = %3679, %shift64ExtraRightJamming.exit97
  %3681 = load i32, ptr %463, align 4
  %3682 = trunc i32 %3681 to i16
  %3683 = zext i16 %3682 to i32
  %3684 = icmp sle i32 2045, %3683
  br i1 %3684, label %3685, label %3899

3685:                                             ; preds = %3680
  %3686 = load i32, ptr %463, align 4
  %3687 = icmp slt i32 2045, %3686
  br i1 %3687, label %3707, label %3688

3688:                                             ; preds = %3685
  %3689 = load i32, ptr %463, align 4
  %3690 = icmp eq i32 %3689, 2045
  br i1 %3690, label %3691, label %3749

3691:                                             ; preds = %3688
  %3692 = load i32, ptr %464, align 4
  %3693 = load i32, ptr %465, align 4
  store i32 2097151, ptr %418, align 4
  store i32 -1, ptr %419, align 4
  store i32 %3692, ptr %420, align 4
  store i32 %3693, ptr %421, align 4
  %3694 = load i32, ptr %418, align 4
  %3695 = load i32, ptr %420, align 4
  %3696 = icmp eq i32 %3694, %3695
  br i1 %3696, label %3697, label %eq64.exit96

3697:                                             ; preds = %3691
  %3698 = load i32, ptr %419, align 4
  %3699 = load i32, ptr %421, align 4
  %3700 = icmp eq i32 %3698, %3699
  br label %eq64.exit96

eq64.exit96:                                      ; preds = %3691, %3697
  %3701 = phi i1 [ false, %3691 ], [ %3700, %3697 ]
  %3702 = zext i1 %3701 to i32
  %3703 = icmp ne i32 %3702, 0
  br i1 %3703, label %3704, label %3749

3704:                                             ; preds = %eq64.exit96
  %3705 = load i32, ptr %469, align 4
  %3706 = icmp ne i32 %3705, 0
  br i1 %3706, label %3707, label %3749

3707:                                             ; preds = %3704, %3685
  store i32 5, ptr %422, align 4
  %3708 = load i32, ptr %422, align 4
  %3709 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3710 = or i32 %3709, %3708
  store i32 %3710, ptr @movlite_inline_float_exception_flags, align 4
  %3711 = load i32, ptr %467, align 4
  %3712 = icmp eq i32 %3711, 1
  br i1 %3712, label %3725, label %3713

3713:                                             ; preds = %3707
  %3714 = load i32, ptr %462, align 4
  %3715 = icmp ne i32 %3714, 0
  br i1 %3715, label %3716, label %3719

3716:                                             ; preds = %3713
  %3717 = load i32, ptr %467, align 4
  %3718 = icmp eq i32 %3717, 3
  br i1 %3718, label %3725, label %3719

3719:                                             ; preds = %3716, %3713
  %3720 = load i32, ptr %462, align 4
  %3721 = icmp ne i32 %3720, 0
  br i1 %3721, label %3737, label %3722

3722:                                             ; preds = %3719
  %3723 = load i32, ptr %467, align 4
  %3724 = icmp eq i32 %3723, 2
  br i1 %3724, label %3725, label %3737

3725:                                             ; preds = %3722, %3716, %3707
  %3726 = load i32, ptr %462, align 4
  store i32 %3726, ptr %424, align 4
  store i32 2046, ptr %425, align 4
  store i32 1048575, ptr %426, align 4
  store i32 -1, ptr %427, align 4
  %3727 = load i32, ptr %427, align 4
  %3728 = getelementptr inbounds nuw %struct.float64, ptr %423, i32 0, i32 1
  store i32 %3727, ptr %3728, align 4
  %3729 = load i32, ptr %424, align 4
  %3730 = shl i32 %3729, 31
  %3731 = load i32, ptr %425, align 4
  %3732 = shl i32 %3731, 20
  %3733 = add i32 %3730, %3732
  %3734 = load i32, ptr %426, align 4
  %3735 = add i32 %3733, %3734
  store i32 %3735, ptr %423, align 4
  %3736 = load i64, ptr %423, align 4
  store i64 %3736, ptr %461, align 4
  br label %roundAndPackFloat64.exit93

3737:                                             ; preds = %3722, %3719
  %3738 = load i32, ptr %462, align 4
  store i32 %3738, ptr %429, align 4
  store i32 2047, ptr %430, align 4
  store i32 0, ptr %431, align 4
  store i32 0, ptr %432, align 4
  %3739 = load i32, ptr %432, align 4
  %3740 = getelementptr inbounds nuw %struct.float64, ptr %428, i32 0, i32 1
  store i32 %3739, ptr %3740, align 4
  %3741 = load i32, ptr %429, align 4
  %3742 = shl i32 %3741, 31
  %3743 = load i32, ptr %430, align 4
  %3744 = shl i32 %3743, 20
  %3745 = add i32 %3742, %3744
  %3746 = load i32, ptr %431, align 4
  %3747 = add i32 %3745, %3746
  store i32 %3747, ptr %428, align 4
  %3748 = load i64, ptr %428, align 4
  store i64 %3748, ptr %461, align 4
  br label %roundAndPackFloat64.exit93

3749:                                             ; preds = %3704, %eq64.exit96, %3688
  %3750 = load i32, ptr %463, align 4
  %3751 = icmp slt i32 %3750, 0
  br i1 %3751, label %3752, label %3898

3752:                                             ; preds = %3749
  %3753 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %3754 = icmp eq i32 %3753, 1
  br i1 %3754, label %3780, label %3755

3755:                                             ; preds = %3752
  %3756 = load i32, ptr %463, align 4
  %3757 = icmp slt i32 %3756, -1
  br i1 %3757, label %3780, label %3758

3758:                                             ; preds = %3755
  %3759 = load i32, ptr %469, align 4
  %3760 = icmp ne i32 %3759, 0
  br i1 %3760, label %3761, label %3780

3761:                                             ; preds = %3758
  %3762 = load i32, ptr %464, align 4
  %3763 = load i32, ptr %465, align 4
  store i32 %3762, ptr %433, align 4
  store i32 %3763, ptr %434, align 4
  store i32 2097151, ptr %435, align 4
  store i32 -1, ptr %436, align 4
  %3764 = load i32, ptr %433, align 4
  %3765 = load i32, ptr %435, align 4
  %3766 = icmp ult i32 %3764, %3765
  br i1 %3766, label %lt64.exit95, label %3767

3767:                                             ; preds = %3761
  %3768 = load i32, ptr %433, align 4
  %3769 = load i32, ptr %435, align 4
  %3770 = icmp eq i32 %3768, %3769
  br i1 %3770, label %3771, label %3775

3771:                                             ; preds = %3767
  %3772 = load i32, ptr %434, align 4
  %3773 = load i32, ptr %436, align 4
  %3774 = icmp ult i32 %3772, %3773
  br label %3775

3775:                                             ; preds = %3771, %3767
  %3776 = phi i1 [ false, %3767 ], [ %3774, %3771 ]
  br label %lt64.exit95

lt64.exit95:                                      ; preds = %3761, %3775
  %3777 = phi i1 [ true, %3761 ], [ %3776, %3775 ]
  %3778 = zext i1 %3777 to i32
  %3779 = icmp ne i32 %3778, 0
  br label %3780

3780:                                             ; preds = %lt64.exit95, %3758, %3755, %3752
  %3781 = phi i1 [ true, %3758 ], [ true, %3755 ], [ true, %3752 ], [ %3779, %lt64.exit95 ]
  %3782 = zext i1 %3781 to i32
  store i32 %3782, ptr %470, align 4
  %3783 = load i32, ptr %464, align 4
  %3784 = load i32, ptr %465, align 4
  %3785 = load i32, ptr %466, align 4
  %3786 = load i32, ptr %463, align 4
  %3787 = sub nsw i32 0, %3786
  store i32 %3783, ptr %437, align 4
  store i32 %3784, ptr %438, align 4
  store i32 %3785, ptr %439, align 4
  store i32 %3787, ptr %440, align 4
  store ptr %464, ptr %441, align 8
  store ptr %465, ptr %442, align 8
  store ptr %466, ptr %443, align 8
  %3788 = load i32, ptr %440, align 4
  %3789 = sub nsw i32 0, %3788
  %3790 = and i32 %3789, 31
  store i32 %3790, ptr %447, align 4
  %3791 = load i32, ptr %440, align 4
  %3792 = icmp eq i32 %3791, 0
  br i1 %3792, label %3793, label %3797

3793:                                             ; preds = %3780
  %3794 = load i32, ptr %439, align 4
  store i32 %3794, ptr %446, align 4
  %3795 = load i32, ptr %438, align 4
  store i32 %3795, ptr %445, align 4
  %3796 = load i32, ptr %437, align 4
  store i32 %3796, ptr %444, align 4
  br label %shift64ExtraRightJamming.exit94

3797:                                             ; preds = %3780
  %3798 = load i32, ptr %440, align 4
  %3799 = icmp slt i32 %3798, 32
  br i1 %3799, label %3800, label %3814

3800:                                             ; preds = %3797
  %3801 = load i32, ptr %438, align 4
  %3802 = load i32, ptr %447, align 4
  %3803 = shl i32 %3801, %3802
  store i32 %3803, ptr %446, align 4
  %3804 = load i32, ptr %437, align 4
  %3805 = load i32, ptr %447, align 4
  %3806 = shl i32 %3804, %3805
  %3807 = load i32, ptr %438, align 4
  %3808 = load i32, ptr %440, align 4
  %3809 = lshr i32 %3807, %3808
  %3810 = or i32 %3806, %3809
  store i32 %3810, ptr %445, align 4
  %3811 = load i32, ptr %437, align 4
  %3812 = load i32, ptr %440, align 4
  %3813 = lshr i32 %3811, %3812
  store i32 %3813, ptr %444, align 4
  br label %3847

3814:                                             ; preds = %3797
  %3815 = load i32, ptr %440, align 4
  %3816 = icmp eq i32 %3815, 32
  br i1 %3816, label %3817, label %3820

3817:                                             ; preds = %3814
  %3818 = load i32, ptr %438, align 4
  store i32 %3818, ptr %446, align 4
  %3819 = load i32, ptr %437, align 4
  store i32 %3819, ptr %445, align 4
  br label %3846

3820:                                             ; preds = %3814
  %3821 = load i32, ptr %438, align 4
  %3822 = load i32, ptr %439, align 4
  %3823 = or i32 %3822, %3821
  store i32 %3823, ptr %439, align 4
  %3824 = load i32, ptr %440, align 4
  %3825 = icmp slt i32 %3824, 64
  br i1 %3825, label %3826, label %3834

3826:                                             ; preds = %3820
  %3827 = load i32, ptr %437, align 4
  %3828 = load i32, ptr %447, align 4
  %3829 = shl i32 %3827, %3828
  store i32 %3829, ptr %446, align 4
  %3830 = load i32, ptr %437, align 4
  %3831 = load i32, ptr %440, align 4
  %3832 = and i32 %3831, 31
  %3833 = lshr i32 %3830, %3832
  store i32 %3833, ptr %445, align 4
  br label %3845

3834:                                             ; preds = %3820
  %3835 = load i32, ptr %440, align 4
  %3836 = icmp eq i32 %3835, 64
  br i1 %3836, label %3837, label %3839

3837:                                             ; preds = %3834
  %3838 = load i32, ptr %437, align 4
  br label %3843

3839:                                             ; preds = %3834
  %3840 = load i32, ptr %437, align 4
  %3841 = icmp ne i32 %3840, 0
  %3842 = zext i1 %3841 to i32
  br label %3843

3843:                                             ; preds = %3839, %3837
  %3844 = phi i32 [ %3838, %3837 ], [ %3842, %3839 ]
  store i32 %3844, ptr %446, align 4
  store i32 0, ptr %445, align 4
  br label %3845

3845:                                             ; preds = %3843, %3826
  br label %3846

3846:                                             ; preds = %3845, %3817
  store i32 0, ptr %444, align 4
  br label %3847

3847:                                             ; preds = %3846, %3800
  %3848 = load i32, ptr %439, align 4
  %3849 = icmp ne i32 %3848, 0
  %3850 = zext i1 %3849 to i32
  %3851 = load i32, ptr %446, align 4
  %3852 = or i32 %3851, %3850
  store i32 %3852, ptr %446, align 4
  br label %shift64ExtraRightJamming.exit94

shift64ExtraRightJamming.exit94:                  ; preds = %3793, %3847
  %3853 = load i32, ptr %446, align 4
  %3854 = load ptr, ptr %443, align 8
  store i32 %3853, ptr %3854, align 4
  %3855 = load i32, ptr %445, align 4
  %3856 = load ptr, ptr %442, align 8
  store i32 %3855, ptr %3856, align 4
  %3857 = load i32, ptr %444, align 4
  %3858 = load ptr, ptr %441, align 8
  store i32 %3857, ptr %3858, align 4
  store i32 0, ptr %463, align 4
  %3859 = load i32, ptr %470, align 4
  %3860 = icmp ne i32 %3859, 0
  br i1 %3860, label %3861, label %3868

3861:                                             ; preds = %shift64ExtraRightJamming.exit94
  %3862 = load i32, ptr %466, align 4
  %3863 = icmp ne i32 %3862, 0
  br i1 %3863, label %3864, label %3868

3864:                                             ; preds = %3861
  store i32 2, ptr %448, align 4
  %3865 = load i32, ptr %448, align 4
  %3866 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3867 = or i32 %3866, %3865
  store i32 %3867, ptr @movlite_inline_float_exception_flags, align 4
  br label %3868

3868:                                             ; preds = %3864, %3861, %shift64ExtraRightJamming.exit94
  %3869 = load i32, ptr %468, align 4
  %3870 = icmp ne i32 %3869, 0
  br i1 %3870, label %3871, label %3875

3871:                                             ; preds = %3868
  %3872 = load i32, ptr %466, align 4
  %3873 = icmp slt i32 %3872, 0
  %3874 = zext i1 %3873 to i32
  store i32 %3874, ptr %469, align 4
  br label %3897

3875:                                             ; preds = %3868
  %3876 = load i32, ptr %462, align 4
  %3877 = icmp ne i32 %3876, 0
  br i1 %3877, label %3878, label %3887

3878:                                             ; preds = %3875
  %3879 = load i32, ptr %467, align 4
  %3880 = icmp eq i32 %3879, 2
  br i1 %3880, label %3881, label %3884

3881:                                             ; preds = %3878
  %3882 = load i32, ptr %466, align 4
  %3883 = icmp ne i32 %3882, 0
  br label %3884

3884:                                             ; preds = %3881, %3878
  %3885 = phi i1 [ false, %3878 ], [ %3883, %3881 ]
  %3886 = zext i1 %3885 to i32
  store i32 %3886, ptr %469, align 4
  br label %3896

3887:                                             ; preds = %3875
  %3888 = load i32, ptr %467, align 4
  %3889 = icmp eq i32 %3888, 3
  br i1 %3889, label %3890, label %3893

3890:                                             ; preds = %3887
  %3891 = load i32, ptr %466, align 4
  %3892 = icmp ne i32 %3891, 0
  br label %3893

3893:                                             ; preds = %3890, %3887
  %3894 = phi i1 [ false, %3887 ], [ %3892, %3890 ]
  %3895 = zext i1 %3894 to i32
  store i32 %3895, ptr %469, align 4
  br label %3896

3896:                                             ; preds = %3893, %3884
  br label %3897

3897:                                             ; preds = %3896, %3871
  br label %3898

3898:                                             ; preds = %3897, %3749
  br label %3899

3899:                                             ; preds = %3898, %3680
  %3900 = load i32, ptr %466, align 4
  %3901 = icmp ne i32 %3900, 0
  br i1 %3901, label %3902, label %3905

3902:                                             ; preds = %3899
  %3903 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3904 = or i32 %3903, 1
  store i32 %3904, ptr @movlite_inline_float_exception_flags, align 4
  br label %3905

3905:                                             ; preds = %3902, %3899
  %3906 = load i32, ptr %469, align 4
  %3907 = icmp ne i32 %3906, 0
  br i1 %3907, label %3908, label %3935

3908:                                             ; preds = %3905
  %3909 = load i32, ptr %464, align 4
  %3910 = load i32, ptr %465, align 4
  store i32 %3909, ptr %449, align 4
  store i32 %3910, ptr %450, align 4
  store i32 0, ptr %451, align 4
  store i32 1, ptr %452, align 4
  store ptr %464, ptr %453, align 8
  store ptr %465, ptr %454, align 8
  %3911 = load i32, ptr %450, align 4
  %3912 = load i32, ptr %452, align 4
  %3913 = add i32 %3911, %3912
  store i32 %3913, ptr %455, align 4
  %3914 = load i32, ptr %455, align 4
  %3915 = load ptr, ptr %454, align 8
  store i32 %3914, ptr %3915, align 4
  %3916 = load i32, ptr %449, align 4
  %3917 = load i32, ptr %451, align 4
  %3918 = add i32 %3916, %3917
  %3919 = load i32, ptr %455, align 4
  %3920 = load i32, ptr %450, align 4
  %3921 = icmp ult i32 %3919, %3920
  %3922 = zext i1 %3921 to i32
  %3923 = add i32 %3918, %3922
  %3924 = load ptr, ptr %453, align 8
  store i32 %3923, ptr %3924, align 4
  %3925 = load i32, ptr %466, align 4
  %3926 = load i32, ptr %466, align 4
  %3927 = add i32 %3925, %3926
  %3928 = icmp eq i32 %3927, 0
  %3929 = zext i1 %3928 to i32
  %3930 = load i32, ptr %468, align 4
  %3931 = and i32 %3929, %3930
  %3932 = xor i32 %3931, -1
  %3933 = load i32, ptr %465, align 4
  %3934 = and i32 %3933, %3932
  store i32 %3934, ptr %465, align 4
  br label %3942

3935:                                             ; preds = %3905
  %3936 = load i32, ptr %464, align 4
  %3937 = load i32, ptr %465, align 4
  %3938 = or i32 %3936, %3937
  %3939 = icmp eq i32 %3938, 0
  br i1 %3939, label %3940, label %3941

3940:                                             ; preds = %3935
  store i32 0, ptr %463, align 4
  br label %3941

3941:                                             ; preds = %3940, %3935
  br label %3942

3942:                                             ; preds = %3941, %3908
  %3943 = load i32, ptr %462, align 4
  %3944 = load i32, ptr %463, align 4
  %3945 = load i32, ptr %464, align 4
  %3946 = load i32, ptr %465, align 4
  store i32 %3943, ptr %457, align 4
  store i32 %3944, ptr %458, align 4
  store i32 %3945, ptr %459, align 4
  store i32 %3946, ptr %460, align 4
  %3947 = load i32, ptr %460, align 4
  %3948 = getelementptr inbounds nuw %struct.float64, ptr %456, i32 0, i32 1
  store i32 %3947, ptr %3948, align 4
  %3949 = load i32, ptr %457, align 4
  %3950 = shl i32 %3949, 31
  %3951 = load i32, ptr %458, align 4
  %3952 = shl i32 %3951, 20
  %3953 = add i32 %3950, %3952
  %3954 = load i32, ptr %459, align 4
  %3955 = add i32 %3953, %3954
  store i32 %3955, ptr %456, align 4
  %3956 = load i64, ptr %456, align 4
  store i64 %3956, ptr %461, align 4
  br label %roundAndPackFloat64.exit93

roundAndPackFloat64.exit93:                       ; preds = %3725, %3737, %3942
  %3957 = load i64, ptr %461, align 4
  store i64 %3957, ptr %471, align 4
  br label %float64_div.exit92

float64_div.exit92:                               ; preds = %propagateFloat64NaN.exit126, %propagateFloat64NaN.exit119, %2205, %propagateFloat64NaN.exit112, %2393, %2421, %2426, %2558, %roundAndPackFloat64.exit93
  %3958 = load i64, ptr %471, align 4
  %3959 = shl i64 %3958, 32
  %3960 = lshr i64 %3958, 32
  %3961 = or i64 %3959, %3960
  %3962 = bitcast i64 %3961 to double
  %3963 = bitcast double %3962 to i64
  %3964 = shl i64 %3963, 32
  %3965 = lshr i64 %3963, 32
  %3966 = or i64 %3964, %3965
  store i64 %3966, ptr %762, align 4
  store i64 -7378697626696705639, ptr %763, align 4
  %3967 = load i64, ptr %762, align 4
  store i64 %3967, ptr %496, align 4
  %3968 = getelementptr inbounds nuw %struct.float64, ptr %496, i32 0, i32 1
  %3969 = load i32, ptr %3968, align 4
  store i32 %3969, ptr %771, align 4
  %3970 = load i64, ptr %762, align 4
  store i64 %3970, ptr %497, align 4
  %3971 = load i32, ptr %497, align 4
  %3972 = and i32 %3971, 1048575
  store i32 %3972, ptr %770, align 4
  %3973 = load i64, ptr %762, align 4
  store i64 %3973, ptr %498, align 4
  %3974 = load i32, ptr %498, align 4
  %3975 = lshr i32 %3974, 20
  %3976 = and i32 %3975, 2047
  store i32 %3976, ptr %767, align 4
  %3977 = load i64, ptr %762, align 4
  store i64 %3977, ptr %499, align 4
  %3978 = load i32, ptr %499, align 4
  %3979 = lshr i32 %3978, 31
  store i32 %3979, ptr %764, align 4
  %3980 = load i64, ptr %763, align 4
  store i64 %3980, ptr %500, align 4
  %3981 = getelementptr inbounds nuw %struct.float64, ptr %500, i32 0, i32 1
  %3982 = load i32, ptr %3981, align 4
  store i32 %3982, ptr %773, align 4
  %3983 = load i64, ptr %763, align 4
  store i64 %3983, ptr %501, align 4
  %3984 = load i32, ptr %501, align 4
  %3985 = and i32 %3984, 1048575
  store i32 %3985, ptr %772, align 4
  %3986 = load i64, ptr %763, align 4
  store i64 %3986, ptr %502, align 4
  %3987 = load i32, ptr %502, align 4
  %3988 = lshr i32 %3987, 20
  %3989 = and i32 %3988, 2047
  store i32 %3989, ptr %768, align 4
  %3990 = load i64, ptr %763, align 4
  store i64 %3990, ptr %503, align 4
  %3991 = load i32, ptr %503, align 4
  %3992 = lshr i32 %3991, 31
  store i32 %3992, ptr %765, align 4
  %3993 = load i32, ptr %764, align 4
  %3994 = load i32, ptr %765, align 4
  %3995 = xor i32 %3993, %3994
  store i32 %3995, ptr %766, align 4
  %3996 = load i32, ptr %767, align 4
  %3997 = icmp eq i32 %3996, 2047
  br i1 %3997, label %3998, label %4199

3998:                                             ; preds = %float64_div.exit92
  %3999 = load i32, ptr %770, align 4
  %4000 = load i32, ptr %771, align 4
  %4001 = or i32 %3999, %4000
  %4002 = icmp ne i32 %4001, 0
  br i1 %4002, label %4011, label %4003

4003:                                             ; preds = %3998
  %4004 = load i32, ptr %768, align 4
  %4005 = icmp eq i32 %4004, 2047
  br i1 %4005, label %4006, label %4179

4006:                                             ; preds = %4003
  %4007 = load i32, ptr %772, align 4
  %4008 = load i32, ptr %773, align 4
  %4009 = or i32 %4007, %4008
  %4010 = icmp ne i32 %4009, 0
  br i1 %4010, label %4011, label %4179

4011:                                             ; preds = %4006, %3998
  %4012 = load i64, ptr %762, align 4
  %4013 = load i64, ptr %763, align 4
  store i64 %4012, ptr %518, align 4
  store i64 %4013, ptr %519, align 4
  %4014 = load i64, ptr %518, align 4
  store i64 %4014, ptr %504, align 4
  %4015 = load i32, ptr %504, align 4
  %4016 = shl i32 %4015, 1
  %4017 = icmp ule i32 -2097152, %4016
  br i1 %4017, label %4018, label %float64_is_nan.exit91

4018:                                             ; preds = %4011
  %4019 = getelementptr inbounds nuw %struct.float64, ptr %504, i32 0, i32 1
  %4020 = load i32, ptr %4019, align 4
  %4021 = icmp ne i32 %4020, 0
  br i1 %4021, label %4026, label %4022

4022:                                             ; preds = %4018
  %4023 = load i32, ptr %504, align 4
  %4024 = and i32 %4023, 1048575
  %4025 = icmp ne i32 %4024, 0
  br label %4026

4026:                                             ; preds = %4022, %4018
  %4027 = phi i1 [ true, %4018 ], [ %4025, %4022 ]
  br label %float64_is_nan.exit91

float64_is_nan.exit91:                            ; preds = %4011, %4026
  %4028 = phi i1 [ false, %4011 ], [ %4027, %4026 ]
  %4029 = zext i1 %4028 to i32
  store i32 %4029, ptr %520, align 4
  %4030 = load i64, ptr %518, align 4
  store i64 %4030, ptr %505, align 4
  %4031 = load i32, ptr %505, align 4
  %4032 = lshr i32 %4031, 19
  %4033 = and i32 %4032, 4095
  %4034 = icmp eq i32 %4033, 4094
  br i1 %4034, label %4035, label %float64_is_signaling_nan.exit90

4035:                                             ; preds = %float64_is_nan.exit91
  %4036 = getelementptr inbounds nuw %struct.float64, ptr %505, i32 0, i32 1
  %4037 = load i32, ptr %4036, align 4
  %4038 = icmp ne i32 %4037, 0
  br i1 %4038, label %4043, label %4039

4039:                                             ; preds = %4035
  %4040 = load i32, ptr %505, align 4
  %4041 = and i32 %4040, 524287
  %4042 = icmp ne i32 %4041, 0
  br label %4043

4043:                                             ; preds = %4039, %4035
  %4044 = phi i1 [ true, %4035 ], [ %4042, %4039 ]
  br label %float64_is_signaling_nan.exit90

float64_is_signaling_nan.exit90:                  ; preds = %float64_is_nan.exit91, %4043
  %4045 = phi i1 [ false, %float64_is_nan.exit91 ], [ %4044, %4043 ]
  %4046 = zext i1 %4045 to i32
  store i32 %4046, ptr %521, align 4
  %4047 = load i64, ptr %519, align 4
  store i64 %4047, ptr %506, align 4
  %4048 = load i32, ptr %506, align 4
  %4049 = shl i32 %4048, 1
  %4050 = icmp ule i32 -2097152, %4049
  br i1 %4050, label %4051, label %float64_is_nan.exit89

4051:                                             ; preds = %float64_is_signaling_nan.exit90
  %4052 = getelementptr inbounds nuw %struct.float64, ptr %506, i32 0, i32 1
  %4053 = load i32, ptr %4052, align 4
  %4054 = icmp ne i32 %4053, 0
  br i1 %4054, label %4059, label %4055

4055:                                             ; preds = %4051
  %4056 = load i32, ptr %506, align 4
  %4057 = and i32 %4056, 1048575
  %4058 = icmp ne i32 %4057, 0
  br label %4059

4059:                                             ; preds = %4055, %4051
  %4060 = phi i1 [ true, %4051 ], [ %4058, %4055 ]
  br label %float64_is_nan.exit89

float64_is_nan.exit89:                            ; preds = %float64_is_signaling_nan.exit90, %4059
  %4061 = phi i1 [ false, %float64_is_signaling_nan.exit90 ], [ %4060, %4059 ]
  %4062 = zext i1 %4061 to i32
  store i32 %4062, ptr %522, align 4
  %4063 = load i64, ptr %519, align 4
  store i64 %4063, ptr %507, align 4
  %4064 = load i32, ptr %507, align 4
  %4065 = lshr i32 %4064, 19
  %4066 = and i32 %4065, 4095
  %4067 = icmp eq i32 %4066, 4094
  br i1 %4067, label %4068, label %float64_is_signaling_nan.exit88

4068:                                             ; preds = %float64_is_nan.exit89
  %4069 = getelementptr inbounds nuw %struct.float64, ptr %507, i32 0, i32 1
  %4070 = load i32, ptr %4069, align 4
  %4071 = icmp ne i32 %4070, 0
  br i1 %4071, label %4076, label %4072

4072:                                             ; preds = %4068
  %4073 = load i32, ptr %507, align 4
  %4074 = and i32 %4073, 524287
  %4075 = icmp ne i32 %4074, 0
  br label %4076

4076:                                             ; preds = %4072, %4068
  %4077 = phi i1 [ true, %4068 ], [ %4075, %4072 ]
  br label %float64_is_signaling_nan.exit88

float64_is_signaling_nan.exit88:                  ; preds = %float64_is_nan.exit89, %4076
  %4078 = phi i1 [ false, %float64_is_nan.exit89 ], [ %4077, %4076 ]
  %4079 = zext i1 %4078 to i32
  store i32 %4079, ptr %523, align 4
  %4080 = load i32, ptr %518, align 4
  %4081 = or i32 %4080, 524288
  store i32 %4081, ptr %518, align 4
  %4082 = load i32, ptr %519, align 4
  %4083 = or i32 %4082, 524288
  store i32 %4083, ptr %519, align 4
  %4084 = load i32, ptr %521, align 4
  %4085 = load i32, ptr %523, align 4
  %4086 = or i32 %4084, %4085
  %4087 = icmp ne i32 %4086, 0
  br i1 %4087, label %4088, label %4092

4088:                                             ; preds = %float64_is_signaling_nan.exit88
  store i32 16, ptr %508, align 4
  %4089 = load i32, ptr %508, align 4
  %4090 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4091 = or i32 %4090, %4089
  store i32 %4091, ptr @movlite_inline_float_exception_flags, align 4
  br label %4092

4092:                                             ; preds = %4088, %float64_is_signaling_nan.exit88
  %4093 = load i32, ptr %521, align 4
  %4094 = icmp ne i32 %4093, 0
  br i1 %4094, label %4095, label %4105

4095:                                             ; preds = %4092
  %4096 = load i32, ptr %523, align 4
  %4097 = icmp ne i32 %4096, 0
  br i1 %4097, label %4098, label %4099

4098:                                             ; preds = %4095
  br label %4118

4099:                                             ; preds = %4095
  %4100 = load i32, ptr %522, align 4
  %4101 = icmp ne i32 %4100, 0
  br i1 %4101, label %4102, label %4103

4102:                                             ; preds = %4099
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %517, ptr align 4 %519, i64 8, i1 false)
  br label %4104

4103:                                             ; preds = %4099
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %517, ptr align 4 %518, i64 8, i1 false)
  br label %4104

4104:                                             ; preds = %4103, %4102
  br label %propagateFloat64NaN.exit85

4105:                                             ; preds = %4092
  %4106 = load i32, ptr %520, align 4
  %4107 = icmp ne i32 %4106, 0
  br i1 %4107, label %4108, label %4177

4108:                                             ; preds = %4105
  %4109 = load i32, ptr %523, align 4
  %4110 = load i32, ptr %522, align 4
  %4111 = icmp ne i32 %4110, 0
  %4112 = xor i1 %4111, true
  %4113 = zext i1 %4112 to i32
  %4114 = or i32 %4109, %4113
  %4115 = icmp ne i32 %4114, 0
  br i1 %4115, label %4116, label %4117

4116:                                             ; preds = %4108
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %517, ptr align 4 %518, i64 8, i1 false)
  br label %propagateFloat64NaN.exit85

4117:                                             ; preds = %4108
  br label %4118

4118:                                             ; preds = %4117, %4098
  %4119 = load i32, ptr %518, align 4
  %4120 = shl i32 %4119, 1
  %4121 = getelementptr inbounds nuw %struct.float64, ptr %518, i32 0, i32 1
  %4122 = load i32, ptr %4121, align 4
  %4123 = load i32, ptr %519, align 4
  %4124 = shl i32 %4123, 1
  %4125 = getelementptr inbounds nuw %struct.float64, ptr %519, i32 0, i32 1
  %4126 = load i32, ptr %4125, align 4
  store i32 %4120, ptr %509, align 4
  store i32 %4122, ptr %510, align 4
  store i32 %4124, ptr %511, align 4
  store i32 %4126, ptr %512, align 4
  %4127 = load i32, ptr %509, align 4
  %4128 = load i32, ptr %511, align 4
  %4129 = icmp ult i32 %4127, %4128
  br i1 %4129, label %lt64.exit87, label %4130

4130:                                             ; preds = %4118
  %4131 = load i32, ptr %509, align 4
  %4132 = load i32, ptr %511, align 4
  %4133 = icmp eq i32 %4131, %4132
  br i1 %4133, label %4134, label %4138

4134:                                             ; preds = %4130
  %4135 = load i32, ptr %510, align 4
  %4136 = load i32, ptr %512, align 4
  %4137 = icmp ult i32 %4135, %4136
  br label %4138

4138:                                             ; preds = %4134, %4130
  %4139 = phi i1 [ false, %4130 ], [ %4137, %4134 ]
  br label %lt64.exit87

lt64.exit87:                                      ; preds = %4118, %4138
  %4140 = phi i1 [ true, %4118 ], [ %4139, %4138 ]
  %4141 = zext i1 %4140 to i32
  %4142 = icmp ne i32 %4141, 0
  br i1 %4142, label %4143, label %4144

4143:                                             ; preds = %lt64.exit87
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %517, ptr align 4 %519, i64 8, i1 false)
  br label %propagateFloat64NaN.exit85

4144:                                             ; preds = %lt64.exit87
  %4145 = load i32, ptr %519, align 4
  %4146 = shl i32 %4145, 1
  %4147 = getelementptr inbounds nuw %struct.float64, ptr %519, i32 0, i32 1
  %4148 = load i32, ptr %4147, align 4
  %4149 = load i32, ptr %518, align 4
  %4150 = shl i32 %4149, 1
  %4151 = getelementptr inbounds nuw %struct.float64, ptr %518, i32 0, i32 1
  %4152 = load i32, ptr %4151, align 4
  store i32 %4146, ptr %513, align 4
  store i32 %4148, ptr %514, align 4
  store i32 %4150, ptr %515, align 4
  store i32 %4152, ptr %516, align 4
  %4153 = load i32, ptr %513, align 4
  %4154 = load i32, ptr %515, align 4
  %4155 = icmp ult i32 %4153, %4154
  br i1 %4155, label %lt64.exit86, label %4156

4156:                                             ; preds = %4144
  %4157 = load i32, ptr %513, align 4
  %4158 = load i32, ptr %515, align 4
  %4159 = icmp eq i32 %4157, %4158
  br i1 %4159, label %4160, label %4164

4160:                                             ; preds = %4156
  %4161 = load i32, ptr %514, align 4
  %4162 = load i32, ptr %516, align 4
  %4163 = icmp ult i32 %4161, %4162
  br label %4164

4164:                                             ; preds = %4160, %4156
  %4165 = phi i1 [ false, %4156 ], [ %4163, %4160 ]
  br label %lt64.exit86

lt64.exit86:                                      ; preds = %4144, %4164
  %4166 = phi i1 [ true, %4144 ], [ %4165, %4164 ]
  %4167 = zext i1 %4166 to i32
  %4168 = icmp ne i32 %4167, 0
  br i1 %4168, label %4169, label %4170

4169:                                             ; preds = %lt64.exit86
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %517, ptr align 4 %518, i64 8, i1 false)
  br label %propagateFloat64NaN.exit85

4170:                                             ; preds = %lt64.exit86
  %4171 = load i32, ptr %518, align 4
  %4172 = load i32, ptr %519, align 4
  %4173 = icmp ult i32 %4171, %4172
  br i1 %4173, label %4174, label %4175

4174:                                             ; preds = %4170
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %517, ptr align 4 %518, i64 8, i1 false)
  br label %4176

4175:                                             ; preds = %4170
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %517, ptr align 4 %519, i64 8, i1 false)
  br label %4176

4176:                                             ; preds = %4175, %4174
  br label %propagateFloat64NaN.exit85

4177:                                             ; preds = %4105
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %517, ptr align 4 %519, i64 8, i1 false)
  br label %propagateFloat64NaN.exit85

propagateFloat64NaN.exit85:                       ; preds = %4104, %4116, %4143, %4169, %4176, %4177
  %4178 = load i64, ptr %517, align 4
  store i64 %4178, ptr %761, align 4
  br label %float64_mul.exit63

4179:                                             ; preds = %4006, %4003
  %4180 = load i32, ptr %768, align 4
  %4181 = load i32, ptr %772, align 4
  %4182 = or i32 %4180, %4181
  %4183 = load i32, ptr %773, align 4
  %4184 = or i32 %4182, %4183
  %4185 = icmp eq i32 %4184, 0
  br i1 %4185, label %4186, label %4187

4186:                                             ; preds = %4179
  br label %4383

4187:                                             ; preds = %4179
  %4188 = load i32, ptr %766, align 4
  store i32 %4188, ptr %525, align 4
  store i32 2047, ptr %526, align 4
  store i32 0, ptr %527, align 4
  store i32 0, ptr %528, align 4
  %4189 = load i32, ptr %528, align 4
  %4190 = getelementptr inbounds nuw %struct.float64, ptr %524, i32 0, i32 1
  store i32 %4189, ptr %4190, align 4
  %4191 = load i32, ptr %525, align 4
  %4192 = shl i32 %4191, 31
  %4193 = load i32, ptr %526, align 4
  %4194 = shl i32 %4193, 20
  %4195 = add i32 %4192, %4194
  %4196 = load i32, ptr %527, align 4
  %4197 = add i32 %4195, %4196
  store i32 %4197, ptr %524, align 4
  %4198 = load i64, ptr %524, align 4
  store i64 %4198, ptr %761, align 4
  br label %float64_mul.exit63

4199:                                             ; preds = %float64_div.exit92
  %4200 = load i32, ptr %768, align 4
  %4201 = icmp eq i32 %4200, 2047
  br i1 %4201, label %4202, label %4400

4202:                                             ; preds = %4199
  %4203 = load i32, ptr %772, align 4
  %4204 = load i32, ptr %773, align 4
  %4205 = or i32 %4203, %4204
  %4206 = icmp ne i32 %4205, 0
  br i1 %4206, label %4207, label %4375

4207:                                             ; preds = %4202
  %4208 = load i64, ptr %762, align 4
  %4209 = load i64, ptr %763, align 4
  store i64 %4208, ptr %543, align 4
  store i64 %4209, ptr %544, align 4
  %4210 = load i64, ptr %543, align 4
  store i64 %4210, ptr %529, align 4
  %4211 = load i32, ptr %529, align 4
  %4212 = shl i32 %4211, 1
  %4213 = icmp ule i32 -2097152, %4212
  br i1 %4213, label %4214, label %float64_is_nan.exit84

4214:                                             ; preds = %4207
  %4215 = getelementptr inbounds nuw %struct.float64, ptr %529, i32 0, i32 1
  %4216 = load i32, ptr %4215, align 4
  %4217 = icmp ne i32 %4216, 0
  br i1 %4217, label %4222, label %4218

4218:                                             ; preds = %4214
  %4219 = load i32, ptr %529, align 4
  %4220 = and i32 %4219, 1048575
  %4221 = icmp ne i32 %4220, 0
  br label %4222

4222:                                             ; preds = %4218, %4214
  %4223 = phi i1 [ true, %4214 ], [ %4221, %4218 ]
  br label %float64_is_nan.exit84

float64_is_nan.exit84:                            ; preds = %4207, %4222
  %4224 = phi i1 [ false, %4207 ], [ %4223, %4222 ]
  %4225 = zext i1 %4224 to i32
  store i32 %4225, ptr %545, align 4
  %4226 = load i64, ptr %543, align 4
  store i64 %4226, ptr %530, align 4
  %4227 = load i32, ptr %530, align 4
  %4228 = lshr i32 %4227, 19
  %4229 = and i32 %4228, 4095
  %4230 = icmp eq i32 %4229, 4094
  br i1 %4230, label %4231, label %float64_is_signaling_nan.exit83

4231:                                             ; preds = %float64_is_nan.exit84
  %4232 = getelementptr inbounds nuw %struct.float64, ptr %530, i32 0, i32 1
  %4233 = load i32, ptr %4232, align 4
  %4234 = icmp ne i32 %4233, 0
  br i1 %4234, label %4239, label %4235

4235:                                             ; preds = %4231
  %4236 = load i32, ptr %530, align 4
  %4237 = and i32 %4236, 524287
  %4238 = icmp ne i32 %4237, 0
  br label %4239

4239:                                             ; preds = %4235, %4231
  %4240 = phi i1 [ true, %4231 ], [ %4238, %4235 ]
  br label %float64_is_signaling_nan.exit83

float64_is_signaling_nan.exit83:                  ; preds = %float64_is_nan.exit84, %4239
  %4241 = phi i1 [ false, %float64_is_nan.exit84 ], [ %4240, %4239 ]
  %4242 = zext i1 %4241 to i32
  store i32 %4242, ptr %546, align 4
  %4243 = load i64, ptr %544, align 4
  store i64 %4243, ptr %531, align 4
  %4244 = load i32, ptr %531, align 4
  %4245 = shl i32 %4244, 1
  %4246 = icmp ule i32 -2097152, %4245
  br i1 %4246, label %4247, label %float64_is_nan.exit82

4247:                                             ; preds = %float64_is_signaling_nan.exit83
  %4248 = getelementptr inbounds nuw %struct.float64, ptr %531, i32 0, i32 1
  %4249 = load i32, ptr %4248, align 4
  %4250 = icmp ne i32 %4249, 0
  br i1 %4250, label %4255, label %4251

4251:                                             ; preds = %4247
  %4252 = load i32, ptr %531, align 4
  %4253 = and i32 %4252, 1048575
  %4254 = icmp ne i32 %4253, 0
  br label %4255

4255:                                             ; preds = %4251, %4247
  %4256 = phi i1 [ true, %4247 ], [ %4254, %4251 ]
  br label %float64_is_nan.exit82

float64_is_nan.exit82:                            ; preds = %float64_is_signaling_nan.exit83, %4255
  %4257 = phi i1 [ false, %float64_is_signaling_nan.exit83 ], [ %4256, %4255 ]
  %4258 = zext i1 %4257 to i32
  store i32 %4258, ptr %547, align 4
  %4259 = load i64, ptr %544, align 4
  store i64 %4259, ptr %532, align 4
  %4260 = load i32, ptr %532, align 4
  %4261 = lshr i32 %4260, 19
  %4262 = and i32 %4261, 4095
  %4263 = icmp eq i32 %4262, 4094
  br i1 %4263, label %4264, label %float64_is_signaling_nan.exit81

4264:                                             ; preds = %float64_is_nan.exit82
  %4265 = getelementptr inbounds nuw %struct.float64, ptr %532, i32 0, i32 1
  %4266 = load i32, ptr %4265, align 4
  %4267 = icmp ne i32 %4266, 0
  br i1 %4267, label %4272, label %4268

4268:                                             ; preds = %4264
  %4269 = load i32, ptr %532, align 4
  %4270 = and i32 %4269, 524287
  %4271 = icmp ne i32 %4270, 0
  br label %4272

4272:                                             ; preds = %4268, %4264
  %4273 = phi i1 [ true, %4264 ], [ %4271, %4268 ]
  br label %float64_is_signaling_nan.exit81

float64_is_signaling_nan.exit81:                  ; preds = %float64_is_nan.exit82, %4272
  %4274 = phi i1 [ false, %float64_is_nan.exit82 ], [ %4273, %4272 ]
  %4275 = zext i1 %4274 to i32
  store i32 %4275, ptr %548, align 4
  %4276 = load i32, ptr %543, align 4
  %4277 = or i32 %4276, 524288
  store i32 %4277, ptr %543, align 4
  %4278 = load i32, ptr %544, align 4
  %4279 = or i32 %4278, 524288
  store i32 %4279, ptr %544, align 4
  %4280 = load i32, ptr %546, align 4
  %4281 = load i32, ptr %548, align 4
  %4282 = or i32 %4280, %4281
  %4283 = icmp ne i32 %4282, 0
  br i1 %4283, label %4284, label %4288

4284:                                             ; preds = %float64_is_signaling_nan.exit81
  store i32 16, ptr %533, align 4
  %4285 = load i32, ptr %533, align 4
  %4286 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4287 = or i32 %4286, %4285
  store i32 %4287, ptr @movlite_inline_float_exception_flags, align 4
  br label %4288

4288:                                             ; preds = %4284, %float64_is_signaling_nan.exit81
  %4289 = load i32, ptr %546, align 4
  %4290 = icmp ne i32 %4289, 0
  br i1 %4290, label %4291, label %4301

4291:                                             ; preds = %4288
  %4292 = load i32, ptr %548, align 4
  %4293 = icmp ne i32 %4292, 0
  br i1 %4293, label %4294, label %4295

4294:                                             ; preds = %4291
  br label %4314

4295:                                             ; preds = %4291
  %4296 = load i32, ptr %547, align 4
  %4297 = icmp ne i32 %4296, 0
  br i1 %4297, label %4298, label %4299

4298:                                             ; preds = %4295
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %542, ptr align 4 %544, i64 8, i1 false)
  br label %4300

4299:                                             ; preds = %4295
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %542, ptr align 4 %543, i64 8, i1 false)
  br label %4300

4300:                                             ; preds = %4299, %4298
  br label %propagateFloat64NaN.exit78

4301:                                             ; preds = %4288
  %4302 = load i32, ptr %545, align 4
  %4303 = icmp ne i32 %4302, 0
  br i1 %4303, label %4304, label %4373

4304:                                             ; preds = %4301
  %4305 = load i32, ptr %548, align 4
  %4306 = load i32, ptr %547, align 4
  %4307 = icmp ne i32 %4306, 0
  %4308 = xor i1 %4307, true
  %4309 = zext i1 %4308 to i32
  %4310 = or i32 %4305, %4309
  %4311 = icmp ne i32 %4310, 0
  br i1 %4311, label %4312, label %4313

4312:                                             ; preds = %4304
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %542, ptr align 4 %543, i64 8, i1 false)
  br label %propagateFloat64NaN.exit78

4313:                                             ; preds = %4304
  br label %4314

4314:                                             ; preds = %4313, %4294
  %4315 = load i32, ptr %543, align 4
  %4316 = shl i32 %4315, 1
  %4317 = getelementptr inbounds nuw %struct.float64, ptr %543, i32 0, i32 1
  %4318 = load i32, ptr %4317, align 4
  %4319 = load i32, ptr %544, align 4
  %4320 = shl i32 %4319, 1
  %4321 = getelementptr inbounds nuw %struct.float64, ptr %544, i32 0, i32 1
  %4322 = load i32, ptr %4321, align 4
  store i32 %4316, ptr %534, align 4
  store i32 %4318, ptr %535, align 4
  store i32 %4320, ptr %536, align 4
  store i32 %4322, ptr %537, align 4
  %4323 = load i32, ptr %534, align 4
  %4324 = load i32, ptr %536, align 4
  %4325 = icmp ult i32 %4323, %4324
  br i1 %4325, label %lt64.exit80, label %4326

4326:                                             ; preds = %4314
  %4327 = load i32, ptr %534, align 4
  %4328 = load i32, ptr %536, align 4
  %4329 = icmp eq i32 %4327, %4328
  br i1 %4329, label %4330, label %4334

4330:                                             ; preds = %4326
  %4331 = load i32, ptr %535, align 4
  %4332 = load i32, ptr %537, align 4
  %4333 = icmp ult i32 %4331, %4332
  br label %4334

4334:                                             ; preds = %4330, %4326
  %4335 = phi i1 [ false, %4326 ], [ %4333, %4330 ]
  br label %lt64.exit80

lt64.exit80:                                      ; preds = %4314, %4334
  %4336 = phi i1 [ true, %4314 ], [ %4335, %4334 ]
  %4337 = zext i1 %4336 to i32
  %4338 = icmp ne i32 %4337, 0
  br i1 %4338, label %4339, label %4340

4339:                                             ; preds = %lt64.exit80
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %542, ptr align 4 %544, i64 8, i1 false)
  br label %propagateFloat64NaN.exit78

4340:                                             ; preds = %lt64.exit80
  %4341 = load i32, ptr %544, align 4
  %4342 = shl i32 %4341, 1
  %4343 = getelementptr inbounds nuw %struct.float64, ptr %544, i32 0, i32 1
  %4344 = load i32, ptr %4343, align 4
  %4345 = load i32, ptr %543, align 4
  %4346 = shl i32 %4345, 1
  %4347 = getelementptr inbounds nuw %struct.float64, ptr %543, i32 0, i32 1
  %4348 = load i32, ptr %4347, align 4
  store i32 %4342, ptr %538, align 4
  store i32 %4344, ptr %539, align 4
  store i32 %4346, ptr %540, align 4
  store i32 %4348, ptr %541, align 4
  %4349 = load i32, ptr %538, align 4
  %4350 = load i32, ptr %540, align 4
  %4351 = icmp ult i32 %4349, %4350
  br i1 %4351, label %lt64.exit79, label %4352

4352:                                             ; preds = %4340
  %4353 = load i32, ptr %538, align 4
  %4354 = load i32, ptr %540, align 4
  %4355 = icmp eq i32 %4353, %4354
  br i1 %4355, label %4356, label %4360

4356:                                             ; preds = %4352
  %4357 = load i32, ptr %539, align 4
  %4358 = load i32, ptr %541, align 4
  %4359 = icmp ult i32 %4357, %4358
  br label %4360

4360:                                             ; preds = %4356, %4352
  %4361 = phi i1 [ false, %4352 ], [ %4359, %4356 ]
  br label %lt64.exit79

lt64.exit79:                                      ; preds = %4340, %4360
  %4362 = phi i1 [ true, %4340 ], [ %4361, %4360 ]
  %4363 = zext i1 %4362 to i32
  %4364 = icmp ne i32 %4363, 0
  br i1 %4364, label %4365, label %4366

4365:                                             ; preds = %lt64.exit79
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %542, ptr align 4 %543, i64 8, i1 false)
  br label %propagateFloat64NaN.exit78

4366:                                             ; preds = %lt64.exit79
  %4367 = load i32, ptr %543, align 4
  %4368 = load i32, ptr %544, align 4
  %4369 = icmp ult i32 %4367, %4368
  br i1 %4369, label %4370, label %4371

4370:                                             ; preds = %4366
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %542, ptr align 4 %543, i64 8, i1 false)
  br label %4372

4371:                                             ; preds = %4366
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %542, ptr align 4 %544, i64 8, i1 false)
  br label %4372

4372:                                             ; preds = %4371, %4370
  br label %propagateFloat64NaN.exit78

4373:                                             ; preds = %4301
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %542, ptr align 4 %544, i64 8, i1 false)
  br label %propagateFloat64NaN.exit78

propagateFloat64NaN.exit78:                       ; preds = %4300, %4312, %4339, %4365, %4372, %4373
  %4374 = load i64, ptr %542, align 4
  store i64 %4374, ptr %761, align 4
  br label %float64_mul.exit63

4375:                                             ; preds = %4202
  %4376 = load i32, ptr %767, align 4
  %4377 = load i32, ptr %770, align 4
  %4378 = or i32 %4376, %4377
  %4379 = load i32, ptr %771, align 4
  %4380 = or i32 %4378, %4379
  %4381 = icmp eq i32 %4380, 0
  br i1 %4381, label %4382, label %4388

4382:                                             ; preds = %4375
  br label %4383

4383:                                             ; preds = %4382, %4186
  store i32 16, ptr %549, align 4
  %4384 = load i32, ptr %549, align 4
  %4385 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4386 = or i32 %4385, %4384
  store i32 %4386, ptr @movlite_inline_float_exception_flags, align 4
  %4387 = getelementptr inbounds nuw %struct.float64, ptr %778, i32 0, i32 1
  store i32 0, ptr %4387, align 4
  store i32 -524288, ptr %778, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %761, ptr align 4 %778, i64 8, i1 false)
  br label %float64_mul.exit63

4388:                                             ; preds = %4375
  %4389 = load i32, ptr %766, align 4
  store i32 %4389, ptr %551, align 4
  store i32 2047, ptr %552, align 4
  store i32 0, ptr %553, align 4
  store i32 0, ptr %554, align 4
  %4390 = load i32, ptr %554, align 4
  %4391 = getelementptr inbounds nuw %struct.float64, ptr %550, i32 0, i32 1
  store i32 %4390, ptr %4391, align 4
  %4392 = load i32, ptr %551, align 4
  %4393 = shl i32 %4392, 31
  %4394 = load i32, ptr %552, align 4
  %4395 = shl i32 %4394, 20
  %4396 = add i32 %4393, %4395
  %4397 = load i32, ptr %553, align 4
  %4398 = add i32 %4396, %4397
  store i32 %4398, ptr %550, align 4
  %4399 = load i64, ptr %550, align 4
  store i64 %4399, ptr %761, align 4
  br label %float64_mul.exit63

4400:                                             ; preds = %4199
  %4401 = load i32, ptr %767, align 4
  %4402 = icmp eq i32 %4401, 0
  br i1 %4402, label %4403, label %4529

4403:                                             ; preds = %4400
  %4404 = load i32, ptr %770, align 4
  %4405 = load i32, ptr %771, align 4
  %4406 = or i32 %4404, %4405
  %4407 = icmp eq i32 %4406, 0
  br i1 %4407, label %4408, label %4420

4408:                                             ; preds = %4403
  %4409 = load i32, ptr %766, align 4
  store i32 %4409, ptr %556, align 4
  store i32 0, ptr %557, align 4
  store i32 0, ptr %558, align 4
  store i32 0, ptr %559, align 4
  %4410 = load i32, ptr %559, align 4
  %4411 = getelementptr inbounds nuw %struct.float64, ptr %555, i32 0, i32 1
  store i32 %4410, ptr %4411, align 4
  %4412 = load i32, ptr %556, align 4
  %4413 = shl i32 %4412, 31
  %4414 = load i32, ptr %557, align 4
  %4415 = shl i32 %4414, 20
  %4416 = add i32 %4413, %4415
  %4417 = load i32, ptr %558, align 4
  %4418 = add i32 %4416, %4417
  store i32 %4418, ptr %555, align 4
  %4419 = load i64, ptr %555, align 4
  store i64 %4419, ptr %761, align 4
  br label %float64_mul.exit63

4420:                                             ; preds = %4403
  %4421 = load i32, ptr %770, align 4
  %4422 = load i32, ptr %771, align 4
  store i32 %4421, ptr %569, align 4
  store i32 %4422, ptr %570, align 4
  store ptr %767, ptr %571, align 8
  store ptr %770, ptr %572, align 8
  store ptr %771, ptr %573, align 8
  %4423 = load i32, ptr %569, align 4
  %4424 = icmp eq i32 %4423, 0
  br i1 %4424, label %4425, label %4475

4425:                                             ; preds = %4420
  %4426 = load i32, ptr %570, align 4
  store i32 %4426, ptr %560, align 4
  store i32 0, ptr %561, align 4
  %4427 = load i32, ptr %560, align 4
  %4428 = icmp ult i32 %4427, 65536
  br i1 %4428, label %4429, label %4434

4429:                                             ; preds = %4425
  %4430 = load i32, ptr %561, align 4
  %4431 = add nsw i32 %4430, 16
  store i32 %4431, ptr %561, align 4
  %4432 = load i32, ptr %560, align 4
  %4433 = shl i32 %4432, 16
  store i32 %4433, ptr %560, align 4
  br label %4434

4434:                                             ; preds = %4429, %4425
  %4435 = load i32, ptr %560, align 4
  %4436 = icmp ult i32 %4435, 16777216
  br i1 %4436, label %4437, label %countLeadingZeros32.exit77

4437:                                             ; preds = %4434
  %4438 = load i32, ptr %561, align 4
  %4439 = add nsw i32 %4438, 8
  store i32 %4439, ptr %561, align 4
  %4440 = load i32, ptr %560, align 4
  %4441 = shl i32 %4440, 8
  store i32 %4441, ptr %560, align 4
  br label %countLeadingZeros32.exit77

countLeadingZeros32.exit77:                       ; preds = %4434, %4437
  %4442 = load i32, ptr %560, align 4
  %4443 = lshr i32 %4442, 24
  %4444 = zext i32 %4443 to i64
  %4445 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4444
  %4446 = load i32, ptr %4445, align 4
  %4447 = load i32, ptr %561, align 4
  %4448 = add nsw i32 %4447, %4446
  store i32 %4448, ptr %561, align 4
  %4449 = load i32, ptr %561, align 4
  %4450 = sub nsw i32 %4449, 11
  store i32 %4450, ptr %574, align 4
  %4451 = load i32, ptr %574, align 4
  %4452 = icmp slt i32 %4451, 0
  br i1 %4452, label %4453, label %4464

4453:                                             ; preds = %countLeadingZeros32.exit77
  %4454 = load i32, ptr %570, align 4
  %4455 = load i32, ptr %574, align 4
  %4456 = sub nsw i32 0, %4455
  %4457 = lshr i32 %4454, %4456
  %4458 = load ptr, ptr %572, align 8
  store i32 %4457, ptr %4458, align 4
  %4459 = load i32, ptr %570, align 4
  %4460 = load i32, ptr %574, align 4
  %4461 = and i32 %4460, 31
  %4462 = shl i32 %4459, %4461
  %4463 = load ptr, ptr %573, align 8
  store i32 %4462, ptr %4463, align 4
  br label %4470

4464:                                             ; preds = %countLeadingZeros32.exit77
  %4465 = load i32, ptr %570, align 4
  %4466 = load i32, ptr %574, align 4
  %4467 = shl i32 %4465, %4466
  %4468 = load ptr, ptr %572, align 8
  store i32 %4467, ptr %4468, align 4
  %4469 = load ptr, ptr %573, align 8
  store i32 0, ptr %4469, align 4
  br label %4470

4470:                                             ; preds = %4464, %4453
  %4471 = load i32, ptr %574, align 4
  %4472 = sub nsw i32 0, %4471
  %4473 = sub nsw i32 %4472, 31
  %4474 = load ptr, ptr %571, align 8
  store i32 %4473, ptr %4474, align 4
  br label %normalizeFloat64Subnormal.exit74

4475:                                             ; preds = %4420
  %4476 = load i32, ptr %569, align 4
  store i32 %4476, ptr %562, align 4
  store i32 0, ptr %563, align 4
  %4477 = load i32, ptr %562, align 4
  %4478 = icmp ult i32 %4477, 65536
  br i1 %4478, label %4479, label %4484

4479:                                             ; preds = %4475
  %4480 = load i32, ptr %563, align 4
  %4481 = add nsw i32 %4480, 16
  store i32 %4481, ptr %563, align 4
  %4482 = load i32, ptr %562, align 4
  %4483 = shl i32 %4482, 16
  store i32 %4483, ptr %562, align 4
  br label %4484

4484:                                             ; preds = %4479, %4475
  %4485 = load i32, ptr %562, align 4
  %4486 = icmp ult i32 %4485, 16777216
  br i1 %4486, label %4487, label %countLeadingZeros32.exit76

4487:                                             ; preds = %4484
  %4488 = load i32, ptr %563, align 4
  %4489 = add nsw i32 %4488, 8
  store i32 %4489, ptr %563, align 4
  %4490 = load i32, ptr %562, align 4
  %4491 = shl i32 %4490, 8
  store i32 %4491, ptr %562, align 4
  br label %countLeadingZeros32.exit76

countLeadingZeros32.exit76:                       ; preds = %4484, %4487
  %4492 = load i32, ptr %562, align 4
  %4493 = lshr i32 %4492, 24
  %4494 = zext i32 %4493 to i64
  %4495 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4494
  %4496 = load i32, ptr %4495, align 4
  %4497 = load i32, ptr %563, align 4
  %4498 = add nsw i32 %4497, %4496
  store i32 %4498, ptr %563, align 4
  %4499 = load i32, ptr %563, align 4
  %4500 = sub nsw i32 %4499, 11
  store i32 %4500, ptr %574, align 4
  %4501 = load i32, ptr %569, align 4
  %4502 = load i32, ptr %570, align 4
  %4503 = load i32, ptr %574, align 4
  %4504 = load ptr, ptr %572, align 8
  %4505 = load ptr, ptr %573, align 8
  store i32 %4501, ptr %564, align 4
  store i32 %4502, ptr %565, align 4
  store i32 %4503, ptr %566, align 4
  store ptr %4504, ptr %567, align 8
  store ptr %4505, ptr %568, align 8
  %4506 = load i32, ptr %565, align 4
  %4507 = load i32, ptr %566, align 4
  %4508 = shl i32 %4506, %4507
  %4509 = load ptr, ptr %568, align 8
  store i32 %4508, ptr %4509, align 4
  %4510 = load i32, ptr %566, align 4
  %4511 = icmp eq i32 %4510, 0
  br i1 %4511, label %4512, label %4514

4512:                                             ; preds = %countLeadingZeros32.exit76
  %4513 = load i32, ptr %564, align 4
  br label %shortShift64Left.exit75

4514:                                             ; preds = %countLeadingZeros32.exit76
  %4515 = load i32, ptr %564, align 4
  %4516 = load i32, ptr %566, align 4
  %4517 = shl i32 %4515, %4516
  %4518 = load i32, ptr %565, align 4
  %4519 = load i32, ptr %566, align 4
  %4520 = sub nsw i32 0, %4519
  %4521 = and i32 %4520, 31
  %4522 = lshr i32 %4518, %4521
  %4523 = or i32 %4517, %4522
  br label %shortShift64Left.exit75

shortShift64Left.exit75:                          ; preds = %4512, %4514
  %4524 = phi i32 [ %4513, %4512 ], [ %4523, %4514 ]
  %4525 = load ptr, ptr %567, align 8
  store i32 %4524, ptr %4525, align 4
  %4526 = load i32, ptr %574, align 4
  %4527 = sub nsw i32 1, %4526
  %4528 = load ptr, ptr %571, align 8
  store i32 %4527, ptr %4528, align 4
  br label %normalizeFloat64Subnormal.exit74

normalizeFloat64Subnormal.exit74:                 ; preds = %4470, %shortShift64Left.exit75
  br label %4529

4529:                                             ; preds = %normalizeFloat64Subnormal.exit74, %4400
  %4530 = load i32, ptr %768, align 4
  %4531 = icmp eq i32 %4530, 0
  br i1 %4531, label %4532, label %4658

4532:                                             ; preds = %4529
  %4533 = load i32, ptr %772, align 4
  %4534 = load i32, ptr %773, align 4
  %4535 = or i32 %4533, %4534
  %4536 = icmp eq i32 %4535, 0
  br i1 %4536, label %4537, label %4549

4537:                                             ; preds = %4532
  %4538 = load i32, ptr %766, align 4
  store i32 %4538, ptr %576, align 4
  store i32 0, ptr %577, align 4
  store i32 0, ptr %578, align 4
  store i32 0, ptr %579, align 4
  %4539 = load i32, ptr %579, align 4
  %4540 = getelementptr inbounds nuw %struct.float64, ptr %575, i32 0, i32 1
  store i32 %4539, ptr %4540, align 4
  %4541 = load i32, ptr %576, align 4
  %4542 = shl i32 %4541, 31
  %4543 = load i32, ptr %577, align 4
  %4544 = shl i32 %4543, 20
  %4545 = add i32 %4542, %4544
  %4546 = load i32, ptr %578, align 4
  %4547 = add i32 %4545, %4546
  store i32 %4547, ptr %575, align 4
  %4548 = load i64, ptr %575, align 4
  store i64 %4548, ptr %761, align 4
  br label %float64_mul.exit63

4549:                                             ; preds = %4532
  %4550 = load i32, ptr %772, align 4
  %4551 = load i32, ptr %773, align 4
  store i32 %4550, ptr %589, align 4
  store i32 %4551, ptr %590, align 4
  store ptr %768, ptr %591, align 8
  store ptr %772, ptr %592, align 8
  store ptr %773, ptr %593, align 8
  %4552 = load i32, ptr %589, align 4
  %4553 = icmp eq i32 %4552, 0
  br i1 %4553, label %4554, label %4604

4554:                                             ; preds = %4549
  %4555 = load i32, ptr %590, align 4
  store i32 %4555, ptr %580, align 4
  store i32 0, ptr %581, align 4
  %4556 = load i32, ptr %580, align 4
  %4557 = icmp ult i32 %4556, 65536
  br i1 %4557, label %4558, label %4563

4558:                                             ; preds = %4554
  %4559 = load i32, ptr %581, align 4
  %4560 = add nsw i32 %4559, 16
  store i32 %4560, ptr %581, align 4
  %4561 = load i32, ptr %580, align 4
  %4562 = shl i32 %4561, 16
  store i32 %4562, ptr %580, align 4
  br label %4563

4563:                                             ; preds = %4558, %4554
  %4564 = load i32, ptr %580, align 4
  %4565 = icmp ult i32 %4564, 16777216
  br i1 %4565, label %4566, label %countLeadingZeros32.exit73

4566:                                             ; preds = %4563
  %4567 = load i32, ptr %581, align 4
  %4568 = add nsw i32 %4567, 8
  store i32 %4568, ptr %581, align 4
  %4569 = load i32, ptr %580, align 4
  %4570 = shl i32 %4569, 8
  store i32 %4570, ptr %580, align 4
  br label %countLeadingZeros32.exit73

countLeadingZeros32.exit73:                       ; preds = %4563, %4566
  %4571 = load i32, ptr %580, align 4
  %4572 = lshr i32 %4571, 24
  %4573 = zext i32 %4572 to i64
  %4574 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4573
  %4575 = load i32, ptr %4574, align 4
  %4576 = load i32, ptr %581, align 4
  %4577 = add nsw i32 %4576, %4575
  store i32 %4577, ptr %581, align 4
  %4578 = load i32, ptr %581, align 4
  %4579 = sub nsw i32 %4578, 11
  store i32 %4579, ptr %594, align 4
  %4580 = load i32, ptr %594, align 4
  %4581 = icmp slt i32 %4580, 0
  br i1 %4581, label %4582, label %4593

4582:                                             ; preds = %countLeadingZeros32.exit73
  %4583 = load i32, ptr %590, align 4
  %4584 = load i32, ptr %594, align 4
  %4585 = sub nsw i32 0, %4584
  %4586 = lshr i32 %4583, %4585
  %4587 = load ptr, ptr %592, align 8
  store i32 %4586, ptr %4587, align 4
  %4588 = load i32, ptr %590, align 4
  %4589 = load i32, ptr %594, align 4
  %4590 = and i32 %4589, 31
  %4591 = shl i32 %4588, %4590
  %4592 = load ptr, ptr %593, align 8
  store i32 %4591, ptr %4592, align 4
  br label %4599

4593:                                             ; preds = %countLeadingZeros32.exit73
  %4594 = load i32, ptr %590, align 4
  %4595 = load i32, ptr %594, align 4
  %4596 = shl i32 %4594, %4595
  %4597 = load ptr, ptr %592, align 8
  store i32 %4596, ptr %4597, align 4
  %4598 = load ptr, ptr %593, align 8
  store i32 0, ptr %4598, align 4
  br label %4599

4599:                                             ; preds = %4593, %4582
  %4600 = load i32, ptr %594, align 4
  %4601 = sub nsw i32 0, %4600
  %4602 = sub nsw i32 %4601, 31
  %4603 = load ptr, ptr %591, align 8
  store i32 %4602, ptr %4603, align 4
  br label %normalizeFloat64Subnormal.exit70

4604:                                             ; preds = %4549
  %4605 = load i32, ptr %589, align 4
  store i32 %4605, ptr %582, align 4
  store i32 0, ptr %583, align 4
  %4606 = load i32, ptr %582, align 4
  %4607 = icmp ult i32 %4606, 65536
  br i1 %4607, label %4608, label %4613

4608:                                             ; preds = %4604
  %4609 = load i32, ptr %583, align 4
  %4610 = add nsw i32 %4609, 16
  store i32 %4610, ptr %583, align 4
  %4611 = load i32, ptr %582, align 4
  %4612 = shl i32 %4611, 16
  store i32 %4612, ptr %582, align 4
  br label %4613

4613:                                             ; preds = %4608, %4604
  %4614 = load i32, ptr %582, align 4
  %4615 = icmp ult i32 %4614, 16777216
  br i1 %4615, label %4616, label %countLeadingZeros32.exit72

4616:                                             ; preds = %4613
  %4617 = load i32, ptr %583, align 4
  %4618 = add nsw i32 %4617, 8
  store i32 %4618, ptr %583, align 4
  %4619 = load i32, ptr %582, align 4
  %4620 = shl i32 %4619, 8
  store i32 %4620, ptr %582, align 4
  br label %countLeadingZeros32.exit72

countLeadingZeros32.exit72:                       ; preds = %4613, %4616
  %4621 = load i32, ptr %582, align 4
  %4622 = lshr i32 %4621, 24
  %4623 = zext i32 %4622 to i64
  %4624 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4623
  %4625 = load i32, ptr %4624, align 4
  %4626 = load i32, ptr %583, align 4
  %4627 = add nsw i32 %4626, %4625
  store i32 %4627, ptr %583, align 4
  %4628 = load i32, ptr %583, align 4
  %4629 = sub nsw i32 %4628, 11
  store i32 %4629, ptr %594, align 4
  %4630 = load i32, ptr %589, align 4
  %4631 = load i32, ptr %590, align 4
  %4632 = load i32, ptr %594, align 4
  %4633 = load ptr, ptr %592, align 8
  %4634 = load ptr, ptr %593, align 8
  store i32 %4630, ptr %584, align 4
  store i32 %4631, ptr %585, align 4
  store i32 %4632, ptr %586, align 4
  store ptr %4633, ptr %587, align 8
  store ptr %4634, ptr %588, align 8
  %4635 = load i32, ptr %585, align 4
  %4636 = load i32, ptr %586, align 4
  %4637 = shl i32 %4635, %4636
  %4638 = load ptr, ptr %588, align 8
  store i32 %4637, ptr %4638, align 4
  %4639 = load i32, ptr %586, align 4
  %4640 = icmp eq i32 %4639, 0
  br i1 %4640, label %4641, label %4643

4641:                                             ; preds = %countLeadingZeros32.exit72
  %4642 = load i32, ptr %584, align 4
  br label %shortShift64Left.exit71

4643:                                             ; preds = %countLeadingZeros32.exit72
  %4644 = load i32, ptr %584, align 4
  %4645 = load i32, ptr %586, align 4
  %4646 = shl i32 %4644, %4645
  %4647 = load i32, ptr %585, align 4
  %4648 = load i32, ptr %586, align 4
  %4649 = sub nsw i32 0, %4648
  %4650 = and i32 %4649, 31
  %4651 = lshr i32 %4647, %4650
  %4652 = or i32 %4646, %4651
  br label %shortShift64Left.exit71

shortShift64Left.exit71:                          ; preds = %4641, %4643
  %4653 = phi i32 [ %4642, %4641 ], [ %4652, %4643 ]
  %4654 = load ptr, ptr %587, align 8
  store i32 %4653, ptr %4654, align 4
  %4655 = load i32, ptr %594, align 4
  %4656 = sub nsw i32 1, %4655
  %4657 = load ptr, ptr %591, align 8
  store i32 %4656, ptr %4657, align 4
  br label %normalizeFloat64Subnormal.exit70

normalizeFloat64Subnormal.exit70:                 ; preds = %4599, %shortShift64Left.exit71
  br label %4658

4658:                                             ; preds = %normalizeFloat64Subnormal.exit70, %4529
  %4659 = load i32, ptr %767, align 4
  %4660 = load i32, ptr %768, align 4
  %4661 = add nsw i32 %4659, %4660
  %4662 = sub nsw i32 %4661, 1024
  store i32 %4662, ptr %769, align 4
  %4663 = load i32, ptr %770, align 4
  %4664 = or i32 %4663, 1048576
  store i32 %4664, ptr %770, align 4
  %4665 = load i32, ptr %772, align 4
  %4666 = load i32, ptr %773, align 4
  store i32 %4665, ptr %595, align 4
  store i32 %4666, ptr %596, align 4
  store i32 12, ptr %597, align 4
  store ptr %772, ptr %598, align 8
  store ptr %773, ptr %599, align 8
  %4667 = load i32, ptr %596, align 4
  %4668 = load i32, ptr %597, align 4
  %4669 = shl i32 %4667, %4668
  %4670 = load ptr, ptr %599, align 8
  store i32 %4669, ptr %4670, align 4
  %4671 = load i32, ptr %597, align 4
  %4672 = icmp eq i32 %4671, 0
  br i1 %4672, label %4673, label %4675

4673:                                             ; preds = %4658
  %4674 = load i32, ptr %595, align 4
  br label %shortShift64Left.exit69

4675:                                             ; preds = %4658
  %4676 = load i32, ptr %595, align 4
  %4677 = load i32, ptr %597, align 4
  %4678 = shl i32 %4676, %4677
  %4679 = load i32, ptr %596, align 4
  %4680 = load i32, ptr %597, align 4
  %4681 = sub nsw i32 0, %4680
  %4682 = and i32 %4681, 31
  %4683 = lshr i32 %4679, %4682
  %4684 = or i32 %4678, %4683
  br label %shortShift64Left.exit69

shortShift64Left.exit69:                          ; preds = %4673, %4675
  %4685 = phi i32 [ %4674, %4673 ], [ %4684, %4675 ]
  %4686 = load ptr, ptr %598, align 8
  store i32 %4685, ptr %4686, align 4
  %4687 = load i32, ptr %770, align 4
  %4688 = load i32, ptr %771, align 4
  %4689 = load i32, ptr %772, align 4
  %4690 = load i32, ptr %773, align 4
  store i32 %4687, ptr %676, align 4
  store i32 %4688, ptr %677, align 4
  store i32 %4689, ptr %678, align 4
  store i32 %4690, ptr %679, align 4
  store ptr %774, ptr %680, align 8
  store ptr %775, ptr %681, align 8
  store ptr %776, ptr %682, align 8
  store ptr %777, ptr %683, align 8
  %4691 = load i32, ptr %677, align 4
  %4692 = load i32, ptr %679, align 4
  store i32 %4691, ptr %600, align 4
  store i32 %4692, ptr %601, align 4
  store ptr %686, ptr %602, align 8
  store ptr %687, ptr %603, align 8
  %4693 = load i32, ptr %600, align 4
  %4694 = trunc i32 %4693 to i16
  store i16 %4694, ptr %605, align 2
  %4695 = load i32, ptr %600, align 4
  %4696 = lshr i32 %4695, 16
  %4697 = trunc i32 %4696 to i16
  store i16 %4697, ptr %604, align 2
  %4698 = load i32, ptr %601, align 4
  %4699 = trunc i32 %4698 to i16
  store i16 %4699, ptr %607, align 2
  %4700 = load i32, ptr %601, align 4
  %4701 = lshr i32 %4700, 16
  %4702 = trunc i32 %4701 to i16
  store i16 %4702, ptr %606, align 2
  %4703 = load i16, ptr %605, align 2
  %4704 = zext i16 %4703 to i32
  %4705 = load i16, ptr %607, align 2
  %4706 = zext i16 %4705 to i32
  %4707 = mul i32 %4704, %4706
  store i32 %4707, ptr %611, align 4
  %4708 = load i16, ptr %605, align 2
  %4709 = zext i16 %4708 to i32
  %4710 = load i16, ptr %606, align 2
  %4711 = zext i16 %4710 to i32
  %4712 = mul i32 %4709, %4711
  store i32 %4712, ptr %609, align 4
  %4713 = load i16, ptr %604, align 2
  %4714 = zext i16 %4713 to i32
  %4715 = load i16, ptr %607, align 2
  %4716 = zext i16 %4715 to i32
  %4717 = mul i32 %4714, %4716
  store i32 %4717, ptr %610, align 4
  %4718 = load i16, ptr %604, align 2
  %4719 = zext i16 %4718 to i32
  %4720 = load i16, ptr %606, align 2
  %4721 = zext i16 %4720 to i32
  %4722 = mul i32 %4719, %4721
  store i32 %4722, ptr %608, align 4
  %4723 = load i32, ptr %610, align 4
  %4724 = load i32, ptr %609, align 4
  %4725 = add i32 %4724, %4723
  store i32 %4725, ptr %609, align 4
  %4726 = load i32, ptr %609, align 4
  %4727 = load i32, ptr %610, align 4
  %4728 = icmp ult i32 %4726, %4727
  %4729 = zext i1 %4728 to i32
  %4730 = shl i32 %4729, 16
  %4731 = load i32, ptr %609, align 4
  %4732 = lshr i32 %4731, 16
  %4733 = add i32 %4730, %4732
  %4734 = load i32, ptr %608, align 4
  %4735 = add i32 %4734, %4733
  store i32 %4735, ptr %608, align 4
  %4736 = load i32, ptr %609, align 4
  %4737 = shl i32 %4736, 16
  store i32 %4737, ptr %609, align 4
  %4738 = load i32, ptr %609, align 4
  %4739 = load i32, ptr %611, align 4
  %4740 = add i32 %4739, %4738
  store i32 %4740, ptr %611, align 4
  %4741 = load i32, ptr %611, align 4
  %4742 = load i32, ptr %609, align 4
  %4743 = icmp ult i32 %4741, %4742
  %4744 = zext i1 %4743 to i32
  %4745 = load i32, ptr %608, align 4
  %4746 = add i32 %4745, %4744
  store i32 %4746, ptr %608, align 4
  %4747 = load i32, ptr %611, align 4
  %4748 = load ptr, ptr %603, align 8
  store i32 %4747, ptr %4748, align 4
  %4749 = load i32, ptr %608, align 4
  %4750 = load ptr, ptr %602, align 8
  store i32 %4749, ptr %4750, align 4
  %4751 = load i32, ptr %677, align 4
  %4752 = load i32, ptr %678, align 4
  store i32 %4751, ptr %612, align 4
  store i32 %4752, ptr %613, align 4
  store ptr %685, ptr %614, align 8
  store ptr %689, ptr %615, align 8
  %4753 = load i32, ptr %612, align 4
  %4754 = trunc i32 %4753 to i16
  store i16 %4754, ptr %617, align 2
  %4755 = load i32, ptr %612, align 4
  %4756 = lshr i32 %4755, 16
  %4757 = trunc i32 %4756 to i16
  store i16 %4757, ptr %616, align 2
  %4758 = load i32, ptr %613, align 4
  %4759 = trunc i32 %4758 to i16
  store i16 %4759, ptr %619, align 2
  %4760 = load i32, ptr %613, align 4
  %4761 = lshr i32 %4760, 16
  %4762 = trunc i32 %4761 to i16
  store i16 %4762, ptr %618, align 2
  %4763 = load i16, ptr %617, align 2
  %4764 = zext i16 %4763 to i32
  %4765 = load i16, ptr %619, align 2
  %4766 = zext i16 %4765 to i32
  %4767 = mul i32 %4764, %4766
  store i32 %4767, ptr %623, align 4
  %4768 = load i16, ptr %617, align 2
  %4769 = zext i16 %4768 to i32
  %4770 = load i16, ptr %618, align 2
  %4771 = zext i16 %4770 to i32
  %4772 = mul i32 %4769, %4771
  store i32 %4772, ptr %621, align 4
  %4773 = load i16, ptr %616, align 2
  %4774 = zext i16 %4773 to i32
  %4775 = load i16, ptr %619, align 2
  %4776 = zext i16 %4775 to i32
  %4777 = mul i32 %4774, %4776
  store i32 %4777, ptr %622, align 4
  %4778 = load i16, ptr %616, align 2
  %4779 = zext i16 %4778 to i32
  %4780 = load i16, ptr %618, align 2
  %4781 = zext i16 %4780 to i32
  %4782 = mul i32 %4779, %4781
  store i32 %4782, ptr %620, align 4
  %4783 = load i32, ptr %622, align 4
  %4784 = load i32, ptr %621, align 4
  %4785 = add i32 %4784, %4783
  store i32 %4785, ptr %621, align 4
  %4786 = load i32, ptr %621, align 4
  %4787 = load i32, ptr %622, align 4
  %4788 = icmp ult i32 %4786, %4787
  %4789 = zext i1 %4788 to i32
  %4790 = shl i32 %4789, 16
  %4791 = load i32, ptr %621, align 4
  %4792 = lshr i32 %4791, 16
  %4793 = add i32 %4790, %4792
  %4794 = load i32, ptr %620, align 4
  %4795 = add i32 %4794, %4793
  store i32 %4795, ptr %620, align 4
  %4796 = load i32, ptr %621, align 4
  %4797 = shl i32 %4796, 16
  store i32 %4797, ptr %621, align 4
  %4798 = load i32, ptr %621, align 4
  %4799 = load i32, ptr %623, align 4
  %4800 = add i32 %4799, %4798
  store i32 %4800, ptr %623, align 4
  %4801 = load i32, ptr %623, align 4
  %4802 = load i32, ptr %621, align 4
  %4803 = icmp ult i32 %4801, %4802
  %4804 = zext i1 %4803 to i32
  %4805 = load i32, ptr %620, align 4
  %4806 = add i32 %4805, %4804
  store i32 %4806, ptr %620, align 4
  %4807 = load i32, ptr %623, align 4
  %4808 = load ptr, ptr %615, align 8
  store i32 %4807, ptr %4808, align 4
  %4809 = load i32, ptr %620, align 4
  %4810 = load ptr, ptr %614, align 8
  store i32 %4809, ptr %4810, align 4
  %4811 = load i32, ptr %685, align 4
  %4812 = load i32, ptr %689, align 4
  %4813 = load i32, ptr %686, align 4
  store i32 %4811, ptr %624, align 4
  store i32 %4812, ptr %625, align 4
  store i32 0, ptr %626, align 4
  store i32 %4813, ptr %627, align 4
  store ptr %685, ptr %628, align 8
  store ptr %686, ptr %629, align 8
  %4814 = load i32, ptr %625, align 4
  %4815 = load i32, ptr %627, align 4
  %4816 = add i32 %4814, %4815
  store i32 %4816, ptr %630, align 4
  %4817 = load i32, ptr %630, align 4
  %4818 = load ptr, ptr %629, align 8
  store i32 %4817, ptr %4818, align 4
  %4819 = load i32, ptr %624, align 4
  %4820 = load i32, ptr %626, align 4
  %4821 = add i32 %4819, %4820
  %4822 = load i32, ptr %630, align 4
  %4823 = load i32, ptr %625, align 4
  %4824 = icmp ult i32 %4822, %4823
  %4825 = zext i1 %4824 to i32
  %4826 = add i32 %4821, %4825
  %4827 = load ptr, ptr %628, align 8
  store i32 %4826, ptr %4827, align 4
  %4828 = load i32, ptr %676, align 4
  %4829 = load i32, ptr %678, align 4
  store i32 %4828, ptr %631, align 4
  store i32 %4829, ptr %632, align 4
  store ptr %684, ptr %633, align 8
  store ptr %688, ptr %634, align 8
  %4830 = load i32, ptr %631, align 4
  %4831 = trunc i32 %4830 to i16
  store i16 %4831, ptr %636, align 2
  %4832 = load i32, ptr %631, align 4
  %4833 = lshr i32 %4832, 16
  %4834 = trunc i32 %4833 to i16
  store i16 %4834, ptr %635, align 2
  %4835 = load i32, ptr %632, align 4
  %4836 = trunc i32 %4835 to i16
  store i16 %4836, ptr %638, align 2
  %4837 = load i32, ptr %632, align 4
  %4838 = lshr i32 %4837, 16
  %4839 = trunc i32 %4838 to i16
  store i16 %4839, ptr %637, align 2
  %4840 = load i16, ptr %636, align 2
  %4841 = zext i16 %4840 to i32
  %4842 = load i16, ptr %638, align 2
  %4843 = zext i16 %4842 to i32
  %4844 = mul i32 %4841, %4843
  store i32 %4844, ptr %642, align 4
  %4845 = load i16, ptr %636, align 2
  %4846 = zext i16 %4845 to i32
  %4847 = load i16, ptr %637, align 2
  %4848 = zext i16 %4847 to i32
  %4849 = mul i32 %4846, %4848
  store i32 %4849, ptr %640, align 4
  %4850 = load i16, ptr %635, align 2
  %4851 = zext i16 %4850 to i32
  %4852 = load i16, ptr %638, align 2
  %4853 = zext i16 %4852 to i32
  %4854 = mul i32 %4851, %4853
  store i32 %4854, ptr %641, align 4
  %4855 = load i16, ptr %635, align 2
  %4856 = zext i16 %4855 to i32
  %4857 = load i16, ptr %637, align 2
  %4858 = zext i16 %4857 to i32
  %4859 = mul i32 %4856, %4858
  store i32 %4859, ptr %639, align 4
  %4860 = load i32, ptr %641, align 4
  %4861 = load i32, ptr %640, align 4
  %4862 = add i32 %4861, %4860
  store i32 %4862, ptr %640, align 4
  %4863 = load i32, ptr %640, align 4
  %4864 = load i32, ptr %641, align 4
  %4865 = icmp ult i32 %4863, %4864
  %4866 = zext i1 %4865 to i32
  %4867 = shl i32 %4866, 16
  %4868 = load i32, ptr %640, align 4
  %4869 = lshr i32 %4868, 16
  %4870 = add i32 %4867, %4869
  %4871 = load i32, ptr %639, align 4
  %4872 = add i32 %4871, %4870
  store i32 %4872, ptr %639, align 4
  %4873 = load i32, ptr %640, align 4
  %4874 = shl i32 %4873, 16
  store i32 %4874, ptr %640, align 4
  %4875 = load i32, ptr %640, align 4
  %4876 = load i32, ptr %642, align 4
  %4877 = add i32 %4876, %4875
  store i32 %4877, ptr %642, align 4
  %4878 = load i32, ptr %642, align 4
  %4879 = load i32, ptr %640, align 4
  %4880 = icmp ult i32 %4878, %4879
  %4881 = zext i1 %4880 to i32
  %4882 = load i32, ptr %639, align 4
  %4883 = add i32 %4882, %4881
  store i32 %4883, ptr %639, align 4
  %4884 = load i32, ptr %642, align 4
  %4885 = load ptr, ptr %634, align 8
  store i32 %4884, ptr %4885, align 4
  %4886 = load i32, ptr %639, align 4
  %4887 = load ptr, ptr %633, align 8
  store i32 %4886, ptr %4887, align 4
  %4888 = load i32, ptr %684, align 4
  %4889 = load i32, ptr %688, align 4
  %4890 = load i32, ptr %685, align 4
  store i32 %4888, ptr %643, align 4
  store i32 %4889, ptr %644, align 4
  store i32 0, ptr %645, align 4
  store i32 %4890, ptr %646, align 4
  store ptr %684, ptr %647, align 8
  store ptr %685, ptr %648, align 8
  %4891 = load i32, ptr %644, align 4
  %4892 = load i32, ptr %646, align 4
  %4893 = add i32 %4891, %4892
  store i32 %4893, ptr %649, align 4
  %4894 = load i32, ptr %649, align 4
  %4895 = load ptr, ptr %648, align 8
  store i32 %4894, ptr %4895, align 4
  %4896 = load i32, ptr %643, align 4
  %4897 = load i32, ptr %645, align 4
  %4898 = add i32 %4896, %4897
  %4899 = load i32, ptr %649, align 4
  %4900 = load i32, ptr %644, align 4
  %4901 = icmp ult i32 %4899, %4900
  %4902 = zext i1 %4901 to i32
  %4903 = add i32 %4898, %4902
  %4904 = load ptr, ptr %647, align 8
  store i32 %4903, ptr %4904, align 4
  %4905 = load i32, ptr %676, align 4
  %4906 = load i32, ptr %679, align 4
  store i32 %4905, ptr %650, align 4
  store i32 %4906, ptr %651, align 4
  store ptr %688, ptr %652, align 8
  store ptr %689, ptr %653, align 8
  %4907 = load i32, ptr %650, align 4
  %4908 = trunc i32 %4907 to i16
  store i16 %4908, ptr %655, align 2
  %4909 = load i32, ptr %650, align 4
  %4910 = lshr i32 %4909, 16
  %4911 = trunc i32 %4910 to i16
  store i16 %4911, ptr %654, align 2
  %4912 = load i32, ptr %651, align 4
  %4913 = trunc i32 %4912 to i16
  store i16 %4913, ptr %657, align 2
  %4914 = load i32, ptr %651, align 4
  %4915 = lshr i32 %4914, 16
  %4916 = trunc i32 %4915 to i16
  store i16 %4916, ptr %656, align 2
  %4917 = load i16, ptr %655, align 2
  %4918 = zext i16 %4917 to i32
  %4919 = load i16, ptr %657, align 2
  %4920 = zext i16 %4919 to i32
  %4921 = mul i32 %4918, %4920
  store i32 %4921, ptr %661, align 4
  %4922 = load i16, ptr %655, align 2
  %4923 = zext i16 %4922 to i32
  %4924 = load i16, ptr %656, align 2
  %4925 = zext i16 %4924 to i32
  %4926 = mul i32 %4923, %4925
  store i32 %4926, ptr %659, align 4
  %4927 = load i16, ptr %654, align 2
  %4928 = zext i16 %4927 to i32
  %4929 = load i16, ptr %657, align 2
  %4930 = zext i16 %4929 to i32
  %4931 = mul i32 %4928, %4930
  store i32 %4931, ptr %660, align 4
  %4932 = load i16, ptr %654, align 2
  %4933 = zext i16 %4932 to i32
  %4934 = load i16, ptr %656, align 2
  %4935 = zext i16 %4934 to i32
  %4936 = mul i32 %4933, %4935
  store i32 %4936, ptr %658, align 4
  %4937 = load i32, ptr %660, align 4
  %4938 = load i32, ptr %659, align 4
  %4939 = add i32 %4938, %4937
  store i32 %4939, ptr %659, align 4
  %4940 = load i32, ptr %659, align 4
  %4941 = load i32, ptr %660, align 4
  %4942 = icmp ult i32 %4940, %4941
  %4943 = zext i1 %4942 to i32
  %4944 = shl i32 %4943, 16
  %4945 = load i32, ptr %659, align 4
  %4946 = lshr i32 %4945, 16
  %4947 = add i32 %4944, %4946
  %4948 = load i32, ptr %658, align 4
  %4949 = add i32 %4948, %4947
  store i32 %4949, ptr %658, align 4
  %4950 = load i32, ptr %659, align 4
  %4951 = shl i32 %4950, 16
  store i32 %4951, ptr %659, align 4
  %4952 = load i32, ptr %659, align 4
  %4953 = load i32, ptr %661, align 4
  %4954 = add i32 %4953, %4952
  store i32 %4954, ptr %661, align 4
  %4955 = load i32, ptr %661, align 4
  %4956 = load i32, ptr %659, align 4
  %4957 = icmp ult i32 %4955, %4956
  %4958 = zext i1 %4957 to i32
  %4959 = load i32, ptr %658, align 4
  %4960 = add i32 %4959, %4958
  store i32 %4960, ptr %658, align 4
  %4961 = load i32, ptr %661, align 4
  %4962 = load ptr, ptr %653, align 8
  store i32 %4961, ptr %4962, align 4
  %4963 = load i32, ptr %658, align 4
  %4964 = load ptr, ptr %652, align 8
  store i32 %4963, ptr %4964, align 4
  %4965 = load i32, ptr %688, align 4
  %4966 = load i32, ptr %689, align 4
  %4967 = load i32, ptr %686, align 4
  store i32 %4965, ptr %662, align 4
  store i32 %4966, ptr %663, align 4
  store i32 0, ptr %664, align 4
  store i32 %4967, ptr %665, align 4
  store ptr %688, ptr %666, align 8
  store ptr %686, ptr %667, align 8
  %4968 = load i32, ptr %663, align 4
  %4969 = load i32, ptr %665, align 4
  %4970 = add i32 %4968, %4969
  store i32 %4970, ptr %668, align 4
  %4971 = load i32, ptr %668, align 4
  %4972 = load ptr, ptr %667, align 8
  store i32 %4971, ptr %4972, align 4
  %4973 = load i32, ptr %662, align 4
  %4974 = load i32, ptr %664, align 4
  %4975 = add i32 %4973, %4974
  %4976 = load i32, ptr %668, align 4
  %4977 = load i32, ptr %663, align 4
  %4978 = icmp ult i32 %4976, %4977
  %4979 = zext i1 %4978 to i32
  %4980 = add i32 %4975, %4979
  %4981 = load ptr, ptr %666, align 8
  store i32 %4980, ptr %4981, align 4
  %4982 = load i32, ptr %684, align 4
  %4983 = load i32, ptr %685, align 4
  %4984 = load i32, ptr %688, align 4
  store i32 %4982, ptr %669, align 4
  store i32 %4983, ptr %670, align 4
  store i32 0, ptr %671, align 4
  store i32 %4984, ptr %672, align 4
  store ptr %684, ptr %673, align 8
  store ptr %685, ptr %674, align 8
  %4985 = load i32, ptr %670, align 4
  %4986 = load i32, ptr %672, align 4
  %4987 = add i32 %4985, %4986
  store i32 %4987, ptr %675, align 4
  %4988 = load i32, ptr %675, align 4
  %4989 = load ptr, ptr %674, align 8
  store i32 %4988, ptr %4989, align 4
  %4990 = load i32, ptr %669, align 4
  %4991 = load i32, ptr %671, align 4
  %4992 = add i32 %4990, %4991
  %4993 = load i32, ptr %675, align 4
  %4994 = load i32, ptr %670, align 4
  %4995 = icmp ult i32 %4993, %4994
  %4996 = zext i1 %4995 to i32
  %4997 = add i32 %4992, %4996
  %4998 = load ptr, ptr %673, align 8
  store i32 %4997, ptr %4998, align 4
  %4999 = load i32, ptr %687, align 4
  %5000 = load ptr, ptr %683, align 8
  store i32 %4999, ptr %5000, align 4
  %5001 = load i32, ptr %686, align 4
  %5002 = load ptr, ptr %682, align 8
  store i32 %5001, ptr %5002, align 4
  %5003 = load i32, ptr %685, align 4
  %5004 = load ptr, ptr %681, align 8
  store i32 %5003, ptr %5004, align 4
  %5005 = load i32, ptr %684, align 4
  %5006 = load ptr, ptr %680, align 8
  store i32 %5005, ptr %5006, align 4
  %5007 = load i32, ptr %774, align 4
  %5008 = load i32, ptr %775, align 4
  %5009 = load i32, ptr %770, align 4
  %5010 = load i32, ptr %771, align 4
  store i32 %5007, ptr %690, align 4
  store i32 %5008, ptr %691, align 4
  store i32 %5009, ptr %692, align 4
  store i32 %5010, ptr %693, align 4
  store ptr %774, ptr %694, align 8
  store ptr %775, ptr %695, align 8
  %5011 = load i32, ptr %691, align 4
  %5012 = load i32, ptr %693, align 4
  %5013 = add i32 %5011, %5012
  store i32 %5013, ptr %696, align 4
  %5014 = load i32, ptr %696, align 4
  %5015 = load ptr, ptr %695, align 8
  store i32 %5014, ptr %5015, align 4
  %5016 = load i32, ptr %690, align 4
  %5017 = load i32, ptr %692, align 4
  %5018 = add i32 %5016, %5017
  %5019 = load i32, ptr %696, align 4
  %5020 = load i32, ptr %691, align 4
  %5021 = icmp ult i32 %5019, %5020
  %5022 = zext i1 %5021 to i32
  %5023 = add i32 %5018, %5022
  %5024 = load ptr, ptr %694, align 8
  store i32 %5023, ptr %5024, align 4
  %5025 = load i32, ptr %777, align 4
  %5026 = icmp ne i32 %5025, 0
  %5027 = zext i1 %5026 to i32
  %5028 = load i32, ptr %776, align 4
  %5029 = or i32 %5028, %5027
  store i32 %5029, ptr %776, align 4
  %5030 = load i32, ptr %774, align 4
  %5031 = icmp ule i32 2097152, %5030
  br i1 %5031, label %5032, label %5109

5032:                                             ; preds = %shortShift64Left.exit69
  %5033 = load i32, ptr %774, align 4
  %5034 = load i32, ptr %775, align 4
  %5035 = load i32, ptr %776, align 4
  store i32 %5033, ptr %697, align 4
  store i32 %5034, ptr %698, align 4
  store i32 %5035, ptr %699, align 4
  store i32 1, ptr %700, align 4
  store ptr %774, ptr %701, align 8
  store ptr %775, ptr %702, align 8
  store ptr %776, ptr %703, align 8
  %5036 = load i32, ptr %700, align 4
  %5037 = sub nsw i32 0, %5036
  %5038 = and i32 %5037, 31
  store i32 %5038, ptr %707, align 4
  %5039 = load i32, ptr %700, align 4
  %5040 = icmp eq i32 %5039, 0
  br i1 %5040, label %5041, label %5045

5041:                                             ; preds = %5032
  %5042 = load i32, ptr %699, align 4
  store i32 %5042, ptr %706, align 4
  %5043 = load i32, ptr %698, align 4
  store i32 %5043, ptr %705, align 4
  %5044 = load i32, ptr %697, align 4
  store i32 %5044, ptr %704, align 4
  br label %shift64ExtraRightJamming.exit68

5045:                                             ; preds = %5032
  %5046 = load i32, ptr %700, align 4
  %5047 = icmp slt i32 %5046, 32
  br i1 %5047, label %5048, label %5062

5048:                                             ; preds = %5045
  %5049 = load i32, ptr %698, align 4
  %5050 = load i32, ptr %707, align 4
  %5051 = shl i32 %5049, %5050
  store i32 %5051, ptr %706, align 4
  %5052 = load i32, ptr %697, align 4
  %5053 = load i32, ptr %707, align 4
  %5054 = shl i32 %5052, %5053
  %5055 = load i32, ptr %698, align 4
  %5056 = load i32, ptr %700, align 4
  %5057 = lshr i32 %5055, %5056
  %5058 = or i32 %5054, %5057
  store i32 %5058, ptr %705, align 4
  %5059 = load i32, ptr %697, align 4
  %5060 = load i32, ptr %700, align 4
  %5061 = lshr i32 %5059, %5060
  store i32 %5061, ptr %704, align 4
  br label %5095

5062:                                             ; preds = %5045
  %5063 = load i32, ptr %700, align 4
  %5064 = icmp eq i32 %5063, 32
  br i1 %5064, label %5065, label %5068

5065:                                             ; preds = %5062
  %5066 = load i32, ptr %698, align 4
  store i32 %5066, ptr %706, align 4
  %5067 = load i32, ptr %697, align 4
  store i32 %5067, ptr %705, align 4
  br label %5094

5068:                                             ; preds = %5062
  %5069 = load i32, ptr %698, align 4
  %5070 = load i32, ptr %699, align 4
  %5071 = or i32 %5070, %5069
  store i32 %5071, ptr %699, align 4
  %5072 = load i32, ptr %700, align 4
  %5073 = icmp slt i32 %5072, 64
  br i1 %5073, label %5074, label %5082

5074:                                             ; preds = %5068
  %5075 = load i32, ptr %697, align 4
  %5076 = load i32, ptr %707, align 4
  %5077 = shl i32 %5075, %5076
  store i32 %5077, ptr %706, align 4
  %5078 = load i32, ptr %697, align 4
  %5079 = load i32, ptr %700, align 4
  %5080 = and i32 %5079, 31
  %5081 = lshr i32 %5078, %5080
  store i32 %5081, ptr %705, align 4
  br label %5093

5082:                                             ; preds = %5068
  %5083 = load i32, ptr %700, align 4
  %5084 = icmp eq i32 %5083, 64
  br i1 %5084, label %5085, label %5087

5085:                                             ; preds = %5082
  %5086 = load i32, ptr %697, align 4
  br label %5091

5087:                                             ; preds = %5082
  %5088 = load i32, ptr %697, align 4
  %5089 = icmp ne i32 %5088, 0
  %5090 = zext i1 %5089 to i32
  br label %5091

5091:                                             ; preds = %5087, %5085
  %5092 = phi i32 [ %5086, %5085 ], [ %5090, %5087 ]
  store i32 %5092, ptr %706, align 4
  store i32 0, ptr %705, align 4
  br label %5093

5093:                                             ; preds = %5091, %5074
  br label %5094

5094:                                             ; preds = %5093, %5065
  store i32 0, ptr %704, align 4
  br label %5095

5095:                                             ; preds = %5094, %5048
  %5096 = load i32, ptr %699, align 4
  %5097 = icmp ne i32 %5096, 0
  %5098 = zext i1 %5097 to i32
  %5099 = load i32, ptr %706, align 4
  %5100 = or i32 %5099, %5098
  store i32 %5100, ptr %706, align 4
  br label %shift64ExtraRightJamming.exit68

shift64ExtraRightJamming.exit68:                  ; preds = %5041, %5095
  %5101 = load i32, ptr %706, align 4
  %5102 = load ptr, ptr %703, align 8
  store i32 %5101, ptr %5102, align 4
  %5103 = load i32, ptr %705, align 4
  %5104 = load ptr, ptr %702, align 8
  store i32 %5103, ptr %5104, align 4
  %5105 = load i32, ptr %704, align 4
  %5106 = load ptr, ptr %701, align 8
  store i32 %5105, ptr %5106, align 4
  %5107 = load i32, ptr %769, align 4
  %5108 = add nsw i32 %5107, 1
  store i32 %5108, ptr %769, align 4
  br label %5109

5109:                                             ; preds = %shift64ExtraRightJamming.exit68, %shortShift64Left.exit69
  %5110 = load i32, ptr %766, align 4
  %5111 = load i32, ptr %769, align 4
  %5112 = load i32, ptr %774, align 4
  %5113 = load i32, ptr %775, align 4
  %5114 = load i32, ptr %776, align 4
  store i32 %5110, ptr %752, align 4
  store i32 %5111, ptr %753, align 4
  store i32 %5112, ptr %754, align 4
  store i32 %5113, ptr %755, align 4
  store i32 %5114, ptr %756, align 4
  %5115 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %5115, ptr %757, align 4
  %5116 = load i32, ptr %757, align 4
  %5117 = icmp eq i32 %5116, 0
  %5118 = zext i1 %5117 to i32
  store i32 %5118, ptr %758, align 4
  %5119 = load i32, ptr %756, align 4
  %5120 = icmp slt i32 %5119, 0
  %5121 = zext i1 %5120 to i32
  store i32 %5121, ptr %759, align 4
  %5122 = load i32, ptr %758, align 4
  %5123 = icmp ne i32 %5122, 0
  br i1 %5123, label %5151, label %5124

5124:                                             ; preds = %5109
  %5125 = load i32, ptr %757, align 4
  %5126 = icmp eq i32 %5125, 1
  br i1 %5126, label %5127, label %5128

5127:                                             ; preds = %5124
  store i32 0, ptr %759, align 4
  br label %5150

5128:                                             ; preds = %5124
  %5129 = load i32, ptr %752, align 4
  %5130 = icmp ne i32 %5129, 0
  br i1 %5130, label %5131, label %5140

5131:                                             ; preds = %5128
  %5132 = load i32, ptr %757, align 4
  %5133 = icmp eq i32 %5132, 2
  br i1 %5133, label %5134, label %5137

5134:                                             ; preds = %5131
  %5135 = load i32, ptr %756, align 4
  %5136 = icmp ne i32 %5135, 0
  br label %5137

5137:                                             ; preds = %5134, %5131
  %5138 = phi i1 [ false, %5131 ], [ %5136, %5134 ]
  %5139 = zext i1 %5138 to i32
  store i32 %5139, ptr %759, align 4
  br label %5149

5140:                                             ; preds = %5128
  %5141 = load i32, ptr %757, align 4
  %5142 = icmp eq i32 %5141, 3
  br i1 %5142, label %5143, label %5146

5143:                                             ; preds = %5140
  %5144 = load i32, ptr %756, align 4
  %5145 = icmp ne i32 %5144, 0
  br label %5146

5146:                                             ; preds = %5143, %5140
  %5147 = phi i1 [ false, %5140 ], [ %5145, %5143 ]
  %5148 = zext i1 %5147 to i32
  store i32 %5148, ptr %759, align 4
  br label %5149

5149:                                             ; preds = %5146, %5137
  br label %5150

5150:                                             ; preds = %5149, %5127
  br label %5151

5151:                                             ; preds = %5150, %5109
  %5152 = load i32, ptr %753, align 4
  %5153 = trunc i32 %5152 to i16
  %5154 = zext i16 %5153 to i32
  %5155 = icmp sle i32 2045, %5154
  br i1 %5155, label %5156, label %5370

5156:                                             ; preds = %5151
  %5157 = load i32, ptr %753, align 4
  %5158 = icmp slt i32 2045, %5157
  br i1 %5158, label %5178, label %5159

5159:                                             ; preds = %5156
  %5160 = load i32, ptr %753, align 4
  %5161 = icmp eq i32 %5160, 2045
  br i1 %5161, label %5162, label %5220

5162:                                             ; preds = %5159
  %5163 = load i32, ptr %754, align 4
  %5164 = load i32, ptr %755, align 4
  store i32 2097151, ptr %708, align 4
  store i32 -1, ptr %709, align 4
  store i32 %5163, ptr %710, align 4
  store i32 %5164, ptr %711, align 4
  %5165 = load i32, ptr %708, align 4
  %5166 = load i32, ptr %710, align 4
  %5167 = icmp eq i32 %5165, %5166
  br i1 %5167, label %5168, label %eq64.exit67

5168:                                             ; preds = %5162
  %5169 = load i32, ptr %709, align 4
  %5170 = load i32, ptr %711, align 4
  %5171 = icmp eq i32 %5169, %5170
  br label %eq64.exit67

eq64.exit67:                                      ; preds = %5162, %5168
  %5172 = phi i1 [ false, %5162 ], [ %5171, %5168 ]
  %5173 = zext i1 %5172 to i32
  %5174 = icmp ne i32 %5173, 0
  br i1 %5174, label %5175, label %5220

5175:                                             ; preds = %eq64.exit67
  %5176 = load i32, ptr %759, align 4
  %5177 = icmp ne i32 %5176, 0
  br i1 %5177, label %5178, label %5220

5178:                                             ; preds = %5175, %5156
  store i32 5, ptr %712, align 4
  %5179 = load i32, ptr %712, align 4
  %5180 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5181 = or i32 %5180, %5179
  store i32 %5181, ptr @movlite_inline_float_exception_flags, align 4
  %5182 = load i32, ptr %757, align 4
  %5183 = icmp eq i32 %5182, 1
  br i1 %5183, label %5196, label %5184

5184:                                             ; preds = %5178
  %5185 = load i32, ptr %752, align 4
  %5186 = icmp ne i32 %5185, 0
  br i1 %5186, label %5187, label %5190

5187:                                             ; preds = %5184
  %5188 = load i32, ptr %757, align 4
  %5189 = icmp eq i32 %5188, 3
  br i1 %5189, label %5196, label %5190

5190:                                             ; preds = %5187, %5184
  %5191 = load i32, ptr %752, align 4
  %5192 = icmp ne i32 %5191, 0
  br i1 %5192, label %5208, label %5193

5193:                                             ; preds = %5190
  %5194 = load i32, ptr %757, align 4
  %5195 = icmp eq i32 %5194, 2
  br i1 %5195, label %5196, label %5208

5196:                                             ; preds = %5193, %5187, %5178
  %5197 = load i32, ptr %752, align 4
  store i32 %5197, ptr %714, align 4
  store i32 2046, ptr %715, align 4
  store i32 1048575, ptr %716, align 4
  store i32 -1, ptr %717, align 4
  %5198 = load i32, ptr %717, align 4
  %5199 = getelementptr inbounds nuw %struct.float64, ptr %713, i32 0, i32 1
  store i32 %5198, ptr %5199, align 4
  %5200 = load i32, ptr %714, align 4
  %5201 = shl i32 %5200, 31
  %5202 = load i32, ptr %715, align 4
  %5203 = shl i32 %5202, 20
  %5204 = add i32 %5201, %5203
  %5205 = load i32, ptr %716, align 4
  %5206 = add i32 %5204, %5205
  store i32 %5206, ptr %713, align 4
  %5207 = load i64, ptr %713, align 4
  store i64 %5207, ptr %751, align 4
  br label %roundAndPackFloat64.exit64

5208:                                             ; preds = %5193, %5190
  %5209 = load i32, ptr %752, align 4
  store i32 %5209, ptr %719, align 4
  store i32 2047, ptr %720, align 4
  store i32 0, ptr %721, align 4
  store i32 0, ptr %722, align 4
  %5210 = load i32, ptr %722, align 4
  %5211 = getelementptr inbounds nuw %struct.float64, ptr %718, i32 0, i32 1
  store i32 %5210, ptr %5211, align 4
  %5212 = load i32, ptr %719, align 4
  %5213 = shl i32 %5212, 31
  %5214 = load i32, ptr %720, align 4
  %5215 = shl i32 %5214, 20
  %5216 = add i32 %5213, %5215
  %5217 = load i32, ptr %721, align 4
  %5218 = add i32 %5216, %5217
  store i32 %5218, ptr %718, align 4
  %5219 = load i64, ptr %718, align 4
  store i64 %5219, ptr %751, align 4
  br label %roundAndPackFloat64.exit64

5220:                                             ; preds = %5175, %eq64.exit67, %5159
  %5221 = load i32, ptr %753, align 4
  %5222 = icmp slt i32 %5221, 0
  br i1 %5222, label %5223, label %5369

5223:                                             ; preds = %5220
  %5224 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %5225 = icmp eq i32 %5224, 1
  br i1 %5225, label %5251, label %5226

5226:                                             ; preds = %5223
  %5227 = load i32, ptr %753, align 4
  %5228 = icmp slt i32 %5227, -1
  br i1 %5228, label %5251, label %5229

5229:                                             ; preds = %5226
  %5230 = load i32, ptr %759, align 4
  %5231 = icmp ne i32 %5230, 0
  br i1 %5231, label %5232, label %5251

5232:                                             ; preds = %5229
  %5233 = load i32, ptr %754, align 4
  %5234 = load i32, ptr %755, align 4
  store i32 %5233, ptr %723, align 4
  store i32 %5234, ptr %724, align 4
  store i32 2097151, ptr %725, align 4
  store i32 -1, ptr %726, align 4
  %5235 = load i32, ptr %723, align 4
  %5236 = load i32, ptr %725, align 4
  %5237 = icmp ult i32 %5235, %5236
  br i1 %5237, label %lt64.exit66, label %5238

5238:                                             ; preds = %5232
  %5239 = load i32, ptr %723, align 4
  %5240 = load i32, ptr %725, align 4
  %5241 = icmp eq i32 %5239, %5240
  br i1 %5241, label %5242, label %5246

5242:                                             ; preds = %5238
  %5243 = load i32, ptr %724, align 4
  %5244 = load i32, ptr %726, align 4
  %5245 = icmp ult i32 %5243, %5244
  br label %5246

5246:                                             ; preds = %5242, %5238
  %5247 = phi i1 [ false, %5238 ], [ %5245, %5242 ]
  br label %lt64.exit66

lt64.exit66:                                      ; preds = %5232, %5246
  %5248 = phi i1 [ true, %5232 ], [ %5247, %5246 ]
  %5249 = zext i1 %5248 to i32
  %5250 = icmp ne i32 %5249, 0
  br label %5251

5251:                                             ; preds = %lt64.exit66, %5229, %5226, %5223
  %5252 = phi i1 [ true, %5229 ], [ true, %5226 ], [ true, %5223 ], [ %5250, %lt64.exit66 ]
  %5253 = zext i1 %5252 to i32
  store i32 %5253, ptr %760, align 4
  %5254 = load i32, ptr %754, align 4
  %5255 = load i32, ptr %755, align 4
  %5256 = load i32, ptr %756, align 4
  %5257 = load i32, ptr %753, align 4
  %5258 = sub nsw i32 0, %5257
  store i32 %5254, ptr %727, align 4
  store i32 %5255, ptr %728, align 4
  store i32 %5256, ptr %729, align 4
  store i32 %5258, ptr %730, align 4
  store ptr %754, ptr %731, align 8
  store ptr %755, ptr %732, align 8
  store ptr %756, ptr %733, align 8
  %5259 = load i32, ptr %730, align 4
  %5260 = sub nsw i32 0, %5259
  %5261 = and i32 %5260, 31
  store i32 %5261, ptr %737, align 4
  %5262 = load i32, ptr %730, align 4
  %5263 = icmp eq i32 %5262, 0
  br i1 %5263, label %5264, label %5268

5264:                                             ; preds = %5251
  %5265 = load i32, ptr %729, align 4
  store i32 %5265, ptr %736, align 4
  %5266 = load i32, ptr %728, align 4
  store i32 %5266, ptr %735, align 4
  %5267 = load i32, ptr %727, align 4
  store i32 %5267, ptr %734, align 4
  br label %shift64ExtraRightJamming.exit65

5268:                                             ; preds = %5251
  %5269 = load i32, ptr %730, align 4
  %5270 = icmp slt i32 %5269, 32
  br i1 %5270, label %5271, label %5285

5271:                                             ; preds = %5268
  %5272 = load i32, ptr %728, align 4
  %5273 = load i32, ptr %737, align 4
  %5274 = shl i32 %5272, %5273
  store i32 %5274, ptr %736, align 4
  %5275 = load i32, ptr %727, align 4
  %5276 = load i32, ptr %737, align 4
  %5277 = shl i32 %5275, %5276
  %5278 = load i32, ptr %728, align 4
  %5279 = load i32, ptr %730, align 4
  %5280 = lshr i32 %5278, %5279
  %5281 = or i32 %5277, %5280
  store i32 %5281, ptr %735, align 4
  %5282 = load i32, ptr %727, align 4
  %5283 = load i32, ptr %730, align 4
  %5284 = lshr i32 %5282, %5283
  store i32 %5284, ptr %734, align 4
  br label %5318

5285:                                             ; preds = %5268
  %5286 = load i32, ptr %730, align 4
  %5287 = icmp eq i32 %5286, 32
  br i1 %5287, label %5288, label %5291

5288:                                             ; preds = %5285
  %5289 = load i32, ptr %728, align 4
  store i32 %5289, ptr %736, align 4
  %5290 = load i32, ptr %727, align 4
  store i32 %5290, ptr %735, align 4
  br label %5317

5291:                                             ; preds = %5285
  %5292 = load i32, ptr %728, align 4
  %5293 = load i32, ptr %729, align 4
  %5294 = or i32 %5293, %5292
  store i32 %5294, ptr %729, align 4
  %5295 = load i32, ptr %730, align 4
  %5296 = icmp slt i32 %5295, 64
  br i1 %5296, label %5297, label %5305

5297:                                             ; preds = %5291
  %5298 = load i32, ptr %727, align 4
  %5299 = load i32, ptr %737, align 4
  %5300 = shl i32 %5298, %5299
  store i32 %5300, ptr %736, align 4
  %5301 = load i32, ptr %727, align 4
  %5302 = load i32, ptr %730, align 4
  %5303 = and i32 %5302, 31
  %5304 = lshr i32 %5301, %5303
  store i32 %5304, ptr %735, align 4
  br label %5316

5305:                                             ; preds = %5291
  %5306 = load i32, ptr %730, align 4
  %5307 = icmp eq i32 %5306, 64
  br i1 %5307, label %5308, label %5310

5308:                                             ; preds = %5305
  %5309 = load i32, ptr %727, align 4
  br label %5314

5310:                                             ; preds = %5305
  %5311 = load i32, ptr %727, align 4
  %5312 = icmp ne i32 %5311, 0
  %5313 = zext i1 %5312 to i32
  br label %5314

5314:                                             ; preds = %5310, %5308
  %5315 = phi i32 [ %5309, %5308 ], [ %5313, %5310 ]
  store i32 %5315, ptr %736, align 4
  store i32 0, ptr %735, align 4
  br label %5316

5316:                                             ; preds = %5314, %5297
  br label %5317

5317:                                             ; preds = %5316, %5288
  store i32 0, ptr %734, align 4
  br label %5318

5318:                                             ; preds = %5317, %5271
  %5319 = load i32, ptr %729, align 4
  %5320 = icmp ne i32 %5319, 0
  %5321 = zext i1 %5320 to i32
  %5322 = load i32, ptr %736, align 4
  %5323 = or i32 %5322, %5321
  store i32 %5323, ptr %736, align 4
  br label %shift64ExtraRightJamming.exit65

shift64ExtraRightJamming.exit65:                  ; preds = %5264, %5318
  %5324 = load i32, ptr %736, align 4
  %5325 = load ptr, ptr %733, align 8
  store i32 %5324, ptr %5325, align 4
  %5326 = load i32, ptr %735, align 4
  %5327 = load ptr, ptr %732, align 8
  store i32 %5326, ptr %5327, align 4
  %5328 = load i32, ptr %734, align 4
  %5329 = load ptr, ptr %731, align 8
  store i32 %5328, ptr %5329, align 4
  store i32 0, ptr %753, align 4
  %5330 = load i32, ptr %760, align 4
  %5331 = icmp ne i32 %5330, 0
  br i1 %5331, label %5332, label %5339

5332:                                             ; preds = %shift64ExtraRightJamming.exit65
  %5333 = load i32, ptr %756, align 4
  %5334 = icmp ne i32 %5333, 0
  br i1 %5334, label %5335, label %5339

5335:                                             ; preds = %5332
  store i32 2, ptr %738, align 4
  %5336 = load i32, ptr %738, align 4
  %5337 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5338 = or i32 %5337, %5336
  store i32 %5338, ptr @movlite_inline_float_exception_flags, align 4
  br label %5339

5339:                                             ; preds = %5335, %5332, %shift64ExtraRightJamming.exit65
  %5340 = load i32, ptr %758, align 4
  %5341 = icmp ne i32 %5340, 0
  br i1 %5341, label %5342, label %5346

5342:                                             ; preds = %5339
  %5343 = load i32, ptr %756, align 4
  %5344 = icmp slt i32 %5343, 0
  %5345 = zext i1 %5344 to i32
  store i32 %5345, ptr %759, align 4
  br label %5368

5346:                                             ; preds = %5339
  %5347 = load i32, ptr %752, align 4
  %5348 = icmp ne i32 %5347, 0
  br i1 %5348, label %5349, label %5358

5349:                                             ; preds = %5346
  %5350 = load i32, ptr %757, align 4
  %5351 = icmp eq i32 %5350, 2
  br i1 %5351, label %5352, label %5355

5352:                                             ; preds = %5349
  %5353 = load i32, ptr %756, align 4
  %5354 = icmp ne i32 %5353, 0
  br label %5355

5355:                                             ; preds = %5352, %5349
  %5356 = phi i1 [ false, %5349 ], [ %5354, %5352 ]
  %5357 = zext i1 %5356 to i32
  store i32 %5357, ptr %759, align 4
  br label %5367

5358:                                             ; preds = %5346
  %5359 = load i32, ptr %757, align 4
  %5360 = icmp eq i32 %5359, 3
  br i1 %5360, label %5361, label %5364

5361:                                             ; preds = %5358
  %5362 = load i32, ptr %756, align 4
  %5363 = icmp ne i32 %5362, 0
  br label %5364

5364:                                             ; preds = %5361, %5358
  %5365 = phi i1 [ false, %5358 ], [ %5363, %5361 ]
  %5366 = zext i1 %5365 to i32
  store i32 %5366, ptr %759, align 4
  br label %5367

5367:                                             ; preds = %5364, %5355
  br label %5368

5368:                                             ; preds = %5367, %5342
  br label %5369

5369:                                             ; preds = %5368, %5220
  br label %5370

5370:                                             ; preds = %5369, %5151
  %5371 = load i32, ptr %756, align 4
  %5372 = icmp ne i32 %5371, 0
  br i1 %5372, label %5373, label %5376

5373:                                             ; preds = %5370
  %5374 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5375 = or i32 %5374, 1
  store i32 %5375, ptr @movlite_inline_float_exception_flags, align 4
  br label %5376

5376:                                             ; preds = %5373, %5370
  %5377 = load i32, ptr %759, align 4
  %5378 = icmp ne i32 %5377, 0
  br i1 %5378, label %5379, label %5406

5379:                                             ; preds = %5376
  %5380 = load i32, ptr %754, align 4
  %5381 = load i32, ptr %755, align 4
  store i32 %5380, ptr %739, align 4
  store i32 %5381, ptr %740, align 4
  store i32 0, ptr %741, align 4
  store i32 1, ptr %742, align 4
  store ptr %754, ptr %743, align 8
  store ptr %755, ptr %744, align 8
  %5382 = load i32, ptr %740, align 4
  %5383 = load i32, ptr %742, align 4
  %5384 = add i32 %5382, %5383
  store i32 %5384, ptr %745, align 4
  %5385 = load i32, ptr %745, align 4
  %5386 = load ptr, ptr %744, align 8
  store i32 %5385, ptr %5386, align 4
  %5387 = load i32, ptr %739, align 4
  %5388 = load i32, ptr %741, align 4
  %5389 = add i32 %5387, %5388
  %5390 = load i32, ptr %745, align 4
  %5391 = load i32, ptr %740, align 4
  %5392 = icmp ult i32 %5390, %5391
  %5393 = zext i1 %5392 to i32
  %5394 = add i32 %5389, %5393
  %5395 = load ptr, ptr %743, align 8
  store i32 %5394, ptr %5395, align 4
  %5396 = load i32, ptr %756, align 4
  %5397 = load i32, ptr %756, align 4
  %5398 = add i32 %5396, %5397
  %5399 = icmp eq i32 %5398, 0
  %5400 = zext i1 %5399 to i32
  %5401 = load i32, ptr %758, align 4
  %5402 = and i32 %5400, %5401
  %5403 = xor i32 %5402, -1
  %5404 = load i32, ptr %755, align 4
  %5405 = and i32 %5404, %5403
  store i32 %5405, ptr %755, align 4
  br label %5413

5406:                                             ; preds = %5376
  %5407 = load i32, ptr %754, align 4
  %5408 = load i32, ptr %755, align 4
  %5409 = or i32 %5407, %5408
  %5410 = icmp eq i32 %5409, 0
  br i1 %5410, label %5411, label %5412

5411:                                             ; preds = %5406
  store i32 0, ptr %753, align 4
  br label %5412

5412:                                             ; preds = %5411, %5406
  br label %5413

5413:                                             ; preds = %5412, %5379
  %5414 = load i32, ptr %752, align 4
  %5415 = load i32, ptr %753, align 4
  %5416 = load i32, ptr %754, align 4
  %5417 = load i32, ptr %755, align 4
  store i32 %5414, ptr %747, align 4
  store i32 %5415, ptr %748, align 4
  store i32 %5416, ptr %749, align 4
  store i32 %5417, ptr %750, align 4
  %5418 = load i32, ptr %750, align 4
  %5419 = getelementptr inbounds nuw %struct.float64, ptr %746, i32 0, i32 1
  store i32 %5418, ptr %5419, align 4
  %5420 = load i32, ptr %747, align 4
  %5421 = shl i32 %5420, 31
  %5422 = load i32, ptr %748, align 4
  %5423 = shl i32 %5422, 20
  %5424 = add i32 %5421, %5423
  %5425 = load i32, ptr %749, align 4
  %5426 = add i32 %5424, %5425
  store i32 %5426, ptr %746, align 4
  %5427 = load i64, ptr %746, align 4
  store i64 %5427, ptr %751, align 4
  br label %roundAndPackFloat64.exit64

roundAndPackFloat64.exit64:                       ; preds = %5196, %5208, %5413
  %5428 = load i64, ptr %751, align 4
  store i64 %5428, ptr %761, align 4
  br label %float64_mul.exit63

float64_mul.exit63:                               ; preds = %propagateFloat64NaN.exit85, %4187, %propagateFloat64NaN.exit78, %4383, %4388, %4408, %4537, %roundAndPackFloat64.exit64
  %5429 = load i64, ptr %761, align 4
  %5430 = shl i64 %5429, 32
  %5431 = lshr i64 %5429, 32
  %5432 = or i64 %5430, %5431
  %5433 = bitcast i64 %5432 to double
  store double %5433, ptr %1572, align 8
  %5434 = load double, ptr %1572, align 8
  call void @stub(double noundef %5434)
  %5435 = load i32, ptr %1570, align 4
  store i32 %5435, ptr %800, align 4
  %5436 = load i32, ptr %800, align 4
  %5437 = icmp eq i32 %5436, 0
  br i1 %5437, label %5438, label %5449

5438:                                             ; preds = %float64_mul.exit63
  store i32 0, ptr %780, align 4
  store i32 0, ptr %781, align 4
  store i32 0, ptr %782, align 4
  store i32 0, ptr %783, align 4
  %5439 = load i32, ptr %783, align 4
  %5440 = getelementptr inbounds nuw %struct.float64, ptr %779, i32 0, i32 1
  store i32 %5439, ptr %5440, align 4
  %5441 = load i32, ptr %780, align 4
  %5442 = shl i32 %5441, 31
  %5443 = load i32, ptr %781, align 4
  %5444 = shl i32 %5443, 20
  %5445 = add i32 %5442, %5444
  %5446 = load i32, ptr %782, align 4
  %5447 = add i32 %5445, %5446
  store i32 %5447, ptr %779, align 4
  %5448 = load i64, ptr %779, align 4
  store i64 %5448, ptr %799, align 4
  br label %int32_to_float64.exit60

5449:                                             ; preds = %float64_mul.exit63
  %5450 = load i32, ptr %800, align 4
  %5451 = icmp slt i32 %5450, 0
  %5452 = zext i1 %5451 to i32
  store i32 %5452, ptr %801, align 4
  %5453 = load i32, ptr %801, align 4
  %5454 = icmp ne i32 %5453, 0
  br i1 %5454, label %5455, label %5458

5455:                                             ; preds = %5449
  %5456 = load i32, ptr %800, align 4
  %5457 = sub nsw i32 0, %5456
  br label %5460

5458:                                             ; preds = %5449
  %5459 = load i32, ptr %800, align 4
  br label %5460

5460:                                             ; preds = %5458, %5455
  %5461 = phi i32 [ %5457, %5455 ], [ %5459, %5458 ]
  store i32 %5461, ptr %802, align 4
  %5462 = load i32, ptr %802, align 4
  store i32 %5462, ptr %784, align 4
  store i32 0, ptr %785, align 4
  %5463 = load i32, ptr %784, align 4
  %5464 = icmp ult i32 %5463, 65536
  br i1 %5464, label %5465, label %5470

5465:                                             ; preds = %5460
  %5466 = load i32, ptr %785, align 4
  %5467 = add nsw i32 %5466, 16
  store i32 %5467, ptr %785, align 4
  %5468 = load i32, ptr %784, align 4
  %5469 = shl i32 %5468, 16
  store i32 %5469, ptr %784, align 4
  br label %5470

5470:                                             ; preds = %5465, %5460
  %5471 = load i32, ptr %784, align 4
  %5472 = icmp ult i32 %5471, 16777216
  br i1 %5472, label %5473, label %countLeadingZeros32.exit62

5473:                                             ; preds = %5470
  %5474 = load i32, ptr %785, align 4
  %5475 = add nsw i32 %5474, 8
  store i32 %5475, ptr %785, align 4
  %5476 = load i32, ptr %784, align 4
  %5477 = shl i32 %5476, 8
  store i32 %5477, ptr %784, align 4
  br label %countLeadingZeros32.exit62

countLeadingZeros32.exit62:                       ; preds = %5470, %5473
  %5478 = load i32, ptr %784, align 4
  %5479 = lshr i32 %5478, 24
  %5480 = zext i32 %5479 to i64
  %5481 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %5480
  %5482 = load i32, ptr %5481, align 4
  %5483 = load i32, ptr %785, align 4
  %5484 = add nsw i32 %5483, %5482
  store i32 %5484, ptr %785, align 4
  %5485 = load i32, ptr %785, align 4
  %5486 = sub nsw i32 %5485, 11
  store i32 %5486, ptr %803, align 4
  %5487 = load i32, ptr %803, align 4
  %5488 = icmp sle i32 0, %5487
  br i1 %5488, label %5489, label %5493

5489:                                             ; preds = %countLeadingZeros32.exit62
  %5490 = load i32, ptr %802, align 4
  %5491 = load i32, ptr %803, align 4
  %5492 = shl i32 %5490, %5491
  store i32 %5492, ptr %804, align 4
  store i32 0, ptr %805, align 4
  br label %5535

5493:                                             ; preds = %countLeadingZeros32.exit62
  %5494 = load i32, ptr %802, align 4
  %5495 = load i32, ptr %803, align 4
  %5496 = sub nsw i32 0, %5495
  store i32 %5494, ptr %786, align 4
  store i32 0, ptr %787, align 4
  store i32 %5496, ptr %788, align 4
  store ptr %804, ptr %789, align 8
  store ptr %805, ptr %790, align 8
  %5497 = load i32, ptr %788, align 4
  %5498 = sub nsw i32 0, %5497
  %5499 = and i32 %5498, 31
  store i32 %5499, ptr %793, align 4
  %5500 = load i32, ptr %788, align 4
  %5501 = icmp eq i32 %5500, 0
  br i1 %5501, label %5502, label %5505

5502:                                             ; preds = %5493
  %5503 = load i32, ptr %787, align 4
  store i32 %5503, ptr %792, align 4
  %5504 = load i32, ptr %786, align 4
  store i32 %5504, ptr %791, align 4
  br label %shift64Right.exit61

5505:                                             ; preds = %5493
  %5506 = load i32, ptr %788, align 4
  %5507 = icmp slt i32 %5506, 32
  br i1 %5507, label %5508, label %5519

5508:                                             ; preds = %5505
  %5509 = load i32, ptr %786, align 4
  %5510 = load i32, ptr %793, align 4
  %5511 = shl i32 %5509, %5510
  %5512 = load i32, ptr %787, align 4
  %5513 = load i32, ptr %788, align 4
  %5514 = lshr i32 %5512, %5513
  %5515 = or i32 %5511, %5514
  store i32 %5515, ptr %792, align 4
  %5516 = load i32, ptr %786, align 4
  %5517 = load i32, ptr %788, align 4
  %5518 = lshr i32 %5516, %5517
  store i32 %5518, ptr %791, align 4
  br label %5530

5519:                                             ; preds = %5505
  %5520 = load i32, ptr %788, align 4
  %5521 = icmp slt i32 %5520, 64
  br i1 %5521, label %5522, label %5527

5522:                                             ; preds = %5519
  %5523 = load i32, ptr %786, align 4
  %5524 = load i32, ptr %788, align 4
  %5525 = and i32 %5524, 31
  %5526 = lshr i32 %5523, %5525
  br label %5528

5527:                                             ; preds = %5519
  br label %5528

5528:                                             ; preds = %5527, %5522
  %5529 = phi i32 [ %5526, %5522 ], [ 0, %5527 ]
  store i32 %5529, ptr %792, align 4
  store i32 0, ptr %791, align 4
  br label %5530

5530:                                             ; preds = %5528, %5508
  br label %shift64Right.exit61

shift64Right.exit61:                              ; preds = %5502, %5530
  %5531 = load i32, ptr %792, align 4
  %5532 = load ptr, ptr %790, align 8
  store i32 %5531, ptr %5532, align 4
  %5533 = load i32, ptr %791, align 4
  %5534 = load ptr, ptr %789, align 8
  store i32 %5533, ptr %5534, align 4
  br label %5535

5535:                                             ; preds = %shift64Right.exit61, %5489
  %5536 = load i32, ptr %801, align 4
  %5537 = load i32, ptr %803, align 4
  %5538 = sub nsw i32 1042, %5537
  %5539 = load i32, ptr %804, align 4
  %5540 = load i32, ptr %805, align 4
  store i32 %5536, ptr %795, align 4
  store i32 %5538, ptr %796, align 4
  store i32 %5539, ptr %797, align 4
  store i32 %5540, ptr %798, align 4
  %5541 = load i32, ptr %798, align 4
  %5542 = getelementptr inbounds nuw %struct.float64, ptr %794, i32 0, i32 1
  store i32 %5541, ptr %5542, align 4
  %5543 = load i32, ptr %795, align 4
  %5544 = shl i32 %5543, 31
  %5545 = load i32, ptr %796, align 4
  %5546 = shl i32 %5545, 20
  %5547 = add i32 %5544, %5546
  %5548 = load i32, ptr %797, align 4
  %5549 = add i32 %5547, %5548
  store i32 %5549, ptr %794, align 4
  %5550 = load i64, ptr %794, align 4
  store i64 %5550, ptr %799, align 4
  br label %int32_to_float64.exit60

int32_to_float64.exit60:                          ; preds = %5438, %5535
  %5551 = load i64, ptr %799, align 4
  %5552 = shl i64 %5551, 32
  %5553 = lshr i64 %5551, 32
  %5554 = or i64 %5552, %5553
  %5555 = bitcast i64 %5554 to double
  %5556 = load i32, ptr %1571, align 4
  store i32 %5556, ptr %827, align 4
  %5557 = load i32, ptr %827, align 4
  %5558 = icmp eq i32 %5557, 0
  br i1 %5558, label %5559, label %5570

5559:                                             ; preds = %int32_to_float64.exit60
  store i32 0, ptr %807, align 4
  store i32 0, ptr %808, align 4
  store i32 0, ptr %809, align 4
  store i32 0, ptr %810, align 4
  %5560 = load i32, ptr %810, align 4
  %5561 = getelementptr inbounds nuw %struct.float64, ptr %806, i32 0, i32 1
  store i32 %5560, ptr %5561, align 4
  %5562 = load i32, ptr %807, align 4
  %5563 = shl i32 %5562, 31
  %5564 = load i32, ptr %808, align 4
  %5565 = shl i32 %5564, 20
  %5566 = add i32 %5563, %5565
  %5567 = load i32, ptr %809, align 4
  %5568 = add i32 %5566, %5567
  store i32 %5568, ptr %806, align 4
  %5569 = load i64, ptr %806, align 4
  store i64 %5569, ptr %826, align 4
  br label %int32_to_float64.exit

5570:                                             ; preds = %int32_to_float64.exit60
  %5571 = load i32, ptr %827, align 4
  %5572 = icmp slt i32 %5571, 0
  %5573 = zext i1 %5572 to i32
  store i32 %5573, ptr %828, align 4
  %5574 = load i32, ptr %828, align 4
  %5575 = icmp ne i32 %5574, 0
  br i1 %5575, label %5576, label %5579

5576:                                             ; preds = %5570
  %5577 = load i32, ptr %827, align 4
  %5578 = sub nsw i32 0, %5577
  br label %5581

5579:                                             ; preds = %5570
  %5580 = load i32, ptr %827, align 4
  br label %5581

5581:                                             ; preds = %5579, %5576
  %5582 = phi i32 [ %5578, %5576 ], [ %5580, %5579 ]
  store i32 %5582, ptr %829, align 4
  %5583 = load i32, ptr %829, align 4
  store i32 %5583, ptr %811, align 4
  store i32 0, ptr %812, align 4
  %5584 = load i32, ptr %811, align 4
  %5585 = icmp ult i32 %5584, 65536
  br i1 %5585, label %5586, label %5591

5586:                                             ; preds = %5581
  %5587 = load i32, ptr %812, align 4
  %5588 = add nsw i32 %5587, 16
  store i32 %5588, ptr %812, align 4
  %5589 = load i32, ptr %811, align 4
  %5590 = shl i32 %5589, 16
  store i32 %5590, ptr %811, align 4
  br label %5591

5591:                                             ; preds = %5586, %5581
  %5592 = load i32, ptr %811, align 4
  %5593 = icmp ult i32 %5592, 16777216
  br i1 %5593, label %5594, label %countLeadingZeros32.exit59

5594:                                             ; preds = %5591
  %5595 = load i32, ptr %812, align 4
  %5596 = add nsw i32 %5595, 8
  store i32 %5596, ptr %812, align 4
  %5597 = load i32, ptr %811, align 4
  %5598 = shl i32 %5597, 8
  store i32 %5598, ptr %811, align 4
  br label %countLeadingZeros32.exit59

countLeadingZeros32.exit59:                       ; preds = %5591, %5594
  %5599 = load i32, ptr %811, align 4
  %5600 = lshr i32 %5599, 24
  %5601 = zext i32 %5600 to i64
  %5602 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %5601
  %5603 = load i32, ptr %5602, align 4
  %5604 = load i32, ptr %812, align 4
  %5605 = add nsw i32 %5604, %5603
  store i32 %5605, ptr %812, align 4
  %5606 = load i32, ptr %812, align 4
  %5607 = sub nsw i32 %5606, 11
  store i32 %5607, ptr %830, align 4
  %5608 = load i32, ptr %830, align 4
  %5609 = icmp sle i32 0, %5608
  br i1 %5609, label %5610, label %5614

5610:                                             ; preds = %countLeadingZeros32.exit59
  %5611 = load i32, ptr %829, align 4
  %5612 = load i32, ptr %830, align 4
  %5613 = shl i32 %5611, %5612
  store i32 %5613, ptr %831, align 4
  store i32 0, ptr %832, align 4
  br label %5656

5614:                                             ; preds = %countLeadingZeros32.exit59
  %5615 = load i32, ptr %829, align 4
  %5616 = load i32, ptr %830, align 4
  %5617 = sub nsw i32 0, %5616
  store i32 %5615, ptr %813, align 4
  store i32 0, ptr %814, align 4
  store i32 %5617, ptr %815, align 4
  store ptr %831, ptr %816, align 8
  store ptr %832, ptr %817, align 8
  %5618 = load i32, ptr %815, align 4
  %5619 = sub nsw i32 0, %5618
  %5620 = and i32 %5619, 31
  store i32 %5620, ptr %820, align 4
  %5621 = load i32, ptr %815, align 4
  %5622 = icmp eq i32 %5621, 0
  br i1 %5622, label %5623, label %5626

5623:                                             ; preds = %5614
  %5624 = load i32, ptr %814, align 4
  store i32 %5624, ptr %819, align 4
  %5625 = load i32, ptr %813, align 4
  store i32 %5625, ptr %818, align 4
  br label %shift64Right.exit58

5626:                                             ; preds = %5614
  %5627 = load i32, ptr %815, align 4
  %5628 = icmp slt i32 %5627, 32
  br i1 %5628, label %5629, label %5640

5629:                                             ; preds = %5626
  %5630 = load i32, ptr %813, align 4
  %5631 = load i32, ptr %820, align 4
  %5632 = shl i32 %5630, %5631
  %5633 = load i32, ptr %814, align 4
  %5634 = load i32, ptr %815, align 4
  %5635 = lshr i32 %5633, %5634
  %5636 = or i32 %5632, %5635
  store i32 %5636, ptr %819, align 4
  %5637 = load i32, ptr %813, align 4
  %5638 = load i32, ptr %815, align 4
  %5639 = lshr i32 %5637, %5638
  store i32 %5639, ptr %818, align 4
  br label %5651

5640:                                             ; preds = %5626
  %5641 = load i32, ptr %815, align 4
  %5642 = icmp slt i32 %5641, 64
  br i1 %5642, label %5643, label %5648

5643:                                             ; preds = %5640
  %5644 = load i32, ptr %813, align 4
  %5645 = load i32, ptr %815, align 4
  %5646 = and i32 %5645, 31
  %5647 = lshr i32 %5644, %5646
  br label %5649

5648:                                             ; preds = %5640
  br label %5649

5649:                                             ; preds = %5648, %5643
  %5650 = phi i32 [ %5647, %5643 ], [ 0, %5648 ]
  store i32 %5650, ptr %819, align 4
  store i32 0, ptr %818, align 4
  br label %5651

5651:                                             ; preds = %5649, %5629
  br label %shift64Right.exit58

shift64Right.exit58:                              ; preds = %5623, %5651
  %5652 = load i32, ptr %819, align 4
  %5653 = load ptr, ptr %817, align 8
  store i32 %5652, ptr %5653, align 4
  %5654 = load i32, ptr %818, align 4
  %5655 = load ptr, ptr %816, align 8
  store i32 %5654, ptr %5655, align 4
  br label %5656

5656:                                             ; preds = %shift64Right.exit58, %5610
  %5657 = load i32, ptr %828, align 4
  %5658 = load i32, ptr %830, align 4
  %5659 = sub nsw i32 1042, %5658
  %5660 = load i32, ptr %831, align 4
  %5661 = load i32, ptr %832, align 4
  store i32 %5657, ptr %822, align 4
  store i32 %5659, ptr %823, align 4
  store i32 %5660, ptr %824, align 4
  store i32 %5661, ptr %825, align 4
  %5662 = load i32, ptr %825, align 4
  %5663 = getelementptr inbounds nuw %struct.float64, ptr %821, i32 0, i32 1
  store i32 %5662, ptr %5663, align 4
  %5664 = load i32, ptr %822, align 4
  %5665 = shl i32 %5664, 31
  %5666 = load i32, ptr %823, align 4
  %5667 = shl i32 %5666, 20
  %5668 = add i32 %5665, %5667
  %5669 = load i32, ptr %824, align 4
  %5670 = add i32 %5668, %5669
  store i32 %5670, ptr %821, align 4
  %5671 = load i64, ptr %821, align 4
  store i64 %5671, ptr %826, align 4
  br label %int32_to_float64.exit

int32_to_float64.exit:                            ; preds = %5559, %5656
  %5672 = load i64, ptr %826, align 4
  %5673 = shl i64 %5672, 32
  %5674 = lshr i64 %5672, 32
  %5675 = or i64 %5673, %5674
  %5676 = bitcast i64 %5675 to double
  %5677 = bitcast double %5555 to i64
  %5678 = shl i64 %5677, 32
  %5679 = lshr i64 %5677, 32
  %5680 = or i64 %5678, %5679
  %5681 = bitcast double %5676 to i64
  %5682 = shl i64 %5681, 32
  %5683 = lshr i64 %5681, 32
  %5684 = or i64 %5682, %5683
  store i64 %5680, ptr %1250, align 4
  store i64 %5684, ptr %1251, align 4
  %5685 = load i64, ptr %1250, align 4
  store i64 %5685, ptr %833, align 4
  %5686 = getelementptr inbounds nuw %struct.float64, ptr %833, i32 0, i32 1
  %5687 = load i32, ptr %5686, align 4
  store i32 %5687, ptr %1259, align 4
  %5688 = load i64, ptr %1250, align 4
  store i64 %5688, ptr %834, align 4
  %5689 = load i32, ptr %834, align 4
  %5690 = and i32 %5689, 1048575
  store i32 %5690, ptr %1258, align 4
  %5691 = load i64, ptr %1250, align 4
  store i64 %5691, ptr %835, align 4
  %5692 = load i32, ptr %835, align 4
  %5693 = lshr i32 %5692, 20
  %5694 = and i32 %5693, 2047
  store i32 %5694, ptr %1255, align 4
  %5695 = load i64, ptr %1250, align 4
  store i64 %5695, ptr %836, align 4
  %5696 = load i32, ptr %836, align 4
  %5697 = lshr i32 %5696, 31
  store i32 %5697, ptr %1252, align 4
  %5698 = load i64, ptr %1251, align 4
  store i64 %5698, ptr %837, align 4
  %5699 = getelementptr inbounds nuw %struct.float64, ptr %837, i32 0, i32 1
  %5700 = load i32, ptr %5699, align 4
  store i32 %5700, ptr %1261, align 4
  %5701 = load i64, ptr %1251, align 4
  store i64 %5701, ptr %838, align 4
  %5702 = load i32, ptr %838, align 4
  %5703 = and i32 %5702, 1048575
  store i32 %5703, ptr %1260, align 4
  %5704 = load i64, ptr %1251, align 4
  store i64 %5704, ptr %839, align 4
  %5705 = load i32, ptr %839, align 4
  %5706 = lshr i32 %5705, 20
  %5707 = and i32 %5706, 2047
  store i32 %5707, ptr %1256, align 4
  %5708 = load i64, ptr %1251, align 4
  store i64 %5708, ptr %840, align 4
  %5709 = load i32, ptr %840, align 4
  %5710 = lshr i32 %5709, 31
  store i32 %5710, ptr %1253, align 4
  %5711 = load i32, ptr %1252, align 4
  %5712 = load i32, ptr %1253, align 4
  %5713 = xor i32 %5711, %5712
  store i32 %5713, ptr %1254, align 4
  %5714 = load i32, ptr %1255, align 4
  %5715 = icmp eq i32 %5714, 2047
  br i1 %5715, label %5716, label %6078

5716:                                             ; preds = %int32_to_float64.exit
  %5717 = load i32, ptr %1258, align 4
  %5718 = load i32, ptr %1259, align 4
  %5719 = or i32 %5717, %5718
  %5720 = icmp ne i32 %5719, 0
  br i1 %5720, label %5721, label %5889

5721:                                             ; preds = %5716
  %5722 = load i64, ptr %1250, align 4
  %5723 = load i64, ptr %1251, align 4
  store i64 %5722, ptr %855, align 4
  store i64 %5723, ptr %856, align 4
  %5724 = load i64, ptr %855, align 4
  store i64 %5724, ptr %841, align 4
  %5725 = load i32, ptr %841, align 4
  %5726 = shl i32 %5725, 1
  %5727 = icmp ule i32 -2097152, %5726
  br i1 %5727, label %5728, label %float64_is_nan.exit57

5728:                                             ; preds = %5721
  %5729 = getelementptr inbounds nuw %struct.float64, ptr %841, i32 0, i32 1
  %5730 = load i32, ptr %5729, align 4
  %5731 = icmp ne i32 %5730, 0
  br i1 %5731, label %5736, label %5732

5732:                                             ; preds = %5728
  %5733 = load i32, ptr %841, align 4
  %5734 = and i32 %5733, 1048575
  %5735 = icmp ne i32 %5734, 0
  br label %5736

5736:                                             ; preds = %5732, %5728
  %5737 = phi i1 [ true, %5728 ], [ %5735, %5732 ]
  br label %float64_is_nan.exit57

float64_is_nan.exit57:                            ; preds = %5721, %5736
  %5738 = phi i1 [ false, %5721 ], [ %5737, %5736 ]
  %5739 = zext i1 %5738 to i32
  store i32 %5739, ptr %857, align 4
  %5740 = load i64, ptr %855, align 4
  store i64 %5740, ptr %842, align 4
  %5741 = load i32, ptr %842, align 4
  %5742 = lshr i32 %5741, 19
  %5743 = and i32 %5742, 4095
  %5744 = icmp eq i32 %5743, 4094
  br i1 %5744, label %5745, label %float64_is_signaling_nan.exit56

5745:                                             ; preds = %float64_is_nan.exit57
  %5746 = getelementptr inbounds nuw %struct.float64, ptr %842, i32 0, i32 1
  %5747 = load i32, ptr %5746, align 4
  %5748 = icmp ne i32 %5747, 0
  br i1 %5748, label %5753, label %5749

5749:                                             ; preds = %5745
  %5750 = load i32, ptr %842, align 4
  %5751 = and i32 %5750, 524287
  %5752 = icmp ne i32 %5751, 0
  br label %5753

5753:                                             ; preds = %5749, %5745
  %5754 = phi i1 [ true, %5745 ], [ %5752, %5749 ]
  br label %float64_is_signaling_nan.exit56

float64_is_signaling_nan.exit56:                  ; preds = %float64_is_nan.exit57, %5753
  %5755 = phi i1 [ false, %float64_is_nan.exit57 ], [ %5754, %5753 ]
  %5756 = zext i1 %5755 to i32
  store i32 %5756, ptr %858, align 4
  %5757 = load i64, ptr %856, align 4
  store i64 %5757, ptr %843, align 4
  %5758 = load i32, ptr %843, align 4
  %5759 = shl i32 %5758, 1
  %5760 = icmp ule i32 -2097152, %5759
  br i1 %5760, label %5761, label %float64_is_nan.exit55

5761:                                             ; preds = %float64_is_signaling_nan.exit56
  %5762 = getelementptr inbounds nuw %struct.float64, ptr %843, i32 0, i32 1
  %5763 = load i32, ptr %5762, align 4
  %5764 = icmp ne i32 %5763, 0
  br i1 %5764, label %5769, label %5765

5765:                                             ; preds = %5761
  %5766 = load i32, ptr %843, align 4
  %5767 = and i32 %5766, 1048575
  %5768 = icmp ne i32 %5767, 0
  br label %5769

5769:                                             ; preds = %5765, %5761
  %5770 = phi i1 [ true, %5761 ], [ %5768, %5765 ]
  br label %float64_is_nan.exit55

float64_is_nan.exit55:                            ; preds = %float64_is_signaling_nan.exit56, %5769
  %5771 = phi i1 [ false, %float64_is_signaling_nan.exit56 ], [ %5770, %5769 ]
  %5772 = zext i1 %5771 to i32
  store i32 %5772, ptr %859, align 4
  %5773 = load i64, ptr %856, align 4
  store i64 %5773, ptr %844, align 4
  %5774 = load i32, ptr %844, align 4
  %5775 = lshr i32 %5774, 19
  %5776 = and i32 %5775, 4095
  %5777 = icmp eq i32 %5776, 4094
  br i1 %5777, label %5778, label %float64_is_signaling_nan.exit54

5778:                                             ; preds = %float64_is_nan.exit55
  %5779 = getelementptr inbounds nuw %struct.float64, ptr %844, i32 0, i32 1
  %5780 = load i32, ptr %5779, align 4
  %5781 = icmp ne i32 %5780, 0
  br i1 %5781, label %5786, label %5782

5782:                                             ; preds = %5778
  %5783 = load i32, ptr %844, align 4
  %5784 = and i32 %5783, 524287
  %5785 = icmp ne i32 %5784, 0
  br label %5786

5786:                                             ; preds = %5782, %5778
  %5787 = phi i1 [ true, %5778 ], [ %5785, %5782 ]
  br label %float64_is_signaling_nan.exit54

float64_is_signaling_nan.exit54:                  ; preds = %float64_is_nan.exit55, %5786
  %5788 = phi i1 [ false, %float64_is_nan.exit55 ], [ %5787, %5786 ]
  %5789 = zext i1 %5788 to i32
  store i32 %5789, ptr %860, align 4
  %5790 = load i32, ptr %855, align 4
  %5791 = or i32 %5790, 524288
  store i32 %5791, ptr %855, align 4
  %5792 = load i32, ptr %856, align 4
  %5793 = or i32 %5792, 524288
  store i32 %5793, ptr %856, align 4
  %5794 = load i32, ptr %858, align 4
  %5795 = load i32, ptr %860, align 4
  %5796 = or i32 %5794, %5795
  %5797 = icmp ne i32 %5796, 0
  br i1 %5797, label %5798, label %5802

5798:                                             ; preds = %float64_is_signaling_nan.exit54
  store i32 16, ptr %845, align 4
  %5799 = load i32, ptr %845, align 4
  %5800 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5801 = or i32 %5800, %5799
  store i32 %5801, ptr @movlite_inline_float_exception_flags, align 4
  br label %5802

5802:                                             ; preds = %5798, %float64_is_signaling_nan.exit54
  %5803 = load i32, ptr %858, align 4
  %5804 = icmp ne i32 %5803, 0
  br i1 %5804, label %5805, label %5815

5805:                                             ; preds = %5802
  %5806 = load i32, ptr %860, align 4
  %5807 = icmp ne i32 %5806, 0
  br i1 %5807, label %5808, label %5809

5808:                                             ; preds = %5805
  br label %5828

5809:                                             ; preds = %5805
  %5810 = load i32, ptr %859, align 4
  %5811 = icmp ne i32 %5810, 0
  br i1 %5811, label %5812, label %5813

5812:                                             ; preds = %5809
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %854, ptr align 4 %856, i64 8, i1 false)
  br label %5814

5813:                                             ; preds = %5809
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %854, ptr align 4 %855, i64 8, i1 false)
  br label %5814

5814:                                             ; preds = %5813, %5812
  br label %propagateFloat64NaN.exit51

5815:                                             ; preds = %5802
  %5816 = load i32, ptr %857, align 4
  %5817 = icmp ne i32 %5816, 0
  br i1 %5817, label %5818, label %5887

5818:                                             ; preds = %5815
  %5819 = load i32, ptr %860, align 4
  %5820 = load i32, ptr %859, align 4
  %5821 = icmp ne i32 %5820, 0
  %5822 = xor i1 %5821, true
  %5823 = zext i1 %5822 to i32
  %5824 = or i32 %5819, %5823
  %5825 = icmp ne i32 %5824, 0
  br i1 %5825, label %5826, label %5827

5826:                                             ; preds = %5818
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %854, ptr align 4 %855, i64 8, i1 false)
  br label %propagateFloat64NaN.exit51

5827:                                             ; preds = %5818
  br label %5828

5828:                                             ; preds = %5827, %5808
  %5829 = load i32, ptr %855, align 4
  %5830 = shl i32 %5829, 1
  %5831 = getelementptr inbounds nuw %struct.float64, ptr %855, i32 0, i32 1
  %5832 = load i32, ptr %5831, align 4
  %5833 = load i32, ptr %856, align 4
  %5834 = shl i32 %5833, 1
  %5835 = getelementptr inbounds nuw %struct.float64, ptr %856, i32 0, i32 1
  %5836 = load i32, ptr %5835, align 4
  store i32 %5830, ptr %846, align 4
  store i32 %5832, ptr %847, align 4
  store i32 %5834, ptr %848, align 4
  store i32 %5836, ptr %849, align 4
  %5837 = load i32, ptr %846, align 4
  %5838 = load i32, ptr %848, align 4
  %5839 = icmp ult i32 %5837, %5838
  br i1 %5839, label %lt64.exit53, label %5840

5840:                                             ; preds = %5828
  %5841 = load i32, ptr %846, align 4
  %5842 = load i32, ptr %848, align 4
  %5843 = icmp eq i32 %5841, %5842
  br i1 %5843, label %5844, label %5848

5844:                                             ; preds = %5840
  %5845 = load i32, ptr %847, align 4
  %5846 = load i32, ptr %849, align 4
  %5847 = icmp ult i32 %5845, %5846
  br label %5848

5848:                                             ; preds = %5844, %5840
  %5849 = phi i1 [ false, %5840 ], [ %5847, %5844 ]
  br label %lt64.exit53

lt64.exit53:                                      ; preds = %5828, %5848
  %5850 = phi i1 [ true, %5828 ], [ %5849, %5848 ]
  %5851 = zext i1 %5850 to i32
  %5852 = icmp ne i32 %5851, 0
  br i1 %5852, label %5853, label %5854

5853:                                             ; preds = %lt64.exit53
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %854, ptr align 4 %856, i64 8, i1 false)
  br label %propagateFloat64NaN.exit51

5854:                                             ; preds = %lt64.exit53
  %5855 = load i32, ptr %856, align 4
  %5856 = shl i32 %5855, 1
  %5857 = getelementptr inbounds nuw %struct.float64, ptr %856, i32 0, i32 1
  %5858 = load i32, ptr %5857, align 4
  %5859 = load i32, ptr %855, align 4
  %5860 = shl i32 %5859, 1
  %5861 = getelementptr inbounds nuw %struct.float64, ptr %855, i32 0, i32 1
  %5862 = load i32, ptr %5861, align 4
  store i32 %5856, ptr %850, align 4
  store i32 %5858, ptr %851, align 4
  store i32 %5860, ptr %852, align 4
  store i32 %5862, ptr %853, align 4
  %5863 = load i32, ptr %850, align 4
  %5864 = load i32, ptr %852, align 4
  %5865 = icmp ult i32 %5863, %5864
  br i1 %5865, label %lt64.exit52, label %5866

5866:                                             ; preds = %5854
  %5867 = load i32, ptr %850, align 4
  %5868 = load i32, ptr %852, align 4
  %5869 = icmp eq i32 %5867, %5868
  br i1 %5869, label %5870, label %5874

5870:                                             ; preds = %5866
  %5871 = load i32, ptr %851, align 4
  %5872 = load i32, ptr %853, align 4
  %5873 = icmp ult i32 %5871, %5872
  br label %5874

5874:                                             ; preds = %5870, %5866
  %5875 = phi i1 [ false, %5866 ], [ %5873, %5870 ]
  br label %lt64.exit52

lt64.exit52:                                      ; preds = %5854, %5874
  %5876 = phi i1 [ true, %5854 ], [ %5875, %5874 ]
  %5877 = zext i1 %5876 to i32
  %5878 = icmp ne i32 %5877, 0
  br i1 %5878, label %5879, label %5880

5879:                                             ; preds = %lt64.exit52
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %854, ptr align 4 %855, i64 8, i1 false)
  br label %propagateFloat64NaN.exit51

5880:                                             ; preds = %lt64.exit52
  %5881 = load i32, ptr %855, align 4
  %5882 = load i32, ptr %856, align 4
  %5883 = icmp ult i32 %5881, %5882
  br i1 %5883, label %5884, label %5885

5884:                                             ; preds = %5880
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %854, ptr align 4 %855, i64 8, i1 false)
  br label %5886

5885:                                             ; preds = %5880
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %854, ptr align 4 %856, i64 8, i1 false)
  br label %5886

5886:                                             ; preds = %5885, %5884
  br label %propagateFloat64NaN.exit51

5887:                                             ; preds = %5815
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %854, ptr align 4 %856, i64 8, i1 false)
  br label %propagateFloat64NaN.exit51

propagateFloat64NaN.exit51:                       ; preds = %5814, %5826, %5853, %5879, %5886, %5887
  %5888 = load i64, ptr %854, align 4
  store i64 %5888, ptr %1249, align 4
  br label %float64_div.exit

5889:                                             ; preds = %5716
  %5890 = load i32, ptr %1256, align 4
  %5891 = icmp eq i32 %5890, 2047
  br i1 %5891, label %5892, label %6066

5892:                                             ; preds = %5889
  %5893 = load i32, ptr %1260, align 4
  %5894 = load i32, ptr %1261, align 4
  %5895 = or i32 %5893, %5894
  %5896 = icmp ne i32 %5895, 0
  br i1 %5896, label %5897, label %6065

5897:                                             ; preds = %5892
  %5898 = load i64, ptr %1250, align 4
  %5899 = load i64, ptr %1251, align 4
  store i64 %5898, ptr %875, align 4
  store i64 %5899, ptr %876, align 4
  %5900 = load i64, ptr %875, align 4
  store i64 %5900, ptr %861, align 4
  %5901 = load i32, ptr %861, align 4
  %5902 = shl i32 %5901, 1
  %5903 = icmp ule i32 -2097152, %5902
  br i1 %5903, label %5904, label %float64_is_nan.exit50

5904:                                             ; preds = %5897
  %5905 = getelementptr inbounds nuw %struct.float64, ptr %861, i32 0, i32 1
  %5906 = load i32, ptr %5905, align 4
  %5907 = icmp ne i32 %5906, 0
  br i1 %5907, label %5912, label %5908

5908:                                             ; preds = %5904
  %5909 = load i32, ptr %861, align 4
  %5910 = and i32 %5909, 1048575
  %5911 = icmp ne i32 %5910, 0
  br label %5912

5912:                                             ; preds = %5908, %5904
  %5913 = phi i1 [ true, %5904 ], [ %5911, %5908 ]
  br label %float64_is_nan.exit50

float64_is_nan.exit50:                            ; preds = %5897, %5912
  %5914 = phi i1 [ false, %5897 ], [ %5913, %5912 ]
  %5915 = zext i1 %5914 to i32
  store i32 %5915, ptr %877, align 4
  %5916 = load i64, ptr %875, align 4
  store i64 %5916, ptr %862, align 4
  %5917 = load i32, ptr %862, align 4
  %5918 = lshr i32 %5917, 19
  %5919 = and i32 %5918, 4095
  %5920 = icmp eq i32 %5919, 4094
  br i1 %5920, label %5921, label %float64_is_signaling_nan.exit49

5921:                                             ; preds = %float64_is_nan.exit50
  %5922 = getelementptr inbounds nuw %struct.float64, ptr %862, i32 0, i32 1
  %5923 = load i32, ptr %5922, align 4
  %5924 = icmp ne i32 %5923, 0
  br i1 %5924, label %5929, label %5925

5925:                                             ; preds = %5921
  %5926 = load i32, ptr %862, align 4
  %5927 = and i32 %5926, 524287
  %5928 = icmp ne i32 %5927, 0
  br label %5929

5929:                                             ; preds = %5925, %5921
  %5930 = phi i1 [ true, %5921 ], [ %5928, %5925 ]
  br label %float64_is_signaling_nan.exit49

float64_is_signaling_nan.exit49:                  ; preds = %float64_is_nan.exit50, %5929
  %5931 = phi i1 [ false, %float64_is_nan.exit50 ], [ %5930, %5929 ]
  %5932 = zext i1 %5931 to i32
  store i32 %5932, ptr %878, align 4
  %5933 = load i64, ptr %876, align 4
  store i64 %5933, ptr %863, align 4
  %5934 = load i32, ptr %863, align 4
  %5935 = shl i32 %5934, 1
  %5936 = icmp ule i32 -2097152, %5935
  br i1 %5936, label %5937, label %float64_is_nan.exit48

5937:                                             ; preds = %float64_is_signaling_nan.exit49
  %5938 = getelementptr inbounds nuw %struct.float64, ptr %863, i32 0, i32 1
  %5939 = load i32, ptr %5938, align 4
  %5940 = icmp ne i32 %5939, 0
  br i1 %5940, label %5945, label %5941

5941:                                             ; preds = %5937
  %5942 = load i32, ptr %863, align 4
  %5943 = and i32 %5942, 1048575
  %5944 = icmp ne i32 %5943, 0
  br label %5945

5945:                                             ; preds = %5941, %5937
  %5946 = phi i1 [ true, %5937 ], [ %5944, %5941 ]
  br label %float64_is_nan.exit48

float64_is_nan.exit48:                            ; preds = %float64_is_signaling_nan.exit49, %5945
  %5947 = phi i1 [ false, %float64_is_signaling_nan.exit49 ], [ %5946, %5945 ]
  %5948 = zext i1 %5947 to i32
  store i32 %5948, ptr %879, align 4
  %5949 = load i64, ptr %876, align 4
  store i64 %5949, ptr %864, align 4
  %5950 = load i32, ptr %864, align 4
  %5951 = lshr i32 %5950, 19
  %5952 = and i32 %5951, 4095
  %5953 = icmp eq i32 %5952, 4094
  br i1 %5953, label %5954, label %float64_is_signaling_nan.exit47

5954:                                             ; preds = %float64_is_nan.exit48
  %5955 = getelementptr inbounds nuw %struct.float64, ptr %864, i32 0, i32 1
  %5956 = load i32, ptr %5955, align 4
  %5957 = icmp ne i32 %5956, 0
  br i1 %5957, label %5962, label %5958

5958:                                             ; preds = %5954
  %5959 = load i32, ptr %864, align 4
  %5960 = and i32 %5959, 524287
  %5961 = icmp ne i32 %5960, 0
  br label %5962

5962:                                             ; preds = %5958, %5954
  %5963 = phi i1 [ true, %5954 ], [ %5961, %5958 ]
  br label %float64_is_signaling_nan.exit47

float64_is_signaling_nan.exit47:                  ; preds = %float64_is_nan.exit48, %5962
  %5964 = phi i1 [ false, %float64_is_nan.exit48 ], [ %5963, %5962 ]
  %5965 = zext i1 %5964 to i32
  store i32 %5965, ptr %880, align 4
  %5966 = load i32, ptr %875, align 4
  %5967 = or i32 %5966, 524288
  store i32 %5967, ptr %875, align 4
  %5968 = load i32, ptr %876, align 4
  %5969 = or i32 %5968, 524288
  store i32 %5969, ptr %876, align 4
  %5970 = load i32, ptr %878, align 4
  %5971 = load i32, ptr %880, align 4
  %5972 = or i32 %5970, %5971
  %5973 = icmp ne i32 %5972, 0
  br i1 %5973, label %5974, label %5978

5974:                                             ; preds = %float64_is_signaling_nan.exit47
  store i32 16, ptr %865, align 4
  %5975 = load i32, ptr %865, align 4
  %5976 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5977 = or i32 %5976, %5975
  store i32 %5977, ptr @movlite_inline_float_exception_flags, align 4
  br label %5978

5978:                                             ; preds = %5974, %float64_is_signaling_nan.exit47
  %5979 = load i32, ptr %878, align 4
  %5980 = icmp ne i32 %5979, 0
  br i1 %5980, label %5981, label %5991

5981:                                             ; preds = %5978
  %5982 = load i32, ptr %880, align 4
  %5983 = icmp ne i32 %5982, 0
  br i1 %5983, label %5984, label %5985

5984:                                             ; preds = %5981
  br label %6004

5985:                                             ; preds = %5981
  %5986 = load i32, ptr %879, align 4
  %5987 = icmp ne i32 %5986, 0
  br i1 %5987, label %5988, label %5989

5988:                                             ; preds = %5985
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %874, ptr align 4 %876, i64 8, i1 false)
  br label %5990

5989:                                             ; preds = %5985
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %874, ptr align 4 %875, i64 8, i1 false)
  br label %5990

5990:                                             ; preds = %5989, %5988
  br label %propagateFloat64NaN.exit44

5991:                                             ; preds = %5978
  %5992 = load i32, ptr %877, align 4
  %5993 = icmp ne i32 %5992, 0
  br i1 %5993, label %5994, label %6063

5994:                                             ; preds = %5991
  %5995 = load i32, ptr %880, align 4
  %5996 = load i32, ptr %879, align 4
  %5997 = icmp ne i32 %5996, 0
  %5998 = xor i1 %5997, true
  %5999 = zext i1 %5998 to i32
  %6000 = or i32 %5995, %5999
  %6001 = icmp ne i32 %6000, 0
  br i1 %6001, label %6002, label %6003

6002:                                             ; preds = %5994
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %874, ptr align 4 %875, i64 8, i1 false)
  br label %propagateFloat64NaN.exit44

6003:                                             ; preds = %5994
  br label %6004

6004:                                             ; preds = %6003, %5984
  %6005 = load i32, ptr %875, align 4
  %6006 = shl i32 %6005, 1
  %6007 = getelementptr inbounds nuw %struct.float64, ptr %875, i32 0, i32 1
  %6008 = load i32, ptr %6007, align 4
  %6009 = load i32, ptr %876, align 4
  %6010 = shl i32 %6009, 1
  %6011 = getelementptr inbounds nuw %struct.float64, ptr %876, i32 0, i32 1
  %6012 = load i32, ptr %6011, align 4
  store i32 %6006, ptr %866, align 4
  store i32 %6008, ptr %867, align 4
  store i32 %6010, ptr %868, align 4
  store i32 %6012, ptr %869, align 4
  %6013 = load i32, ptr %866, align 4
  %6014 = load i32, ptr %868, align 4
  %6015 = icmp ult i32 %6013, %6014
  br i1 %6015, label %lt64.exit46, label %6016

6016:                                             ; preds = %6004
  %6017 = load i32, ptr %866, align 4
  %6018 = load i32, ptr %868, align 4
  %6019 = icmp eq i32 %6017, %6018
  br i1 %6019, label %6020, label %6024

6020:                                             ; preds = %6016
  %6021 = load i32, ptr %867, align 4
  %6022 = load i32, ptr %869, align 4
  %6023 = icmp ult i32 %6021, %6022
  br label %6024

6024:                                             ; preds = %6020, %6016
  %6025 = phi i1 [ false, %6016 ], [ %6023, %6020 ]
  br label %lt64.exit46

lt64.exit46:                                      ; preds = %6004, %6024
  %6026 = phi i1 [ true, %6004 ], [ %6025, %6024 ]
  %6027 = zext i1 %6026 to i32
  %6028 = icmp ne i32 %6027, 0
  br i1 %6028, label %6029, label %6030

6029:                                             ; preds = %lt64.exit46
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %874, ptr align 4 %876, i64 8, i1 false)
  br label %propagateFloat64NaN.exit44

6030:                                             ; preds = %lt64.exit46
  %6031 = load i32, ptr %876, align 4
  %6032 = shl i32 %6031, 1
  %6033 = getelementptr inbounds nuw %struct.float64, ptr %876, i32 0, i32 1
  %6034 = load i32, ptr %6033, align 4
  %6035 = load i32, ptr %875, align 4
  %6036 = shl i32 %6035, 1
  %6037 = getelementptr inbounds nuw %struct.float64, ptr %875, i32 0, i32 1
  %6038 = load i32, ptr %6037, align 4
  store i32 %6032, ptr %870, align 4
  store i32 %6034, ptr %871, align 4
  store i32 %6036, ptr %872, align 4
  store i32 %6038, ptr %873, align 4
  %6039 = load i32, ptr %870, align 4
  %6040 = load i32, ptr %872, align 4
  %6041 = icmp ult i32 %6039, %6040
  br i1 %6041, label %lt64.exit45, label %6042

6042:                                             ; preds = %6030
  %6043 = load i32, ptr %870, align 4
  %6044 = load i32, ptr %872, align 4
  %6045 = icmp eq i32 %6043, %6044
  br i1 %6045, label %6046, label %6050

6046:                                             ; preds = %6042
  %6047 = load i32, ptr %871, align 4
  %6048 = load i32, ptr %873, align 4
  %6049 = icmp ult i32 %6047, %6048
  br label %6050

6050:                                             ; preds = %6046, %6042
  %6051 = phi i1 [ false, %6042 ], [ %6049, %6046 ]
  br label %lt64.exit45

lt64.exit45:                                      ; preds = %6030, %6050
  %6052 = phi i1 [ true, %6030 ], [ %6051, %6050 ]
  %6053 = zext i1 %6052 to i32
  %6054 = icmp ne i32 %6053, 0
  br i1 %6054, label %6055, label %6056

6055:                                             ; preds = %lt64.exit45
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %874, ptr align 4 %875, i64 8, i1 false)
  br label %propagateFloat64NaN.exit44

6056:                                             ; preds = %lt64.exit45
  %6057 = load i32, ptr %875, align 4
  %6058 = load i32, ptr %876, align 4
  %6059 = icmp ult i32 %6057, %6058
  br i1 %6059, label %6060, label %6061

6060:                                             ; preds = %6056
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %874, ptr align 4 %875, i64 8, i1 false)
  br label %6062

6061:                                             ; preds = %6056
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %874, ptr align 4 %876, i64 8, i1 false)
  br label %6062

6062:                                             ; preds = %6061, %6060
  br label %propagateFloat64NaN.exit44

6063:                                             ; preds = %5991
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %874, ptr align 4 %876, i64 8, i1 false)
  br label %propagateFloat64NaN.exit44

propagateFloat64NaN.exit44:                       ; preds = %5990, %6002, %6029, %6055, %6062, %6063
  %6064 = load i64, ptr %874, align 4
  store i64 %6064, ptr %1249, align 4
  br label %float64_div.exit

6065:                                             ; preds = %5892
  br label %6282

6066:                                             ; preds = %5889
  %6067 = load i32, ptr %1254, align 4
  store i32 %6067, ptr %882, align 4
  store i32 2047, ptr %883, align 4
  store i32 0, ptr %884, align 4
  store i32 0, ptr %885, align 4
  %6068 = load i32, ptr %885, align 4
  %6069 = getelementptr inbounds nuw %struct.float64, ptr %881, i32 0, i32 1
  store i32 %6068, ptr %6069, align 4
  %6070 = load i32, ptr %882, align 4
  %6071 = shl i32 %6070, 31
  %6072 = load i32, ptr %883, align 4
  %6073 = shl i32 %6072, 20
  %6074 = add i32 %6071, %6073
  %6075 = load i32, ptr %884, align 4
  %6076 = add i32 %6074, %6075
  store i32 %6076, ptr %881, align 4
  %6077 = load i64, ptr %881, align 4
  store i64 %6077, ptr %1249, align 4
  br label %float64_div.exit

6078:                                             ; preds = %int32_to_float64.exit
  %6079 = load i32, ptr %1256, align 4
  %6080 = icmp eq i32 %6079, 2047
  br i1 %6080, label %6081, label %6266

6081:                                             ; preds = %6078
  %6082 = load i32, ptr %1260, align 4
  %6083 = load i32, ptr %1261, align 4
  %6084 = or i32 %6082, %6083
  %6085 = icmp ne i32 %6084, 0
  br i1 %6085, label %6086, label %6254

6086:                                             ; preds = %6081
  %6087 = load i64, ptr %1250, align 4
  %6088 = load i64, ptr %1251, align 4
  store i64 %6087, ptr %900, align 4
  store i64 %6088, ptr %901, align 4
  %6089 = load i64, ptr %900, align 4
  store i64 %6089, ptr %886, align 4
  %6090 = load i32, ptr %886, align 4
  %6091 = shl i32 %6090, 1
  %6092 = icmp ule i32 -2097152, %6091
  br i1 %6092, label %6093, label %float64_is_nan.exit43

6093:                                             ; preds = %6086
  %6094 = getelementptr inbounds nuw %struct.float64, ptr %886, i32 0, i32 1
  %6095 = load i32, ptr %6094, align 4
  %6096 = icmp ne i32 %6095, 0
  br i1 %6096, label %6101, label %6097

6097:                                             ; preds = %6093
  %6098 = load i32, ptr %886, align 4
  %6099 = and i32 %6098, 1048575
  %6100 = icmp ne i32 %6099, 0
  br label %6101

6101:                                             ; preds = %6097, %6093
  %6102 = phi i1 [ true, %6093 ], [ %6100, %6097 ]
  br label %float64_is_nan.exit43

float64_is_nan.exit43:                            ; preds = %6086, %6101
  %6103 = phi i1 [ false, %6086 ], [ %6102, %6101 ]
  %6104 = zext i1 %6103 to i32
  store i32 %6104, ptr %902, align 4
  %6105 = load i64, ptr %900, align 4
  store i64 %6105, ptr %887, align 4
  %6106 = load i32, ptr %887, align 4
  %6107 = lshr i32 %6106, 19
  %6108 = and i32 %6107, 4095
  %6109 = icmp eq i32 %6108, 4094
  br i1 %6109, label %6110, label %float64_is_signaling_nan.exit42

6110:                                             ; preds = %float64_is_nan.exit43
  %6111 = getelementptr inbounds nuw %struct.float64, ptr %887, i32 0, i32 1
  %6112 = load i32, ptr %6111, align 4
  %6113 = icmp ne i32 %6112, 0
  br i1 %6113, label %6118, label %6114

6114:                                             ; preds = %6110
  %6115 = load i32, ptr %887, align 4
  %6116 = and i32 %6115, 524287
  %6117 = icmp ne i32 %6116, 0
  br label %6118

6118:                                             ; preds = %6114, %6110
  %6119 = phi i1 [ true, %6110 ], [ %6117, %6114 ]
  br label %float64_is_signaling_nan.exit42

float64_is_signaling_nan.exit42:                  ; preds = %float64_is_nan.exit43, %6118
  %6120 = phi i1 [ false, %float64_is_nan.exit43 ], [ %6119, %6118 ]
  %6121 = zext i1 %6120 to i32
  store i32 %6121, ptr %903, align 4
  %6122 = load i64, ptr %901, align 4
  store i64 %6122, ptr %888, align 4
  %6123 = load i32, ptr %888, align 4
  %6124 = shl i32 %6123, 1
  %6125 = icmp ule i32 -2097152, %6124
  br i1 %6125, label %6126, label %float64_is_nan.exit41

6126:                                             ; preds = %float64_is_signaling_nan.exit42
  %6127 = getelementptr inbounds nuw %struct.float64, ptr %888, i32 0, i32 1
  %6128 = load i32, ptr %6127, align 4
  %6129 = icmp ne i32 %6128, 0
  br i1 %6129, label %6134, label %6130

6130:                                             ; preds = %6126
  %6131 = load i32, ptr %888, align 4
  %6132 = and i32 %6131, 1048575
  %6133 = icmp ne i32 %6132, 0
  br label %6134

6134:                                             ; preds = %6130, %6126
  %6135 = phi i1 [ true, %6126 ], [ %6133, %6130 ]
  br label %float64_is_nan.exit41

float64_is_nan.exit41:                            ; preds = %float64_is_signaling_nan.exit42, %6134
  %6136 = phi i1 [ false, %float64_is_signaling_nan.exit42 ], [ %6135, %6134 ]
  %6137 = zext i1 %6136 to i32
  store i32 %6137, ptr %904, align 4
  %6138 = load i64, ptr %901, align 4
  store i64 %6138, ptr %889, align 4
  %6139 = load i32, ptr %889, align 4
  %6140 = lshr i32 %6139, 19
  %6141 = and i32 %6140, 4095
  %6142 = icmp eq i32 %6141, 4094
  br i1 %6142, label %6143, label %float64_is_signaling_nan.exit40

6143:                                             ; preds = %float64_is_nan.exit41
  %6144 = getelementptr inbounds nuw %struct.float64, ptr %889, i32 0, i32 1
  %6145 = load i32, ptr %6144, align 4
  %6146 = icmp ne i32 %6145, 0
  br i1 %6146, label %6151, label %6147

6147:                                             ; preds = %6143
  %6148 = load i32, ptr %889, align 4
  %6149 = and i32 %6148, 524287
  %6150 = icmp ne i32 %6149, 0
  br label %6151

6151:                                             ; preds = %6147, %6143
  %6152 = phi i1 [ true, %6143 ], [ %6150, %6147 ]
  br label %float64_is_signaling_nan.exit40

float64_is_signaling_nan.exit40:                  ; preds = %float64_is_nan.exit41, %6151
  %6153 = phi i1 [ false, %float64_is_nan.exit41 ], [ %6152, %6151 ]
  %6154 = zext i1 %6153 to i32
  store i32 %6154, ptr %905, align 4
  %6155 = load i32, ptr %900, align 4
  %6156 = or i32 %6155, 524288
  store i32 %6156, ptr %900, align 4
  %6157 = load i32, ptr %901, align 4
  %6158 = or i32 %6157, 524288
  store i32 %6158, ptr %901, align 4
  %6159 = load i32, ptr %903, align 4
  %6160 = load i32, ptr %905, align 4
  %6161 = or i32 %6159, %6160
  %6162 = icmp ne i32 %6161, 0
  br i1 %6162, label %6163, label %6167

6163:                                             ; preds = %float64_is_signaling_nan.exit40
  store i32 16, ptr %890, align 4
  %6164 = load i32, ptr %890, align 4
  %6165 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6166 = or i32 %6165, %6164
  store i32 %6166, ptr @movlite_inline_float_exception_flags, align 4
  br label %6167

6167:                                             ; preds = %6163, %float64_is_signaling_nan.exit40
  %6168 = load i32, ptr %903, align 4
  %6169 = icmp ne i32 %6168, 0
  br i1 %6169, label %6170, label %6180

6170:                                             ; preds = %6167
  %6171 = load i32, ptr %905, align 4
  %6172 = icmp ne i32 %6171, 0
  br i1 %6172, label %6173, label %6174

6173:                                             ; preds = %6170
  br label %6193

6174:                                             ; preds = %6170
  %6175 = load i32, ptr %904, align 4
  %6176 = icmp ne i32 %6175, 0
  br i1 %6176, label %6177, label %6178

6177:                                             ; preds = %6174
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %899, ptr align 4 %901, i64 8, i1 false)
  br label %6179

6178:                                             ; preds = %6174
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %899, ptr align 4 %900, i64 8, i1 false)
  br label %6179

6179:                                             ; preds = %6178, %6177
  br label %propagateFloat64NaN.exit37

6180:                                             ; preds = %6167
  %6181 = load i32, ptr %902, align 4
  %6182 = icmp ne i32 %6181, 0
  br i1 %6182, label %6183, label %6252

6183:                                             ; preds = %6180
  %6184 = load i32, ptr %905, align 4
  %6185 = load i32, ptr %904, align 4
  %6186 = icmp ne i32 %6185, 0
  %6187 = xor i1 %6186, true
  %6188 = zext i1 %6187 to i32
  %6189 = or i32 %6184, %6188
  %6190 = icmp ne i32 %6189, 0
  br i1 %6190, label %6191, label %6192

6191:                                             ; preds = %6183
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %899, ptr align 4 %900, i64 8, i1 false)
  br label %propagateFloat64NaN.exit37

6192:                                             ; preds = %6183
  br label %6193

6193:                                             ; preds = %6192, %6173
  %6194 = load i32, ptr %900, align 4
  %6195 = shl i32 %6194, 1
  %6196 = getelementptr inbounds nuw %struct.float64, ptr %900, i32 0, i32 1
  %6197 = load i32, ptr %6196, align 4
  %6198 = load i32, ptr %901, align 4
  %6199 = shl i32 %6198, 1
  %6200 = getelementptr inbounds nuw %struct.float64, ptr %901, i32 0, i32 1
  %6201 = load i32, ptr %6200, align 4
  store i32 %6195, ptr %891, align 4
  store i32 %6197, ptr %892, align 4
  store i32 %6199, ptr %893, align 4
  store i32 %6201, ptr %894, align 4
  %6202 = load i32, ptr %891, align 4
  %6203 = load i32, ptr %893, align 4
  %6204 = icmp ult i32 %6202, %6203
  br i1 %6204, label %lt64.exit39, label %6205

6205:                                             ; preds = %6193
  %6206 = load i32, ptr %891, align 4
  %6207 = load i32, ptr %893, align 4
  %6208 = icmp eq i32 %6206, %6207
  br i1 %6208, label %6209, label %6213

6209:                                             ; preds = %6205
  %6210 = load i32, ptr %892, align 4
  %6211 = load i32, ptr %894, align 4
  %6212 = icmp ult i32 %6210, %6211
  br label %6213

6213:                                             ; preds = %6209, %6205
  %6214 = phi i1 [ false, %6205 ], [ %6212, %6209 ]
  br label %lt64.exit39

lt64.exit39:                                      ; preds = %6193, %6213
  %6215 = phi i1 [ true, %6193 ], [ %6214, %6213 ]
  %6216 = zext i1 %6215 to i32
  %6217 = icmp ne i32 %6216, 0
  br i1 %6217, label %6218, label %6219

6218:                                             ; preds = %lt64.exit39
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %899, ptr align 4 %901, i64 8, i1 false)
  br label %propagateFloat64NaN.exit37

6219:                                             ; preds = %lt64.exit39
  %6220 = load i32, ptr %901, align 4
  %6221 = shl i32 %6220, 1
  %6222 = getelementptr inbounds nuw %struct.float64, ptr %901, i32 0, i32 1
  %6223 = load i32, ptr %6222, align 4
  %6224 = load i32, ptr %900, align 4
  %6225 = shl i32 %6224, 1
  %6226 = getelementptr inbounds nuw %struct.float64, ptr %900, i32 0, i32 1
  %6227 = load i32, ptr %6226, align 4
  store i32 %6221, ptr %895, align 4
  store i32 %6223, ptr %896, align 4
  store i32 %6225, ptr %897, align 4
  store i32 %6227, ptr %898, align 4
  %6228 = load i32, ptr %895, align 4
  %6229 = load i32, ptr %897, align 4
  %6230 = icmp ult i32 %6228, %6229
  br i1 %6230, label %lt64.exit38, label %6231

6231:                                             ; preds = %6219
  %6232 = load i32, ptr %895, align 4
  %6233 = load i32, ptr %897, align 4
  %6234 = icmp eq i32 %6232, %6233
  br i1 %6234, label %6235, label %6239

6235:                                             ; preds = %6231
  %6236 = load i32, ptr %896, align 4
  %6237 = load i32, ptr %898, align 4
  %6238 = icmp ult i32 %6236, %6237
  br label %6239

6239:                                             ; preds = %6235, %6231
  %6240 = phi i1 [ false, %6231 ], [ %6238, %6235 ]
  br label %lt64.exit38

lt64.exit38:                                      ; preds = %6219, %6239
  %6241 = phi i1 [ true, %6219 ], [ %6240, %6239 ]
  %6242 = zext i1 %6241 to i32
  %6243 = icmp ne i32 %6242, 0
  br i1 %6243, label %6244, label %6245

6244:                                             ; preds = %lt64.exit38
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %899, ptr align 4 %900, i64 8, i1 false)
  br label %propagateFloat64NaN.exit37

6245:                                             ; preds = %lt64.exit38
  %6246 = load i32, ptr %900, align 4
  %6247 = load i32, ptr %901, align 4
  %6248 = icmp ult i32 %6246, %6247
  br i1 %6248, label %6249, label %6250

6249:                                             ; preds = %6245
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %899, ptr align 4 %900, i64 8, i1 false)
  br label %6251

6250:                                             ; preds = %6245
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %899, ptr align 4 %901, i64 8, i1 false)
  br label %6251

6251:                                             ; preds = %6250, %6249
  br label %propagateFloat64NaN.exit37

6252:                                             ; preds = %6180
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %899, ptr align 4 %901, i64 8, i1 false)
  br label %propagateFloat64NaN.exit37

propagateFloat64NaN.exit37:                       ; preds = %6179, %6191, %6218, %6244, %6251, %6252
  %6253 = load i64, ptr %899, align 4
  store i64 %6253, ptr %1249, align 4
  br label %float64_div.exit

6254:                                             ; preds = %6081
  %6255 = load i32, ptr %1254, align 4
  store i32 %6255, ptr %907, align 4
  store i32 0, ptr %908, align 4
  store i32 0, ptr %909, align 4
  store i32 0, ptr %910, align 4
  %6256 = load i32, ptr %910, align 4
  %6257 = getelementptr inbounds nuw %struct.float64, ptr %906, i32 0, i32 1
  store i32 %6256, ptr %6257, align 4
  %6258 = load i32, ptr %907, align 4
  %6259 = shl i32 %6258, 31
  %6260 = load i32, ptr %908, align 4
  %6261 = shl i32 %6260, 20
  %6262 = add i32 %6259, %6261
  %6263 = load i32, ptr %909, align 4
  %6264 = add i32 %6262, %6263
  store i32 %6264, ptr %906, align 4
  %6265 = load i64, ptr %906, align 4
  store i64 %6265, ptr %1249, align 4
  br label %float64_div.exit

6266:                                             ; preds = %6078
  %6267 = load i32, ptr %1256, align 4
  %6268 = icmp eq i32 %6267, 0
  br i1 %6268, label %6269, label %6411

6269:                                             ; preds = %6266
  %6270 = load i32, ptr %1260, align 4
  %6271 = load i32, ptr %1261, align 4
  %6272 = or i32 %6270, %6271
  %6273 = icmp eq i32 %6272, 0
  br i1 %6273, label %6274, label %6302

6274:                                             ; preds = %6269
  %6275 = load i32, ptr %1255, align 4
  %6276 = load i32, ptr %1258, align 4
  %6277 = or i32 %6275, %6276
  %6278 = load i32, ptr %1259, align 4
  %6279 = or i32 %6277, %6278
  %6280 = icmp eq i32 %6279, 0
  br i1 %6280, label %6281, label %6287

6281:                                             ; preds = %6274
  br label %6282

6282:                                             ; preds = %6281, %6065
  store i32 16, ptr %911, align 4
  %6283 = load i32, ptr %911, align 4
  %6284 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6285 = or i32 %6284, %6283
  store i32 %6285, ptr @movlite_inline_float_exception_flags, align 4
  %6286 = getelementptr inbounds nuw %struct.float64, ptr %1273, i32 0, i32 1
  store i32 0, ptr %6286, align 4
  store i32 -524288, ptr %1273, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1249, ptr align 4 %1273, i64 8, i1 false)
  br label %float64_div.exit

6287:                                             ; preds = %6274
  store i32 8, ptr %912, align 4
  %6288 = load i32, ptr %912, align 4
  %6289 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6290 = or i32 %6289, %6288
  store i32 %6290, ptr @movlite_inline_float_exception_flags, align 4
  %6291 = load i32, ptr %1254, align 4
  store i32 %6291, ptr %914, align 4
  store i32 2047, ptr %915, align 4
  store i32 0, ptr %916, align 4
  store i32 0, ptr %917, align 4
  %6292 = load i32, ptr %917, align 4
  %6293 = getelementptr inbounds nuw %struct.float64, ptr %913, i32 0, i32 1
  store i32 %6292, ptr %6293, align 4
  %6294 = load i32, ptr %914, align 4
  %6295 = shl i32 %6294, 31
  %6296 = load i32, ptr %915, align 4
  %6297 = shl i32 %6296, 20
  %6298 = add i32 %6295, %6297
  %6299 = load i32, ptr %916, align 4
  %6300 = add i32 %6298, %6299
  store i32 %6300, ptr %913, align 4
  %6301 = load i64, ptr %913, align 4
  store i64 %6301, ptr %1249, align 4
  br label %float64_div.exit

6302:                                             ; preds = %6269
  %6303 = load i32, ptr %1260, align 4
  %6304 = load i32, ptr %1261, align 4
  store i32 %6303, ptr %927, align 4
  store i32 %6304, ptr %928, align 4
  store ptr %1256, ptr %929, align 8
  store ptr %1260, ptr %930, align 8
  store ptr %1261, ptr %931, align 8
  %6305 = load i32, ptr %927, align 4
  %6306 = icmp eq i32 %6305, 0
  br i1 %6306, label %6307, label %6357

6307:                                             ; preds = %6302
  %6308 = load i32, ptr %928, align 4
  store i32 %6308, ptr %918, align 4
  store i32 0, ptr %919, align 4
  %6309 = load i32, ptr %918, align 4
  %6310 = icmp ult i32 %6309, 65536
  br i1 %6310, label %6311, label %6316

6311:                                             ; preds = %6307
  %6312 = load i32, ptr %919, align 4
  %6313 = add nsw i32 %6312, 16
  store i32 %6313, ptr %919, align 4
  %6314 = load i32, ptr %918, align 4
  %6315 = shl i32 %6314, 16
  store i32 %6315, ptr %918, align 4
  br label %6316

6316:                                             ; preds = %6311, %6307
  %6317 = load i32, ptr %918, align 4
  %6318 = icmp ult i32 %6317, 16777216
  br i1 %6318, label %6319, label %countLeadingZeros32.exit36

6319:                                             ; preds = %6316
  %6320 = load i32, ptr %919, align 4
  %6321 = add nsw i32 %6320, 8
  store i32 %6321, ptr %919, align 4
  %6322 = load i32, ptr %918, align 4
  %6323 = shl i32 %6322, 8
  store i32 %6323, ptr %918, align 4
  br label %countLeadingZeros32.exit36

countLeadingZeros32.exit36:                       ; preds = %6316, %6319
  %6324 = load i32, ptr %918, align 4
  %6325 = lshr i32 %6324, 24
  %6326 = zext i32 %6325 to i64
  %6327 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %6326
  %6328 = load i32, ptr %6327, align 4
  %6329 = load i32, ptr %919, align 4
  %6330 = add nsw i32 %6329, %6328
  store i32 %6330, ptr %919, align 4
  %6331 = load i32, ptr %919, align 4
  %6332 = sub nsw i32 %6331, 11
  store i32 %6332, ptr %932, align 4
  %6333 = load i32, ptr %932, align 4
  %6334 = icmp slt i32 %6333, 0
  br i1 %6334, label %6335, label %6346

6335:                                             ; preds = %countLeadingZeros32.exit36
  %6336 = load i32, ptr %928, align 4
  %6337 = load i32, ptr %932, align 4
  %6338 = sub nsw i32 0, %6337
  %6339 = lshr i32 %6336, %6338
  %6340 = load ptr, ptr %930, align 8
  store i32 %6339, ptr %6340, align 4
  %6341 = load i32, ptr %928, align 4
  %6342 = load i32, ptr %932, align 4
  %6343 = and i32 %6342, 31
  %6344 = shl i32 %6341, %6343
  %6345 = load ptr, ptr %931, align 8
  store i32 %6344, ptr %6345, align 4
  br label %6352

6346:                                             ; preds = %countLeadingZeros32.exit36
  %6347 = load i32, ptr %928, align 4
  %6348 = load i32, ptr %932, align 4
  %6349 = shl i32 %6347, %6348
  %6350 = load ptr, ptr %930, align 8
  store i32 %6349, ptr %6350, align 4
  %6351 = load ptr, ptr %931, align 8
  store i32 0, ptr %6351, align 4
  br label %6352

6352:                                             ; preds = %6346, %6335
  %6353 = load i32, ptr %932, align 4
  %6354 = sub nsw i32 0, %6353
  %6355 = sub nsw i32 %6354, 31
  %6356 = load ptr, ptr %929, align 8
  store i32 %6355, ptr %6356, align 4
  br label %normalizeFloat64Subnormal.exit33

6357:                                             ; preds = %6302
  %6358 = load i32, ptr %927, align 4
  store i32 %6358, ptr %920, align 4
  store i32 0, ptr %921, align 4
  %6359 = load i32, ptr %920, align 4
  %6360 = icmp ult i32 %6359, 65536
  br i1 %6360, label %6361, label %6366

6361:                                             ; preds = %6357
  %6362 = load i32, ptr %921, align 4
  %6363 = add nsw i32 %6362, 16
  store i32 %6363, ptr %921, align 4
  %6364 = load i32, ptr %920, align 4
  %6365 = shl i32 %6364, 16
  store i32 %6365, ptr %920, align 4
  br label %6366

6366:                                             ; preds = %6361, %6357
  %6367 = load i32, ptr %920, align 4
  %6368 = icmp ult i32 %6367, 16777216
  br i1 %6368, label %6369, label %countLeadingZeros32.exit35

6369:                                             ; preds = %6366
  %6370 = load i32, ptr %921, align 4
  %6371 = add nsw i32 %6370, 8
  store i32 %6371, ptr %921, align 4
  %6372 = load i32, ptr %920, align 4
  %6373 = shl i32 %6372, 8
  store i32 %6373, ptr %920, align 4
  br label %countLeadingZeros32.exit35

countLeadingZeros32.exit35:                       ; preds = %6366, %6369
  %6374 = load i32, ptr %920, align 4
  %6375 = lshr i32 %6374, 24
  %6376 = zext i32 %6375 to i64
  %6377 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %6376
  %6378 = load i32, ptr %6377, align 4
  %6379 = load i32, ptr %921, align 4
  %6380 = add nsw i32 %6379, %6378
  store i32 %6380, ptr %921, align 4
  %6381 = load i32, ptr %921, align 4
  %6382 = sub nsw i32 %6381, 11
  store i32 %6382, ptr %932, align 4
  %6383 = load i32, ptr %927, align 4
  %6384 = load i32, ptr %928, align 4
  %6385 = load i32, ptr %932, align 4
  %6386 = load ptr, ptr %930, align 8
  %6387 = load ptr, ptr %931, align 8
  store i32 %6383, ptr %922, align 4
  store i32 %6384, ptr %923, align 4
  store i32 %6385, ptr %924, align 4
  store ptr %6386, ptr %925, align 8
  store ptr %6387, ptr %926, align 8
  %6388 = load i32, ptr %923, align 4
  %6389 = load i32, ptr %924, align 4
  %6390 = shl i32 %6388, %6389
  %6391 = load ptr, ptr %926, align 8
  store i32 %6390, ptr %6391, align 4
  %6392 = load i32, ptr %924, align 4
  %6393 = icmp eq i32 %6392, 0
  br i1 %6393, label %6394, label %6396

6394:                                             ; preds = %countLeadingZeros32.exit35
  %6395 = load i32, ptr %922, align 4
  br label %shortShift64Left.exit34

6396:                                             ; preds = %countLeadingZeros32.exit35
  %6397 = load i32, ptr %922, align 4
  %6398 = load i32, ptr %924, align 4
  %6399 = shl i32 %6397, %6398
  %6400 = load i32, ptr %923, align 4
  %6401 = load i32, ptr %924, align 4
  %6402 = sub nsw i32 0, %6401
  %6403 = and i32 %6402, 31
  %6404 = lshr i32 %6400, %6403
  %6405 = or i32 %6399, %6404
  br label %shortShift64Left.exit34

shortShift64Left.exit34:                          ; preds = %6394, %6396
  %6406 = phi i32 [ %6395, %6394 ], [ %6405, %6396 ]
  %6407 = load ptr, ptr %925, align 8
  store i32 %6406, ptr %6407, align 4
  %6408 = load i32, ptr %932, align 4
  %6409 = sub nsw i32 1, %6408
  %6410 = load ptr, ptr %929, align 8
  store i32 %6409, ptr %6410, align 4
  br label %normalizeFloat64Subnormal.exit33

normalizeFloat64Subnormal.exit33:                 ; preds = %6352, %shortShift64Left.exit34
  br label %6411

6411:                                             ; preds = %normalizeFloat64Subnormal.exit33, %6266
  %6412 = load i32, ptr %1255, align 4
  %6413 = icmp eq i32 %6412, 0
  br i1 %6413, label %6414, label %6540

6414:                                             ; preds = %6411
  %6415 = load i32, ptr %1258, align 4
  %6416 = load i32, ptr %1259, align 4
  %6417 = or i32 %6415, %6416
  %6418 = icmp eq i32 %6417, 0
  br i1 %6418, label %6419, label %6431

6419:                                             ; preds = %6414
  %6420 = load i32, ptr %1254, align 4
  store i32 %6420, ptr %934, align 4
  store i32 0, ptr %935, align 4
  store i32 0, ptr %936, align 4
  store i32 0, ptr %937, align 4
  %6421 = load i32, ptr %937, align 4
  %6422 = getelementptr inbounds nuw %struct.float64, ptr %933, i32 0, i32 1
  store i32 %6421, ptr %6422, align 4
  %6423 = load i32, ptr %934, align 4
  %6424 = shl i32 %6423, 31
  %6425 = load i32, ptr %935, align 4
  %6426 = shl i32 %6425, 20
  %6427 = add i32 %6424, %6426
  %6428 = load i32, ptr %936, align 4
  %6429 = add i32 %6427, %6428
  store i32 %6429, ptr %933, align 4
  %6430 = load i64, ptr %933, align 4
  store i64 %6430, ptr %1249, align 4
  br label %float64_div.exit

6431:                                             ; preds = %6414
  %6432 = load i32, ptr %1258, align 4
  %6433 = load i32, ptr %1259, align 4
  store i32 %6432, ptr %947, align 4
  store i32 %6433, ptr %948, align 4
  store ptr %1255, ptr %949, align 8
  store ptr %1258, ptr %950, align 8
  store ptr %1259, ptr %951, align 8
  %6434 = load i32, ptr %947, align 4
  %6435 = icmp eq i32 %6434, 0
  br i1 %6435, label %6436, label %6486

6436:                                             ; preds = %6431
  %6437 = load i32, ptr %948, align 4
  store i32 %6437, ptr %938, align 4
  store i32 0, ptr %939, align 4
  %6438 = load i32, ptr %938, align 4
  %6439 = icmp ult i32 %6438, 65536
  br i1 %6439, label %6440, label %6445

6440:                                             ; preds = %6436
  %6441 = load i32, ptr %939, align 4
  %6442 = add nsw i32 %6441, 16
  store i32 %6442, ptr %939, align 4
  %6443 = load i32, ptr %938, align 4
  %6444 = shl i32 %6443, 16
  store i32 %6444, ptr %938, align 4
  br label %6445

6445:                                             ; preds = %6440, %6436
  %6446 = load i32, ptr %938, align 4
  %6447 = icmp ult i32 %6446, 16777216
  br i1 %6447, label %6448, label %countLeadingZeros32.exit32

6448:                                             ; preds = %6445
  %6449 = load i32, ptr %939, align 4
  %6450 = add nsw i32 %6449, 8
  store i32 %6450, ptr %939, align 4
  %6451 = load i32, ptr %938, align 4
  %6452 = shl i32 %6451, 8
  store i32 %6452, ptr %938, align 4
  br label %countLeadingZeros32.exit32

countLeadingZeros32.exit32:                       ; preds = %6445, %6448
  %6453 = load i32, ptr %938, align 4
  %6454 = lshr i32 %6453, 24
  %6455 = zext i32 %6454 to i64
  %6456 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %6455
  %6457 = load i32, ptr %6456, align 4
  %6458 = load i32, ptr %939, align 4
  %6459 = add nsw i32 %6458, %6457
  store i32 %6459, ptr %939, align 4
  %6460 = load i32, ptr %939, align 4
  %6461 = sub nsw i32 %6460, 11
  store i32 %6461, ptr %952, align 4
  %6462 = load i32, ptr %952, align 4
  %6463 = icmp slt i32 %6462, 0
  br i1 %6463, label %6464, label %6475

6464:                                             ; preds = %countLeadingZeros32.exit32
  %6465 = load i32, ptr %948, align 4
  %6466 = load i32, ptr %952, align 4
  %6467 = sub nsw i32 0, %6466
  %6468 = lshr i32 %6465, %6467
  %6469 = load ptr, ptr %950, align 8
  store i32 %6468, ptr %6469, align 4
  %6470 = load i32, ptr %948, align 4
  %6471 = load i32, ptr %952, align 4
  %6472 = and i32 %6471, 31
  %6473 = shl i32 %6470, %6472
  %6474 = load ptr, ptr %951, align 8
  store i32 %6473, ptr %6474, align 4
  br label %6481

6475:                                             ; preds = %countLeadingZeros32.exit32
  %6476 = load i32, ptr %948, align 4
  %6477 = load i32, ptr %952, align 4
  %6478 = shl i32 %6476, %6477
  %6479 = load ptr, ptr %950, align 8
  store i32 %6478, ptr %6479, align 4
  %6480 = load ptr, ptr %951, align 8
  store i32 0, ptr %6480, align 4
  br label %6481

6481:                                             ; preds = %6475, %6464
  %6482 = load i32, ptr %952, align 4
  %6483 = sub nsw i32 0, %6482
  %6484 = sub nsw i32 %6483, 31
  %6485 = load ptr, ptr %949, align 8
  store i32 %6484, ptr %6485, align 4
  br label %normalizeFloat64Subnormal.exit29

6486:                                             ; preds = %6431
  %6487 = load i32, ptr %947, align 4
  store i32 %6487, ptr %940, align 4
  store i32 0, ptr %941, align 4
  %6488 = load i32, ptr %940, align 4
  %6489 = icmp ult i32 %6488, 65536
  br i1 %6489, label %6490, label %6495

6490:                                             ; preds = %6486
  %6491 = load i32, ptr %941, align 4
  %6492 = add nsw i32 %6491, 16
  store i32 %6492, ptr %941, align 4
  %6493 = load i32, ptr %940, align 4
  %6494 = shl i32 %6493, 16
  store i32 %6494, ptr %940, align 4
  br label %6495

6495:                                             ; preds = %6490, %6486
  %6496 = load i32, ptr %940, align 4
  %6497 = icmp ult i32 %6496, 16777216
  br i1 %6497, label %6498, label %countLeadingZeros32.exit31

6498:                                             ; preds = %6495
  %6499 = load i32, ptr %941, align 4
  %6500 = add nsw i32 %6499, 8
  store i32 %6500, ptr %941, align 4
  %6501 = load i32, ptr %940, align 4
  %6502 = shl i32 %6501, 8
  store i32 %6502, ptr %940, align 4
  br label %countLeadingZeros32.exit31

countLeadingZeros32.exit31:                       ; preds = %6495, %6498
  %6503 = load i32, ptr %940, align 4
  %6504 = lshr i32 %6503, 24
  %6505 = zext i32 %6504 to i64
  %6506 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %6505
  %6507 = load i32, ptr %6506, align 4
  %6508 = load i32, ptr %941, align 4
  %6509 = add nsw i32 %6508, %6507
  store i32 %6509, ptr %941, align 4
  %6510 = load i32, ptr %941, align 4
  %6511 = sub nsw i32 %6510, 11
  store i32 %6511, ptr %952, align 4
  %6512 = load i32, ptr %947, align 4
  %6513 = load i32, ptr %948, align 4
  %6514 = load i32, ptr %952, align 4
  %6515 = load ptr, ptr %950, align 8
  %6516 = load ptr, ptr %951, align 8
  store i32 %6512, ptr %942, align 4
  store i32 %6513, ptr %943, align 4
  store i32 %6514, ptr %944, align 4
  store ptr %6515, ptr %945, align 8
  store ptr %6516, ptr %946, align 8
  %6517 = load i32, ptr %943, align 4
  %6518 = load i32, ptr %944, align 4
  %6519 = shl i32 %6517, %6518
  %6520 = load ptr, ptr %946, align 8
  store i32 %6519, ptr %6520, align 4
  %6521 = load i32, ptr %944, align 4
  %6522 = icmp eq i32 %6521, 0
  br i1 %6522, label %6523, label %6525

6523:                                             ; preds = %countLeadingZeros32.exit31
  %6524 = load i32, ptr %942, align 4
  br label %shortShift64Left.exit30

6525:                                             ; preds = %countLeadingZeros32.exit31
  %6526 = load i32, ptr %942, align 4
  %6527 = load i32, ptr %944, align 4
  %6528 = shl i32 %6526, %6527
  %6529 = load i32, ptr %943, align 4
  %6530 = load i32, ptr %944, align 4
  %6531 = sub nsw i32 0, %6530
  %6532 = and i32 %6531, 31
  %6533 = lshr i32 %6529, %6532
  %6534 = or i32 %6528, %6533
  br label %shortShift64Left.exit30

shortShift64Left.exit30:                          ; preds = %6523, %6525
  %6535 = phi i32 [ %6524, %6523 ], [ %6534, %6525 ]
  %6536 = load ptr, ptr %945, align 8
  store i32 %6535, ptr %6536, align 4
  %6537 = load i32, ptr %952, align 4
  %6538 = sub nsw i32 1, %6537
  %6539 = load ptr, ptr %949, align 8
  store i32 %6538, ptr %6539, align 4
  br label %normalizeFloat64Subnormal.exit29

normalizeFloat64Subnormal.exit29:                 ; preds = %6481, %shortShift64Left.exit30
  br label %6540

6540:                                             ; preds = %normalizeFloat64Subnormal.exit29, %6411
  %6541 = load i32, ptr %1255, align 4
  %6542 = load i32, ptr %1256, align 4
  %6543 = sub nsw i32 %6541, %6542
  %6544 = add nsw i32 %6543, 1021
  store i32 %6544, ptr %1257, align 4
  %6545 = load i32, ptr %1258, align 4
  %6546 = or i32 %6545, 1048576
  %6547 = load i32, ptr %1259, align 4
  store i32 %6546, ptr %953, align 4
  store i32 %6547, ptr %954, align 4
  store i32 11, ptr %955, align 4
  store ptr %1258, ptr %956, align 8
  store ptr %1259, ptr %957, align 8
  %6548 = load i32, ptr %954, align 4
  %6549 = load i32, ptr %955, align 4
  %6550 = shl i32 %6548, %6549
  %6551 = load ptr, ptr %957, align 8
  store i32 %6550, ptr %6551, align 4
  %6552 = load i32, ptr %955, align 4
  %6553 = icmp eq i32 %6552, 0
  br i1 %6553, label %6554, label %6556

6554:                                             ; preds = %6540
  %6555 = load i32, ptr %953, align 4
  br label %shortShift64Left.exit28

6556:                                             ; preds = %6540
  %6557 = load i32, ptr %953, align 4
  %6558 = load i32, ptr %955, align 4
  %6559 = shl i32 %6557, %6558
  %6560 = load i32, ptr %954, align 4
  %6561 = load i32, ptr %955, align 4
  %6562 = sub nsw i32 0, %6561
  %6563 = and i32 %6562, 31
  %6564 = lshr i32 %6560, %6563
  %6565 = or i32 %6559, %6564
  br label %shortShift64Left.exit28

shortShift64Left.exit28:                          ; preds = %6554, %6556
  %6566 = phi i32 [ %6555, %6554 ], [ %6565, %6556 ]
  %6567 = load ptr, ptr %956, align 8
  store i32 %6566, ptr %6567, align 4
  %6568 = load i32, ptr %1260, align 4
  %6569 = or i32 %6568, 1048576
  %6570 = load i32, ptr %1261, align 4
  store i32 %6569, ptr %958, align 4
  store i32 %6570, ptr %959, align 4
  store i32 11, ptr %960, align 4
  store ptr %1260, ptr %961, align 8
  store ptr %1261, ptr %962, align 8
  %6571 = load i32, ptr %959, align 4
  %6572 = load i32, ptr %960, align 4
  %6573 = shl i32 %6571, %6572
  %6574 = load ptr, ptr %962, align 8
  store i32 %6573, ptr %6574, align 4
  %6575 = load i32, ptr %960, align 4
  %6576 = icmp eq i32 %6575, 0
  br i1 %6576, label %6577, label %6579

6577:                                             ; preds = %shortShift64Left.exit28
  %6578 = load i32, ptr %958, align 4
  br label %shortShift64Left.exit27

6579:                                             ; preds = %shortShift64Left.exit28
  %6580 = load i32, ptr %958, align 4
  %6581 = load i32, ptr %960, align 4
  %6582 = shl i32 %6580, %6581
  %6583 = load i32, ptr %959, align 4
  %6584 = load i32, ptr %960, align 4
  %6585 = sub nsw i32 0, %6584
  %6586 = and i32 %6585, 31
  %6587 = lshr i32 %6583, %6586
  %6588 = or i32 %6582, %6587
  br label %shortShift64Left.exit27

shortShift64Left.exit27:                          ; preds = %6577, %6579
  %6589 = phi i32 [ %6578, %6577 ], [ %6588, %6579 ]
  %6590 = load ptr, ptr %961, align 8
  store i32 %6589, ptr %6590, align 4
  %6591 = load i32, ptr %1260, align 4
  %6592 = load i32, ptr %1261, align 4
  %6593 = load i32, ptr %1258, align 4
  %6594 = load i32, ptr %1259, align 4
  store i32 %6591, ptr %963, align 4
  store i32 %6592, ptr %964, align 4
  store i32 %6593, ptr %965, align 4
  store i32 %6594, ptr %966, align 4
  %6595 = load i32, ptr %963, align 4
  %6596 = load i32, ptr %965, align 4
  %6597 = icmp ult i32 %6595, %6596
  br i1 %6597, label %le64.exit, label %6598

6598:                                             ; preds = %shortShift64Left.exit27
  %6599 = load i32, ptr %963, align 4
  %6600 = load i32, ptr %965, align 4
  %6601 = icmp eq i32 %6599, %6600
  br i1 %6601, label %6602, label %6606

6602:                                             ; preds = %6598
  %6603 = load i32, ptr %964, align 4
  %6604 = load i32, ptr %966, align 4
  %6605 = icmp ule i32 %6603, %6604
  br label %6606

6606:                                             ; preds = %6602, %6598
  %6607 = phi i1 [ false, %6598 ], [ %6605, %6602 ]
  br label %le64.exit

le64.exit:                                        ; preds = %shortShift64Left.exit27, %6606
  %6608 = phi i1 [ true, %shortShift64Left.exit27 ], [ %6607, %6606 ]
  %6609 = zext i1 %6608 to i32
  %6610 = icmp ne i32 %6609, 0
  br i1 %6610, label %6611, label %6654

6611:                                             ; preds = %le64.exit
  %6612 = load i32, ptr %1258, align 4
  %6613 = load i32, ptr %1259, align 4
  store i32 %6612, ptr %967, align 4
  store i32 %6613, ptr %968, align 4
  store i32 1, ptr %969, align 4
  store ptr %1258, ptr %970, align 8
  store ptr %1259, ptr %971, align 8
  %6614 = load i32, ptr %969, align 4
  %6615 = sub nsw i32 0, %6614
  %6616 = and i32 %6615, 31
  store i32 %6616, ptr %974, align 4
  %6617 = load i32, ptr %969, align 4
  %6618 = icmp eq i32 %6617, 0
  br i1 %6618, label %6619, label %6622

6619:                                             ; preds = %6611
  %6620 = load i32, ptr %968, align 4
  store i32 %6620, ptr %973, align 4
  %6621 = load i32, ptr %967, align 4
  store i32 %6621, ptr %972, align 4
  br label %shift64Right.exit

6622:                                             ; preds = %6611
  %6623 = load i32, ptr %969, align 4
  %6624 = icmp slt i32 %6623, 32
  br i1 %6624, label %6625, label %6636

6625:                                             ; preds = %6622
  %6626 = load i32, ptr %967, align 4
  %6627 = load i32, ptr %974, align 4
  %6628 = shl i32 %6626, %6627
  %6629 = load i32, ptr %968, align 4
  %6630 = load i32, ptr %969, align 4
  %6631 = lshr i32 %6629, %6630
  %6632 = or i32 %6628, %6631
  store i32 %6632, ptr %973, align 4
  %6633 = load i32, ptr %967, align 4
  %6634 = load i32, ptr %969, align 4
  %6635 = lshr i32 %6633, %6634
  store i32 %6635, ptr %972, align 4
  br label %6647

6636:                                             ; preds = %6622
  %6637 = load i32, ptr %969, align 4
  %6638 = icmp slt i32 %6637, 64
  br i1 %6638, label %6639, label %6644

6639:                                             ; preds = %6636
  %6640 = load i32, ptr %967, align 4
  %6641 = load i32, ptr %969, align 4
  %6642 = and i32 %6641, 31
  %6643 = lshr i32 %6640, %6642
  br label %6645

6644:                                             ; preds = %6636
  br label %6645

6645:                                             ; preds = %6644, %6639
  %6646 = phi i32 [ %6643, %6639 ], [ 0, %6644 ]
  store i32 %6646, ptr %973, align 4
  store i32 0, ptr %972, align 4
  br label %6647

6647:                                             ; preds = %6645, %6625
  br label %shift64Right.exit

shift64Right.exit:                                ; preds = %6619, %6647
  %6648 = load i32, ptr %973, align 4
  %6649 = load ptr, ptr %971, align 8
  store i32 %6648, ptr %6649, align 4
  %6650 = load i32, ptr %972, align 4
  %6651 = load ptr, ptr %970, align 8
  store i32 %6650, ptr %6651, align 4
  %6652 = load i32, ptr %1257, align 4
  %6653 = add nsw i32 %6652, 1
  store i32 %6653, ptr %1257, align 4
  br label %6654

6654:                                             ; preds = %shift64Right.exit, %le64.exit
  %6655 = load i32, ptr %1258, align 4
  %6656 = load i32, ptr %1259, align 4
  %6657 = load i32, ptr %1260, align 4
  store i32 %6655, ptr %1001, align 4
  store i32 %6656, ptr %1002, align 4
  store i32 %6657, ptr %1003, align 4
  %6658 = load i32, ptr %1003, align 4
  %6659 = load i32, ptr %1001, align 4
  %6660 = icmp ule i32 %6658, %6659
  br i1 %6660, label %6661, label %6662

6661:                                             ; preds = %6654
  store i32 -1, ptr %1000, align 4
  br label %estimateDiv64To32.exit26

6662:                                             ; preds = %6654
  %6663 = load i32, ptr %1003, align 4
  %6664 = lshr i32 %6663, 16
  store i32 %6664, ptr %1004, align 4
  %6665 = load i32, ptr %1004, align 4
  %6666 = shl i32 %6665, 16
  %6667 = load i32, ptr %1001, align 4
  %6668 = icmp ule i32 %6666, %6667
  br i1 %6668, label %6669, label %6670

6669:                                             ; preds = %6662
  br label %6675

6670:                                             ; preds = %6662
  %6671 = load i32, ptr %1001, align 4
  %6672 = load i32, ptr %1004, align 4
  %6673 = udiv i32 %6671, %6672
  %6674 = shl i32 %6673, 16
  br label %6675

6675:                                             ; preds = %6670, %6669
  %6676 = phi i32 [ -65536, %6669 ], [ %6674, %6670 ]
  store i32 %6676, ptr %1010, align 4
  %6677 = load i32, ptr %1003, align 4
  %6678 = load i32, ptr %1010, align 4
  store i32 %6677, ptr %975, align 4
  store i32 %6678, ptr %976, align 4
  store ptr %1008, ptr %977, align 8
  store ptr %1009, ptr %978, align 8
  %6679 = load i32, ptr %975, align 4
  %6680 = trunc i32 %6679 to i16
  store i16 %6680, ptr %980, align 2
  %6681 = load i32, ptr %975, align 4
  %6682 = lshr i32 %6681, 16
  %6683 = trunc i32 %6682 to i16
  store i16 %6683, ptr %979, align 2
  %6684 = load i32, ptr %976, align 4
  %6685 = trunc i32 %6684 to i16
  store i16 %6685, ptr %982, align 2
  %6686 = load i32, ptr %976, align 4
  %6687 = lshr i32 %6686, 16
  %6688 = trunc i32 %6687 to i16
  store i16 %6688, ptr %981, align 2
  %6689 = load i16, ptr %980, align 2
  %6690 = zext i16 %6689 to i32
  %6691 = load i16, ptr %982, align 2
  %6692 = zext i16 %6691 to i32
  %6693 = mul i32 %6690, %6692
  store i32 %6693, ptr %986, align 4
  %6694 = load i16, ptr %980, align 2
  %6695 = zext i16 %6694 to i32
  %6696 = load i16, ptr %981, align 2
  %6697 = zext i16 %6696 to i32
  %6698 = mul i32 %6695, %6697
  store i32 %6698, ptr %984, align 4
  %6699 = load i16, ptr %979, align 2
  %6700 = zext i16 %6699 to i32
  %6701 = load i16, ptr %982, align 2
  %6702 = zext i16 %6701 to i32
  %6703 = mul i32 %6700, %6702
  store i32 %6703, ptr %985, align 4
  %6704 = load i16, ptr %979, align 2
  %6705 = zext i16 %6704 to i32
  %6706 = load i16, ptr %981, align 2
  %6707 = zext i16 %6706 to i32
  %6708 = mul i32 %6705, %6707
  store i32 %6708, ptr %983, align 4
  %6709 = load i32, ptr %985, align 4
  %6710 = load i32, ptr %984, align 4
  %6711 = add i32 %6710, %6709
  store i32 %6711, ptr %984, align 4
  %6712 = load i32, ptr %984, align 4
  %6713 = load i32, ptr %985, align 4
  %6714 = icmp ult i32 %6712, %6713
  %6715 = zext i1 %6714 to i32
  %6716 = shl i32 %6715, 16
  %6717 = load i32, ptr %984, align 4
  %6718 = lshr i32 %6717, 16
  %6719 = add i32 %6716, %6718
  %6720 = load i32, ptr %983, align 4
  %6721 = add i32 %6720, %6719
  store i32 %6721, ptr %983, align 4
  %6722 = load i32, ptr %984, align 4
  %6723 = shl i32 %6722, 16
  store i32 %6723, ptr %984, align 4
  %6724 = load i32, ptr %984, align 4
  %6725 = load i32, ptr %986, align 4
  %6726 = add i32 %6725, %6724
  store i32 %6726, ptr %986, align 4
  %6727 = load i32, ptr %986, align 4
  %6728 = load i32, ptr %984, align 4
  %6729 = icmp ult i32 %6727, %6728
  %6730 = zext i1 %6729 to i32
  %6731 = load i32, ptr %983, align 4
  %6732 = add i32 %6731, %6730
  store i32 %6732, ptr %983, align 4
  %6733 = load i32, ptr %986, align 4
  %6734 = load ptr, ptr %978, align 8
  store i32 %6733, ptr %6734, align 4
  %6735 = load i32, ptr %983, align 4
  %6736 = load ptr, ptr %977, align 8
  store i32 %6735, ptr %6736, align 4
  %6737 = load i32, ptr %1001, align 4
  %6738 = load i32, ptr %1002, align 4
  %6739 = load i32, ptr %1008, align 4
  %6740 = load i32, ptr %1009, align 4
  store i32 %6737, ptr %987, align 4
  store i32 %6738, ptr %988, align 4
  store i32 %6739, ptr %989, align 4
  store i32 %6740, ptr %990, align 4
  store ptr %1006, ptr %991, align 8
  store ptr %1007, ptr %992, align 8
  %6741 = load i32, ptr %988, align 4
  %6742 = load i32, ptr %990, align 4
  %6743 = sub i32 %6741, %6742
  %6744 = load ptr, ptr %992, align 8
  store i32 %6743, ptr %6744, align 4
  %6745 = load i32, ptr %987, align 4
  %6746 = load i32, ptr %989, align 4
  %6747 = sub i32 %6745, %6746
  %6748 = load i32, ptr %988, align 4
  %6749 = load i32, ptr %990, align 4
  %6750 = icmp ult i32 %6748, %6749
  %6751 = zext i1 %6750 to i32
  %6752 = sub i32 %6747, %6751
  %6753 = load ptr, ptr %991, align 8
  store i32 %6752, ptr %6753, align 4
  br label %6754

6754:                                             ; preds = %6757, %6675
  %6755 = load i32, ptr %1006, align 4
  %6756 = icmp slt i32 %6755, 0
  br i1 %6756, label %6757, label %6780

6757:                                             ; preds = %6754
  %6758 = load i32, ptr %1010, align 4
  %6759 = sub i32 %6758, 65536
  store i32 %6759, ptr %1010, align 4
  %6760 = load i32, ptr %1003, align 4
  %6761 = shl i32 %6760, 16
  store i32 %6761, ptr %1005, align 4
  %6762 = load i32, ptr %1006, align 4
  %6763 = load i32, ptr %1007, align 4
  %6764 = load i32, ptr %1004, align 4
  %6765 = load i32, ptr %1005, align 4
  store i32 %6762, ptr %993, align 4
  store i32 %6763, ptr %994, align 4
  store i32 %6764, ptr %995, align 4
  store i32 %6765, ptr %996, align 4
  store ptr %1006, ptr %997, align 8
  store ptr %1007, ptr %998, align 8
  %6766 = load i32, ptr %994, align 4
  %6767 = load i32, ptr %996, align 4
  %6768 = add i32 %6766, %6767
  store i32 %6768, ptr %999, align 4
  %6769 = load i32, ptr %999, align 4
  %6770 = load ptr, ptr %998, align 8
  store i32 %6769, ptr %6770, align 4
  %6771 = load i32, ptr %993, align 4
  %6772 = load i32, ptr %995, align 4
  %6773 = add i32 %6771, %6772
  %6774 = load i32, ptr %999, align 4
  %6775 = load i32, ptr %994, align 4
  %6776 = icmp ult i32 %6774, %6775
  %6777 = zext i1 %6776 to i32
  %6778 = add i32 %6773, %6777
  %6779 = load ptr, ptr %997, align 8
  store i32 %6778, ptr %6779, align 4
  br label %6754, !llvm.loop !6

6780:                                             ; preds = %6754
  %6781 = load i32, ptr %1006, align 4
  %6782 = shl i32 %6781, 16
  %6783 = load i32, ptr %1007, align 4
  %6784 = lshr i32 %6783, 16
  %6785 = or i32 %6782, %6784
  store i32 %6785, ptr %1006, align 4
  %6786 = load i32, ptr %1004, align 4
  %6787 = shl i32 %6786, 16
  %6788 = load i32, ptr %1006, align 4
  %6789 = icmp ule i32 %6787, %6788
  br i1 %6789, label %6790, label %6791

6790:                                             ; preds = %6780
  br label %6795

6791:                                             ; preds = %6780
  %6792 = load i32, ptr %1006, align 4
  %6793 = load i32, ptr %1004, align 4
  %6794 = udiv i32 %6792, %6793
  br label %6795

6795:                                             ; preds = %6791, %6790
  %6796 = phi i32 [ 65535, %6790 ], [ %6794, %6791 ]
  %6797 = load i32, ptr %1010, align 4
  %6798 = or i32 %6797, %6796
  store i32 %6798, ptr %1010, align 4
  %6799 = load i32, ptr %1010, align 4
  store i32 %6799, ptr %1000, align 4
  br label %estimateDiv64To32.exit26

estimateDiv64To32.exit26:                         ; preds = %6661, %6795
  %6800 = load i32, ptr %1000, align 4
  store i32 %6800, ptr %1262, align 4
  %6801 = load i32, ptr %1260, align 4
  %6802 = load i32, ptr %1261, align 4
  %6803 = load i32, ptr %1262, align 4
  store i32 %6801, ptr %1042, align 4
  store i32 %6802, ptr %1043, align 4
  store i32 %6803, ptr %1044, align 4
  store ptr %1269, ptr %1045, align 8
  store ptr %1270, ptr %1046, align 8
  store ptr %1271, ptr %1047, align 8
  %6804 = load i32, ptr %1043, align 4
  %6805 = load i32, ptr %1044, align 4
  store i32 %6804, ptr %1011, align 4
  store i32 %6805, ptr %1012, align 4
  store ptr %1049, ptr %1013, align 8
  store ptr %1050, ptr %1014, align 8
  %6806 = load i32, ptr %1011, align 4
  %6807 = trunc i32 %6806 to i16
  store i16 %6807, ptr %1016, align 2
  %6808 = load i32, ptr %1011, align 4
  %6809 = lshr i32 %6808, 16
  %6810 = trunc i32 %6809 to i16
  store i16 %6810, ptr %1015, align 2
  %6811 = load i32, ptr %1012, align 4
  %6812 = trunc i32 %6811 to i16
  store i16 %6812, ptr %1018, align 2
  %6813 = load i32, ptr %1012, align 4
  %6814 = lshr i32 %6813, 16
  %6815 = trunc i32 %6814 to i16
  store i16 %6815, ptr %1017, align 2
  %6816 = load i16, ptr %1016, align 2
  %6817 = zext i16 %6816 to i32
  %6818 = load i16, ptr %1018, align 2
  %6819 = zext i16 %6818 to i32
  %6820 = mul i32 %6817, %6819
  store i32 %6820, ptr %1022, align 4
  %6821 = load i16, ptr %1016, align 2
  %6822 = zext i16 %6821 to i32
  %6823 = load i16, ptr %1017, align 2
  %6824 = zext i16 %6823 to i32
  %6825 = mul i32 %6822, %6824
  store i32 %6825, ptr %1020, align 4
  %6826 = load i16, ptr %1015, align 2
  %6827 = zext i16 %6826 to i32
  %6828 = load i16, ptr %1018, align 2
  %6829 = zext i16 %6828 to i32
  %6830 = mul i32 %6827, %6829
  store i32 %6830, ptr %1021, align 4
  %6831 = load i16, ptr %1015, align 2
  %6832 = zext i16 %6831 to i32
  %6833 = load i16, ptr %1017, align 2
  %6834 = zext i16 %6833 to i32
  %6835 = mul i32 %6832, %6834
  store i32 %6835, ptr %1019, align 4
  %6836 = load i32, ptr %1021, align 4
  %6837 = load i32, ptr %1020, align 4
  %6838 = add i32 %6837, %6836
  store i32 %6838, ptr %1020, align 4
  %6839 = load i32, ptr %1020, align 4
  %6840 = load i32, ptr %1021, align 4
  %6841 = icmp ult i32 %6839, %6840
  %6842 = zext i1 %6841 to i32
  %6843 = shl i32 %6842, 16
  %6844 = load i32, ptr %1020, align 4
  %6845 = lshr i32 %6844, 16
  %6846 = add i32 %6843, %6845
  %6847 = load i32, ptr %1019, align 4
  %6848 = add i32 %6847, %6846
  store i32 %6848, ptr %1019, align 4
  %6849 = load i32, ptr %1020, align 4
  %6850 = shl i32 %6849, 16
  store i32 %6850, ptr %1020, align 4
  %6851 = load i32, ptr %1020, align 4
  %6852 = load i32, ptr %1022, align 4
  %6853 = add i32 %6852, %6851
  store i32 %6853, ptr %1022, align 4
  %6854 = load i32, ptr %1022, align 4
  %6855 = load i32, ptr %1020, align 4
  %6856 = icmp ult i32 %6854, %6855
  %6857 = zext i1 %6856 to i32
  %6858 = load i32, ptr %1019, align 4
  %6859 = add i32 %6858, %6857
  store i32 %6859, ptr %1019, align 4
  %6860 = load i32, ptr %1022, align 4
  %6861 = load ptr, ptr %1014, align 8
  store i32 %6860, ptr %6861, align 4
  %6862 = load i32, ptr %1019, align 4
  %6863 = load ptr, ptr %1013, align 8
  store i32 %6862, ptr %6863, align 4
  %6864 = load i32, ptr %1042, align 4
  %6865 = load i32, ptr %1044, align 4
  store i32 %6864, ptr %1023, align 4
  store i32 %6865, ptr %1024, align 4
  store ptr %1048, ptr %1025, align 8
  store ptr %1051, ptr %1026, align 8
  %6866 = load i32, ptr %1023, align 4
  %6867 = trunc i32 %6866 to i16
  store i16 %6867, ptr %1028, align 2
  %6868 = load i32, ptr %1023, align 4
  %6869 = lshr i32 %6868, 16
  %6870 = trunc i32 %6869 to i16
  store i16 %6870, ptr %1027, align 2
  %6871 = load i32, ptr %1024, align 4
  %6872 = trunc i32 %6871 to i16
  store i16 %6872, ptr %1030, align 2
  %6873 = load i32, ptr %1024, align 4
  %6874 = lshr i32 %6873, 16
  %6875 = trunc i32 %6874 to i16
  store i16 %6875, ptr %1029, align 2
  %6876 = load i16, ptr %1028, align 2
  %6877 = zext i16 %6876 to i32
  %6878 = load i16, ptr %1030, align 2
  %6879 = zext i16 %6878 to i32
  %6880 = mul i32 %6877, %6879
  store i32 %6880, ptr %1034, align 4
  %6881 = load i16, ptr %1028, align 2
  %6882 = zext i16 %6881 to i32
  %6883 = load i16, ptr %1029, align 2
  %6884 = zext i16 %6883 to i32
  %6885 = mul i32 %6882, %6884
  store i32 %6885, ptr %1032, align 4
  %6886 = load i16, ptr %1027, align 2
  %6887 = zext i16 %6886 to i32
  %6888 = load i16, ptr %1030, align 2
  %6889 = zext i16 %6888 to i32
  %6890 = mul i32 %6887, %6889
  store i32 %6890, ptr %1033, align 4
  %6891 = load i16, ptr %1027, align 2
  %6892 = zext i16 %6891 to i32
  %6893 = load i16, ptr %1029, align 2
  %6894 = zext i16 %6893 to i32
  %6895 = mul i32 %6892, %6894
  store i32 %6895, ptr %1031, align 4
  %6896 = load i32, ptr %1033, align 4
  %6897 = load i32, ptr %1032, align 4
  %6898 = add i32 %6897, %6896
  store i32 %6898, ptr %1032, align 4
  %6899 = load i32, ptr %1032, align 4
  %6900 = load i32, ptr %1033, align 4
  %6901 = icmp ult i32 %6899, %6900
  %6902 = zext i1 %6901 to i32
  %6903 = shl i32 %6902, 16
  %6904 = load i32, ptr %1032, align 4
  %6905 = lshr i32 %6904, 16
  %6906 = add i32 %6903, %6905
  %6907 = load i32, ptr %1031, align 4
  %6908 = add i32 %6907, %6906
  store i32 %6908, ptr %1031, align 4
  %6909 = load i32, ptr %1032, align 4
  %6910 = shl i32 %6909, 16
  store i32 %6910, ptr %1032, align 4
  %6911 = load i32, ptr %1032, align 4
  %6912 = load i32, ptr %1034, align 4
  %6913 = add i32 %6912, %6911
  store i32 %6913, ptr %1034, align 4
  %6914 = load i32, ptr %1034, align 4
  %6915 = load i32, ptr %1032, align 4
  %6916 = icmp ult i32 %6914, %6915
  %6917 = zext i1 %6916 to i32
  %6918 = load i32, ptr %1031, align 4
  %6919 = add i32 %6918, %6917
  store i32 %6919, ptr %1031, align 4
  %6920 = load i32, ptr %1034, align 4
  %6921 = load ptr, ptr %1026, align 8
  store i32 %6920, ptr %6921, align 4
  %6922 = load i32, ptr %1031, align 4
  %6923 = load ptr, ptr %1025, align 8
  store i32 %6922, ptr %6923, align 4
  %6924 = load i32, ptr %1048, align 4
  %6925 = load i32, ptr %1051, align 4
  %6926 = load i32, ptr %1049, align 4
  store i32 %6924, ptr %1035, align 4
  store i32 %6925, ptr %1036, align 4
  store i32 0, ptr %1037, align 4
  store i32 %6926, ptr %1038, align 4
  store ptr %1048, ptr %1039, align 8
  store ptr %1049, ptr %1040, align 8
  %6927 = load i32, ptr %1036, align 4
  %6928 = load i32, ptr %1038, align 4
  %6929 = add i32 %6927, %6928
  store i32 %6929, ptr %1041, align 4
  %6930 = load i32, ptr %1041, align 4
  %6931 = load ptr, ptr %1040, align 8
  store i32 %6930, ptr %6931, align 4
  %6932 = load i32, ptr %1035, align 4
  %6933 = load i32, ptr %1037, align 4
  %6934 = add i32 %6932, %6933
  %6935 = load i32, ptr %1041, align 4
  %6936 = load i32, ptr %1036, align 4
  %6937 = icmp ult i32 %6935, %6936
  %6938 = zext i1 %6937 to i32
  %6939 = add i32 %6934, %6938
  %6940 = load ptr, ptr %1039, align 8
  store i32 %6939, ptr %6940, align 4
  %6941 = load i32, ptr %1050, align 4
  %6942 = load ptr, ptr %1047, align 8
  store i32 %6941, ptr %6942, align 4
  %6943 = load i32, ptr %1049, align 4
  %6944 = load ptr, ptr %1046, align 8
  store i32 %6943, ptr %6944, align 4
  %6945 = load i32, ptr %1048, align 4
  %6946 = load ptr, ptr %1045, align 8
  store i32 %6945, ptr %6946, align 4
  %6947 = load i32, ptr %1258, align 4
  %6948 = load i32, ptr %1259, align 4
  %6949 = load i32, ptr %1269, align 4
  %6950 = load i32, ptr %1270, align 4
  %6951 = load i32, ptr %1271, align 4
  store i32 %6947, ptr %1052, align 4
  store i32 %6948, ptr %1053, align 4
  store i32 0, ptr %1054, align 4
  store i32 %6949, ptr %1055, align 4
  store i32 %6950, ptr %1056, align 4
  store i32 %6951, ptr %1057, align 4
  store ptr %1265, ptr %1058, align 8
  store ptr %1266, ptr %1059, align 8
  store ptr %1267, ptr %1060, align 8
  %6952 = load i32, ptr %1054, align 4
  %6953 = load i32, ptr %1057, align 4
  %6954 = sub i32 %6952, %6953
  store i32 %6954, ptr %1063, align 4
  %6955 = load i32, ptr %1054, align 4
  %6956 = load i32, ptr %1057, align 4
  %6957 = icmp ult i32 %6955, %6956
  %6958 = zext i1 %6957 to i32
  store i32 %6958, ptr %1065, align 4
  %6959 = load i32, ptr %1053, align 4
  %6960 = load i32, ptr %1056, align 4
  %6961 = sub i32 %6959, %6960
  store i32 %6961, ptr %1062, align 4
  %6962 = load i32, ptr %1053, align 4
  %6963 = load i32, ptr %1056, align 4
  %6964 = icmp ult i32 %6962, %6963
  %6965 = zext i1 %6964 to i32
  store i32 %6965, ptr %1064, align 4
  %6966 = load i32, ptr %1052, align 4
  %6967 = load i32, ptr %1055, align 4
  %6968 = sub i32 %6966, %6967
  store i32 %6968, ptr %1061, align 4
  %6969 = load i32, ptr %1062, align 4
  %6970 = load i32, ptr %1065, align 4
  %6971 = icmp ult i32 %6969, %6970
  %6972 = zext i1 %6971 to i32
  %6973 = load i32, ptr %1061, align 4
  %6974 = sub i32 %6973, %6972
  store i32 %6974, ptr %1061, align 4
  %6975 = load i32, ptr %1065, align 4
  %6976 = load i32, ptr %1062, align 4
  %6977 = sub i32 %6976, %6975
  store i32 %6977, ptr %1062, align 4
  %6978 = load i32, ptr %1064, align 4
  %6979 = load i32, ptr %1061, align 4
  %6980 = sub i32 %6979, %6978
  store i32 %6980, ptr %1061, align 4
  %6981 = load i32, ptr %1063, align 4
  %6982 = load ptr, ptr %1060, align 8
  store i32 %6981, ptr %6982, align 4
  %6983 = load i32, ptr %1062, align 4
  %6984 = load ptr, ptr %1059, align 8
  store i32 %6983, ptr %6984, align 4
  %6985 = load i32, ptr %1061, align 4
  %6986 = load ptr, ptr %1058, align 8
  store i32 %6985, ptr %6986, align 4
  br label %6987

6987:                                             ; preds = %6990, %estimateDiv64To32.exit26
  %6988 = load i32, ptr %1265, align 4
  %6989 = icmp slt i32 %6988, 0
  br i1 %6989, label %6990, label %7033

6990:                                             ; preds = %6987
  %6991 = load i32, ptr %1262, align 4
  %6992 = add i32 %6991, -1
  store i32 %6992, ptr %1262, align 4
  %6993 = load i32, ptr %1265, align 4
  %6994 = load i32, ptr %1266, align 4
  %6995 = load i32, ptr %1267, align 4
  %6996 = load i32, ptr %1260, align 4
  %6997 = load i32, ptr %1261, align 4
  store i32 %6993, ptr %1066, align 4
  store i32 %6994, ptr %1067, align 4
  store i32 %6995, ptr %1068, align 4
  store i32 0, ptr %1069, align 4
  store i32 %6996, ptr %1070, align 4
  store i32 %6997, ptr %1071, align 4
  store ptr %1265, ptr %1072, align 8
  store ptr %1266, ptr %1073, align 8
  store ptr %1267, ptr %1074, align 8
  %6998 = load i32, ptr %1068, align 4
  %6999 = load i32, ptr %1071, align 4
  %7000 = add i32 %6998, %6999
  store i32 %7000, ptr %1077, align 4
  %7001 = load i32, ptr %1077, align 4
  %7002 = load i32, ptr %1068, align 4
  %7003 = icmp ult i32 %7001, %7002
  %7004 = zext i1 %7003 to i32
  store i32 %7004, ptr %1079, align 4
  %7005 = load i32, ptr %1067, align 4
  %7006 = load i32, ptr %1070, align 4
  %7007 = add i32 %7005, %7006
  store i32 %7007, ptr %1076, align 4
  %7008 = load i32, ptr %1076, align 4
  %7009 = load i32, ptr %1067, align 4
  %7010 = icmp ult i32 %7008, %7009
  %7011 = zext i1 %7010 to i32
  store i32 %7011, ptr %1078, align 4
  %7012 = load i32, ptr %1066, align 4
  %7013 = load i32, ptr %1069, align 4
  %7014 = add i32 %7012, %7013
  store i32 %7014, ptr %1075, align 4
  %7015 = load i32, ptr %1079, align 4
  %7016 = load i32, ptr %1076, align 4
  %7017 = add i32 %7016, %7015
  store i32 %7017, ptr %1076, align 4
  %7018 = load i32, ptr %1076, align 4
  %7019 = load i32, ptr %1079, align 4
  %7020 = icmp ult i32 %7018, %7019
  %7021 = zext i1 %7020 to i32
  %7022 = load i32, ptr %1075, align 4
  %7023 = add i32 %7022, %7021
  store i32 %7023, ptr %1075, align 4
  %7024 = load i32, ptr %1078, align 4
  %7025 = load i32, ptr %1075, align 4
  %7026 = add i32 %7025, %7024
  store i32 %7026, ptr %1075, align 4
  %7027 = load i32, ptr %1077, align 4
  %7028 = load ptr, ptr %1074, align 8
  store i32 %7027, ptr %7028, align 4
  %7029 = load i32, ptr %1076, align 4
  %7030 = load ptr, ptr %1073, align 8
  store i32 %7029, ptr %7030, align 4
  %7031 = load i32, ptr %1075, align 4
  %7032 = load ptr, ptr %1072, align 8
  store i32 %7031, ptr %7032, align 4
  br label %6987, !llvm.loop !8

7033:                                             ; preds = %6987
  %7034 = load i32, ptr %1266, align 4
  %7035 = load i32, ptr %1267, align 4
  %7036 = load i32, ptr %1260, align 4
  store i32 %7034, ptr %1106, align 4
  store i32 %7035, ptr %1107, align 4
  store i32 %7036, ptr %1108, align 4
  %7037 = load i32, ptr %1108, align 4
  %7038 = load i32, ptr %1106, align 4
  %7039 = icmp ule i32 %7037, %7038
  br i1 %7039, label %7040, label %7041

7040:                                             ; preds = %7033
  store i32 -1, ptr %1105, align 4
  br label %estimateDiv64To32.exit

7041:                                             ; preds = %7033
  %7042 = load i32, ptr %1108, align 4
  %7043 = lshr i32 %7042, 16
  store i32 %7043, ptr %1109, align 4
  %7044 = load i32, ptr %1109, align 4
  %7045 = shl i32 %7044, 16
  %7046 = load i32, ptr %1106, align 4
  %7047 = icmp ule i32 %7045, %7046
  br i1 %7047, label %7048, label %7049

7048:                                             ; preds = %7041
  br label %7054

7049:                                             ; preds = %7041
  %7050 = load i32, ptr %1106, align 4
  %7051 = load i32, ptr %1109, align 4
  %7052 = udiv i32 %7050, %7051
  %7053 = shl i32 %7052, 16
  br label %7054

7054:                                             ; preds = %7049, %7048
  %7055 = phi i32 [ -65536, %7048 ], [ %7053, %7049 ]
  store i32 %7055, ptr %1115, align 4
  %7056 = load i32, ptr %1108, align 4
  %7057 = load i32, ptr %1115, align 4
  store i32 %7056, ptr %1080, align 4
  store i32 %7057, ptr %1081, align 4
  store ptr %1113, ptr %1082, align 8
  store ptr %1114, ptr %1083, align 8
  %7058 = load i32, ptr %1080, align 4
  %7059 = trunc i32 %7058 to i16
  store i16 %7059, ptr %1085, align 2
  %7060 = load i32, ptr %1080, align 4
  %7061 = lshr i32 %7060, 16
  %7062 = trunc i32 %7061 to i16
  store i16 %7062, ptr %1084, align 2
  %7063 = load i32, ptr %1081, align 4
  %7064 = trunc i32 %7063 to i16
  store i16 %7064, ptr %1087, align 2
  %7065 = load i32, ptr %1081, align 4
  %7066 = lshr i32 %7065, 16
  %7067 = trunc i32 %7066 to i16
  store i16 %7067, ptr %1086, align 2
  %7068 = load i16, ptr %1085, align 2
  %7069 = zext i16 %7068 to i32
  %7070 = load i16, ptr %1087, align 2
  %7071 = zext i16 %7070 to i32
  %7072 = mul i32 %7069, %7071
  store i32 %7072, ptr %1091, align 4
  %7073 = load i16, ptr %1085, align 2
  %7074 = zext i16 %7073 to i32
  %7075 = load i16, ptr %1086, align 2
  %7076 = zext i16 %7075 to i32
  %7077 = mul i32 %7074, %7076
  store i32 %7077, ptr %1089, align 4
  %7078 = load i16, ptr %1084, align 2
  %7079 = zext i16 %7078 to i32
  %7080 = load i16, ptr %1087, align 2
  %7081 = zext i16 %7080 to i32
  %7082 = mul i32 %7079, %7081
  store i32 %7082, ptr %1090, align 4
  %7083 = load i16, ptr %1084, align 2
  %7084 = zext i16 %7083 to i32
  %7085 = load i16, ptr %1086, align 2
  %7086 = zext i16 %7085 to i32
  %7087 = mul i32 %7084, %7086
  store i32 %7087, ptr %1088, align 4
  %7088 = load i32, ptr %1090, align 4
  %7089 = load i32, ptr %1089, align 4
  %7090 = add i32 %7089, %7088
  store i32 %7090, ptr %1089, align 4
  %7091 = load i32, ptr %1089, align 4
  %7092 = load i32, ptr %1090, align 4
  %7093 = icmp ult i32 %7091, %7092
  %7094 = zext i1 %7093 to i32
  %7095 = shl i32 %7094, 16
  %7096 = load i32, ptr %1089, align 4
  %7097 = lshr i32 %7096, 16
  %7098 = add i32 %7095, %7097
  %7099 = load i32, ptr %1088, align 4
  %7100 = add i32 %7099, %7098
  store i32 %7100, ptr %1088, align 4
  %7101 = load i32, ptr %1089, align 4
  %7102 = shl i32 %7101, 16
  store i32 %7102, ptr %1089, align 4
  %7103 = load i32, ptr %1089, align 4
  %7104 = load i32, ptr %1091, align 4
  %7105 = add i32 %7104, %7103
  store i32 %7105, ptr %1091, align 4
  %7106 = load i32, ptr %1091, align 4
  %7107 = load i32, ptr %1089, align 4
  %7108 = icmp ult i32 %7106, %7107
  %7109 = zext i1 %7108 to i32
  %7110 = load i32, ptr %1088, align 4
  %7111 = add i32 %7110, %7109
  store i32 %7111, ptr %1088, align 4
  %7112 = load i32, ptr %1091, align 4
  %7113 = load ptr, ptr %1083, align 8
  store i32 %7112, ptr %7113, align 4
  %7114 = load i32, ptr %1088, align 4
  %7115 = load ptr, ptr %1082, align 8
  store i32 %7114, ptr %7115, align 4
  %7116 = load i32, ptr %1106, align 4
  %7117 = load i32, ptr %1107, align 4
  %7118 = load i32, ptr %1113, align 4
  %7119 = load i32, ptr %1114, align 4
  store i32 %7116, ptr %1092, align 4
  store i32 %7117, ptr %1093, align 4
  store i32 %7118, ptr %1094, align 4
  store i32 %7119, ptr %1095, align 4
  store ptr %1111, ptr %1096, align 8
  store ptr %1112, ptr %1097, align 8
  %7120 = load i32, ptr %1093, align 4
  %7121 = load i32, ptr %1095, align 4
  %7122 = sub i32 %7120, %7121
  %7123 = load ptr, ptr %1097, align 8
  store i32 %7122, ptr %7123, align 4
  %7124 = load i32, ptr %1092, align 4
  %7125 = load i32, ptr %1094, align 4
  %7126 = sub i32 %7124, %7125
  %7127 = load i32, ptr %1093, align 4
  %7128 = load i32, ptr %1095, align 4
  %7129 = icmp ult i32 %7127, %7128
  %7130 = zext i1 %7129 to i32
  %7131 = sub i32 %7126, %7130
  %7132 = load ptr, ptr %1096, align 8
  store i32 %7131, ptr %7132, align 4
  br label %7133

7133:                                             ; preds = %7136, %7054
  %7134 = load i32, ptr %1111, align 4
  %7135 = icmp slt i32 %7134, 0
  br i1 %7135, label %7136, label %7159

7136:                                             ; preds = %7133
  %7137 = load i32, ptr %1115, align 4
  %7138 = sub i32 %7137, 65536
  store i32 %7138, ptr %1115, align 4
  %7139 = load i32, ptr %1108, align 4
  %7140 = shl i32 %7139, 16
  store i32 %7140, ptr %1110, align 4
  %7141 = load i32, ptr %1111, align 4
  %7142 = load i32, ptr %1112, align 4
  %7143 = load i32, ptr %1109, align 4
  %7144 = load i32, ptr %1110, align 4
  store i32 %7141, ptr %1098, align 4
  store i32 %7142, ptr %1099, align 4
  store i32 %7143, ptr %1100, align 4
  store i32 %7144, ptr %1101, align 4
  store ptr %1111, ptr %1102, align 8
  store ptr %1112, ptr %1103, align 8
  %7145 = load i32, ptr %1099, align 4
  %7146 = load i32, ptr %1101, align 4
  %7147 = add i32 %7145, %7146
  store i32 %7147, ptr %1104, align 4
  %7148 = load i32, ptr %1104, align 4
  %7149 = load ptr, ptr %1103, align 8
  store i32 %7148, ptr %7149, align 4
  %7150 = load i32, ptr %1098, align 4
  %7151 = load i32, ptr %1100, align 4
  %7152 = add i32 %7150, %7151
  %7153 = load i32, ptr %1104, align 4
  %7154 = load i32, ptr %1099, align 4
  %7155 = icmp ult i32 %7153, %7154
  %7156 = zext i1 %7155 to i32
  %7157 = add i32 %7152, %7156
  %7158 = load ptr, ptr %1102, align 8
  store i32 %7157, ptr %7158, align 4
  br label %7133, !llvm.loop !6

7159:                                             ; preds = %7133
  %7160 = load i32, ptr %1111, align 4
  %7161 = shl i32 %7160, 16
  %7162 = load i32, ptr %1112, align 4
  %7163 = lshr i32 %7162, 16
  %7164 = or i32 %7161, %7163
  store i32 %7164, ptr %1111, align 4
  %7165 = load i32, ptr %1109, align 4
  %7166 = shl i32 %7165, 16
  %7167 = load i32, ptr %1111, align 4
  %7168 = icmp ule i32 %7166, %7167
  br i1 %7168, label %7169, label %7170

7169:                                             ; preds = %7159
  br label %7174

7170:                                             ; preds = %7159
  %7171 = load i32, ptr %1111, align 4
  %7172 = load i32, ptr %1109, align 4
  %7173 = udiv i32 %7171, %7172
  br label %7174

7174:                                             ; preds = %7170, %7169
  %7175 = phi i32 [ 65535, %7169 ], [ %7173, %7170 ]
  %7176 = load i32, ptr %1115, align 4
  %7177 = or i32 %7176, %7175
  store i32 %7177, ptr %1115, align 4
  %7178 = load i32, ptr %1115, align 4
  store i32 %7178, ptr %1105, align 4
  br label %estimateDiv64To32.exit

estimateDiv64To32.exit:                           ; preds = %7040, %7174
  %7179 = load i32, ptr %1105, align 4
  store i32 %7179, ptr %1263, align 4
  %7180 = load i32, ptr %1263, align 4
  %7181 = and i32 %7180, 1023
  %7182 = icmp ule i32 %7181, 4
  br i1 %7182, label %7183, label %7426

7183:                                             ; preds = %estimateDiv64To32.exit
  %7184 = load i32, ptr %1260, align 4
  %7185 = load i32, ptr %1261, align 4
  %7186 = load i32, ptr %1263, align 4
  store i32 %7184, ptr %1147, align 4
  store i32 %7185, ptr %1148, align 4
  store i32 %7186, ptr %1149, align 4
  store ptr %1270, ptr %1150, align 8
  store ptr %1271, ptr %1151, align 8
  store ptr %1272, ptr %1152, align 8
  %7187 = load i32, ptr %1148, align 4
  %7188 = load i32, ptr %1149, align 4
  store i32 %7187, ptr %1116, align 4
  store i32 %7188, ptr %1117, align 4
  store ptr %1154, ptr %1118, align 8
  store ptr %1155, ptr %1119, align 8
  %7189 = load i32, ptr %1116, align 4
  %7190 = trunc i32 %7189 to i16
  store i16 %7190, ptr %1121, align 2
  %7191 = load i32, ptr %1116, align 4
  %7192 = lshr i32 %7191, 16
  %7193 = trunc i32 %7192 to i16
  store i16 %7193, ptr %1120, align 2
  %7194 = load i32, ptr %1117, align 4
  %7195 = trunc i32 %7194 to i16
  store i16 %7195, ptr %1123, align 2
  %7196 = load i32, ptr %1117, align 4
  %7197 = lshr i32 %7196, 16
  %7198 = trunc i32 %7197 to i16
  store i16 %7198, ptr %1122, align 2
  %7199 = load i16, ptr %1121, align 2
  %7200 = zext i16 %7199 to i32
  %7201 = load i16, ptr %1123, align 2
  %7202 = zext i16 %7201 to i32
  %7203 = mul i32 %7200, %7202
  store i32 %7203, ptr %1127, align 4
  %7204 = load i16, ptr %1121, align 2
  %7205 = zext i16 %7204 to i32
  %7206 = load i16, ptr %1122, align 2
  %7207 = zext i16 %7206 to i32
  %7208 = mul i32 %7205, %7207
  store i32 %7208, ptr %1125, align 4
  %7209 = load i16, ptr %1120, align 2
  %7210 = zext i16 %7209 to i32
  %7211 = load i16, ptr %1123, align 2
  %7212 = zext i16 %7211 to i32
  %7213 = mul i32 %7210, %7212
  store i32 %7213, ptr %1126, align 4
  %7214 = load i16, ptr %1120, align 2
  %7215 = zext i16 %7214 to i32
  %7216 = load i16, ptr %1122, align 2
  %7217 = zext i16 %7216 to i32
  %7218 = mul i32 %7215, %7217
  store i32 %7218, ptr %1124, align 4
  %7219 = load i32, ptr %1126, align 4
  %7220 = load i32, ptr %1125, align 4
  %7221 = add i32 %7220, %7219
  store i32 %7221, ptr %1125, align 4
  %7222 = load i32, ptr %1125, align 4
  %7223 = load i32, ptr %1126, align 4
  %7224 = icmp ult i32 %7222, %7223
  %7225 = zext i1 %7224 to i32
  %7226 = shl i32 %7225, 16
  %7227 = load i32, ptr %1125, align 4
  %7228 = lshr i32 %7227, 16
  %7229 = add i32 %7226, %7228
  %7230 = load i32, ptr %1124, align 4
  %7231 = add i32 %7230, %7229
  store i32 %7231, ptr %1124, align 4
  %7232 = load i32, ptr %1125, align 4
  %7233 = shl i32 %7232, 16
  store i32 %7233, ptr %1125, align 4
  %7234 = load i32, ptr %1125, align 4
  %7235 = load i32, ptr %1127, align 4
  %7236 = add i32 %7235, %7234
  store i32 %7236, ptr %1127, align 4
  %7237 = load i32, ptr %1127, align 4
  %7238 = load i32, ptr %1125, align 4
  %7239 = icmp ult i32 %7237, %7238
  %7240 = zext i1 %7239 to i32
  %7241 = load i32, ptr %1124, align 4
  %7242 = add i32 %7241, %7240
  store i32 %7242, ptr %1124, align 4
  %7243 = load i32, ptr %1127, align 4
  %7244 = load ptr, ptr %1119, align 8
  store i32 %7243, ptr %7244, align 4
  %7245 = load i32, ptr %1124, align 4
  %7246 = load ptr, ptr %1118, align 8
  store i32 %7245, ptr %7246, align 4
  %7247 = load i32, ptr %1147, align 4
  %7248 = load i32, ptr %1149, align 4
  store i32 %7247, ptr %1128, align 4
  store i32 %7248, ptr %1129, align 4
  store ptr %1153, ptr %1130, align 8
  store ptr %1156, ptr %1131, align 8
  %7249 = load i32, ptr %1128, align 4
  %7250 = trunc i32 %7249 to i16
  store i16 %7250, ptr %1133, align 2
  %7251 = load i32, ptr %1128, align 4
  %7252 = lshr i32 %7251, 16
  %7253 = trunc i32 %7252 to i16
  store i16 %7253, ptr %1132, align 2
  %7254 = load i32, ptr %1129, align 4
  %7255 = trunc i32 %7254 to i16
  store i16 %7255, ptr %1135, align 2
  %7256 = load i32, ptr %1129, align 4
  %7257 = lshr i32 %7256, 16
  %7258 = trunc i32 %7257 to i16
  store i16 %7258, ptr %1134, align 2
  %7259 = load i16, ptr %1133, align 2
  %7260 = zext i16 %7259 to i32
  %7261 = load i16, ptr %1135, align 2
  %7262 = zext i16 %7261 to i32
  %7263 = mul i32 %7260, %7262
  store i32 %7263, ptr %1139, align 4
  %7264 = load i16, ptr %1133, align 2
  %7265 = zext i16 %7264 to i32
  %7266 = load i16, ptr %1134, align 2
  %7267 = zext i16 %7266 to i32
  %7268 = mul i32 %7265, %7267
  store i32 %7268, ptr %1137, align 4
  %7269 = load i16, ptr %1132, align 2
  %7270 = zext i16 %7269 to i32
  %7271 = load i16, ptr %1135, align 2
  %7272 = zext i16 %7271 to i32
  %7273 = mul i32 %7270, %7272
  store i32 %7273, ptr %1138, align 4
  %7274 = load i16, ptr %1132, align 2
  %7275 = zext i16 %7274 to i32
  %7276 = load i16, ptr %1134, align 2
  %7277 = zext i16 %7276 to i32
  %7278 = mul i32 %7275, %7277
  store i32 %7278, ptr %1136, align 4
  %7279 = load i32, ptr %1138, align 4
  %7280 = load i32, ptr %1137, align 4
  %7281 = add i32 %7280, %7279
  store i32 %7281, ptr %1137, align 4
  %7282 = load i32, ptr %1137, align 4
  %7283 = load i32, ptr %1138, align 4
  %7284 = icmp ult i32 %7282, %7283
  %7285 = zext i1 %7284 to i32
  %7286 = shl i32 %7285, 16
  %7287 = load i32, ptr %1137, align 4
  %7288 = lshr i32 %7287, 16
  %7289 = add i32 %7286, %7288
  %7290 = load i32, ptr %1136, align 4
  %7291 = add i32 %7290, %7289
  store i32 %7291, ptr %1136, align 4
  %7292 = load i32, ptr %1137, align 4
  %7293 = shl i32 %7292, 16
  store i32 %7293, ptr %1137, align 4
  %7294 = load i32, ptr %1137, align 4
  %7295 = load i32, ptr %1139, align 4
  %7296 = add i32 %7295, %7294
  store i32 %7296, ptr %1139, align 4
  %7297 = load i32, ptr %1139, align 4
  %7298 = load i32, ptr %1137, align 4
  %7299 = icmp ult i32 %7297, %7298
  %7300 = zext i1 %7299 to i32
  %7301 = load i32, ptr %1136, align 4
  %7302 = add i32 %7301, %7300
  store i32 %7302, ptr %1136, align 4
  %7303 = load i32, ptr %1139, align 4
  %7304 = load ptr, ptr %1131, align 8
  store i32 %7303, ptr %7304, align 4
  %7305 = load i32, ptr %1136, align 4
  %7306 = load ptr, ptr %1130, align 8
  store i32 %7305, ptr %7306, align 4
  %7307 = load i32, ptr %1153, align 4
  %7308 = load i32, ptr %1156, align 4
  %7309 = load i32, ptr %1154, align 4
  store i32 %7307, ptr %1140, align 4
  store i32 %7308, ptr %1141, align 4
  store i32 0, ptr %1142, align 4
  store i32 %7309, ptr %1143, align 4
  store ptr %1153, ptr %1144, align 8
  store ptr %1154, ptr %1145, align 8
  %7310 = load i32, ptr %1141, align 4
  %7311 = load i32, ptr %1143, align 4
  %7312 = add i32 %7310, %7311
  store i32 %7312, ptr %1146, align 4
  %7313 = load i32, ptr %1146, align 4
  %7314 = load ptr, ptr %1145, align 8
  store i32 %7313, ptr %7314, align 4
  %7315 = load i32, ptr %1140, align 4
  %7316 = load i32, ptr %1142, align 4
  %7317 = add i32 %7315, %7316
  %7318 = load i32, ptr %1146, align 4
  %7319 = load i32, ptr %1141, align 4
  %7320 = icmp ult i32 %7318, %7319
  %7321 = zext i1 %7320 to i32
  %7322 = add i32 %7317, %7321
  %7323 = load ptr, ptr %1144, align 8
  store i32 %7322, ptr %7323, align 4
  %7324 = load i32, ptr %1155, align 4
  %7325 = load ptr, ptr %1152, align 8
  store i32 %7324, ptr %7325, align 4
  %7326 = load i32, ptr %1154, align 4
  %7327 = load ptr, ptr %1151, align 8
  store i32 %7326, ptr %7327, align 4
  %7328 = load i32, ptr %1153, align 4
  %7329 = load ptr, ptr %1150, align 8
  store i32 %7328, ptr %7329, align 4
  %7330 = load i32, ptr %1266, align 4
  %7331 = load i32, ptr %1267, align 4
  %7332 = load i32, ptr %1270, align 4
  %7333 = load i32, ptr %1271, align 4
  %7334 = load i32, ptr %1272, align 4
  store i32 %7330, ptr %1157, align 4
  store i32 %7331, ptr %1158, align 4
  store i32 0, ptr %1159, align 4
  store i32 %7332, ptr %1160, align 4
  store i32 %7333, ptr %1161, align 4
  store i32 %7334, ptr %1162, align 4
  store ptr %1266, ptr %1163, align 8
  store ptr %1267, ptr %1164, align 8
  store ptr %1268, ptr %1165, align 8
  %7335 = load i32, ptr %1159, align 4
  %7336 = load i32, ptr %1162, align 4
  %7337 = sub i32 %7335, %7336
  store i32 %7337, ptr %1168, align 4
  %7338 = load i32, ptr %1159, align 4
  %7339 = load i32, ptr %1162, align 4
  %7340 = icmp ult i32 %7338, %7339
  %7341 = zext i1 %7340 to i32
  store i32 %7341, ptr %1170, align 4
  %7342 = load i32, ptr %1158, align 4
  %7343 = load i32, ptr %1161, align 4
  %7344 = sub i32 %7342, %7343
  store i32 %7344, ptr %1167, align 4
  %7345 = load i32, ptr %1158, align 4
  %7346 = load i32, ptr %1161, align 4
  %7347 = icmp ult i32 %7345, %7346
  %7348 = zext i1 %7347 to i32
  store i32 %7348, ptr %1169, align 4
  %7349 = load i32, ptr %1157, align 4
  %7350 = load i32, ptr %1160, align 4
  %7351 = sub i32 %7349, %7350
  store i32 %7351, ptr %1166, align 4
  %7352 = load i32, ptr %1167, align 4
  %7353 = load i32, ptr %1170, align 4
  %7354 = icmp ult i32 %7352, %7353
  %7355 = zext i1 %7354 to i32
  %7356 = load i32, ptr %1166, align 4
  %7357 = sub i32 %7356, %7355
  store i32 %7357, ptr %1166, align 4
  %7358 = load i32, ptr %1170, align 4
  %7359 = load i32, ptr %1167, align 4
  %7360 = sub i32 %7359, %7358
  store i32 %7360, ptr %1167, align 4
  %7361 = load i32, ptr %1169, align 4
  %7362 = load i32, ptr %1166, align 4
  %7363 = sub i32 %7362, %7361
  store i32 %7363, ptr %1166, align 4
  %7364 = load i32, ptr %1168, align 4
  %7365 = load ptr, ptr %1165, align 8
  store i32 %7364, ptr %7365, align 4
  %7366 = load i32, ptr %1167, align 4
  %7367 = load ptr, ptr %1164, align 8
  store i32 %7366, ptr %7367, align 4
  %7368 = load i32, ptr %1166, align 4
  %7369 = load ptr, ptr %1163, align 8
  store i32 %7368, ptr %7369, align 4
  br label %7370

7370:                                             ; preds = %7373, %7183
  %7371 = load i32, ptr %1266, align 4
  %7372 = icmp slt i32 %7371, 0
  br i1 %7372, label %7373, label %7416

7373:                                             ; preds = %7370
  %7374 = load i32, ptr %1263, align 4
  %7375 = add i32 %7374, -1
  store i32 %7375, ptr %1263, align 4
  %7376 = load i32, ptr %1266, align 4
  %7377 = load i32, ptr %1267, align 4
  %7378 = load i32, ptr %1268, align 4
  %7379 = load i32, ptr %1260, align 4
  %7380 = load i32, ptr %1261, align 4
  store i32 %7376, ptr %1171, align 4
  store i32 %7377, ptr %1172, align 4
  store i32 %7378, ptr %1173, align 4
  store i32 0, ptr %1174, align 4
  store i32 %7379, ptr %1175, align 4
  store i32 %7380, ptr %1176, align 4
  store ptr %1266, ptr %1177, align 8
  store ptr %1267, ptr %1178, align 8
  store ptr %1268, ptr %1179, align 8
  %7381 = load i32, ptr %1173, align 4
  %7382 = load i32, ptr %1176, align 4
  %7383 = add i32 %7381, %7382
  store i32 %7383, ptr %1182, align 4
  %7384 = load i32, ptr %1182, align 4
  %7385 = load i32, ptr %1173, align 4
  %7386 = icmp ult i32 %7384, %7385
  %7387 = zext i1 %7386 to i32
  store i32 %7387, ptr %1184, align 4
  %7388 = load i32, ptr %1172, align 4
  %7389 = load i32, ptr %1175, align 4
  %7390 = add i32 %7388, %7389
  store i32 %7390, ptr %1181, align 4
  %7391 = load i32, ptr %1181, align 4
  %7392 = load i32, ptr %1172, align 4
  %7393 = icmp ult i32 %7391, %7392
  %7394 = zext i1 %7393 to i32
  store i32 %7394, ptr %1183, align 4
  %7395 = load i32, ptr %1171, align 4
  %7396 = load i32, ptr %1174, align 4
  %7397 = add i32 %7395, %7396
  store i32 %7397, ptr %1180, align 4
  %7398 = load i32, ptr %1184, align 4
  %7399 = load i32, ptr %1181, align 4
  %7400 = add i32 %7399, %7398
  store i32 %7400, ptr %1181, align 4
  %7401 = load i32, ptr %1181, align 4
  %7402 = load i32, ptr %1184, align 4
  %7403 = icmp ult i32 %7401, %7402
  %7404 = zext i1 %7403 to i32
  %7405 = load i32, ptr %1180, align 4
  %7406 = add i32 %7405, %7404
  store i32 %7406, ptr %1180, align 4
  %7407 = load i32, ptr %1183, align 4
  %7408 = load i32, ptr %1180, align 4
  %7409 = add i32 %7408, %7407
  store i32 %7409, ptr %1180, align 4
  %7410 = load i32, ptr %1182, align 4
  %7411 = load ptr, ptr %1179, align 8
  store i32 %7410, ptr %7411, align 4
  %7412 = load i32, ptr %1181, align 4
  %7413 = load ptr, ptr %1178, align 8
  store i32 %7412, ptr %7413, align 4
  %7414 = load i32, ptr %1180, align 4
  %7415 = load ptr, ptr %1177, align 8
  store i32 %7414, ptr %7415, align 4
  br label %7370, !llvm.loop !9

7416:                                             ; preds = %7370
  %7417 = load i32, ptr %1266, align 4
  %7418 = load i32, ptr %1267, align 4
  %7419 = or i32 %7417, %7418
  %7420 = load i32, ptr %1268, align 4
  %7421 = or i32 %7419, %7420
  %7422 = icmp ne i32 %7421, 0
  %7423 = zext i1 %7422 to i32
  %7424 = load i32, ptr %1263, align 4
  %7425 = or i32 %7424, %7423
  store i32 %7425, ptr %1263, align 4
  br label %7426

7426:                                             ; preds = %7416, %estimateDiv64To32.exit
  %7427 = load i32, ptr %1262, align 4
  %7428 = load i32, ptr %1263, align 4
  store i32 %7427, ptr %1185, align 4
  store i32 %7428, ptr %1186, align 4
  store i32 0, ptr %1187, align 4
  store i32 11, ptr %1188, align 4
  store ptr %1262, ptr %1189, align 8
  store ptr %1263, ptr %1190, align 8
  store ptr %1264, ptr %1191, align 8
  %7429 = load i32, ptr %1188, align 4
  %7430 = sub nsw i32 0, %7429
  %7431 = and i32 %7430, 31
  store i32 %7431, ptr %1195, align 4
  %7432 = load i32, ptr %1188, align 4
  %7433 = icmp eq i32 %7432, 0
  br i1 %7433, label %7434, label %7438

7434:                                             ; preds = %7426
  %7435 = load i32, ptr %1187, align 4
  store i32 %7435, ptr %1194, align 4
  %7436 = load i32, ptr %1186, align 4
  store i32 %7436, ptr %1193, align 4
  %7437 = load i32, ptr %1185, align 4
  store i32 %7437, ptr %1192, align 4
  br label %shift64ExtraRightJamming.exit25

7438:                                             ; preds = %7426
  %7439 = load i32, ptr %1188, align 4
  %7440 = icmp slt i32 %7439, 32
  br i1 %7440, label %7441, label %7455

7441:                                             ; preds = %7438
  %7442 = load i32, ptr %1186, align 4
  %7443 = load i32, ptr %1195, align 4
  %7444 = shl i32 %7442, %7443
  store i32 %7444, ptr %1194, align 4
  %7445 = load i32, ptr %1185, align 4
  %7446 = load i32, ptr %1195, align 4
  %7447 = shl i32 %7445, %7446
  %7448 = load i32, ptr %1186, align 4
  %7449 = load i32, ptr %1188, align 4
  %7450 = lshr i32 %7448, %7449
  %7451 = or i32 %7447, %7450
  store i32 %7451, ptr %1193, align 4
  %7452 = load i32, ptr %1185, align 4
  %7453 = load i32, ptr %1188, align 4
  %7454 = lshr i32 %7452, %7453
  store i32 %7454, ptr %1192, align 4
  br label %7488

7455:                                             ; preds = %7438
  %7456 = load i32, ptr %1188, align 4
  %7457 = icmp eq i32 %7456, 32
  br i1 %7457, label %7458, label %7461

7458:                                             ; preds = %7455
  %7459 = load i32, ptr %1186, align 4
  store i32 %7459, ptr %1194, align 4
  %7460 = load i32, ptr %1185, align 4
  store i32 %7460, ptr %1193, align 4
  br label %7487

7461:                                             ; preds = %7455
  %7462 = load i32, ptr %1186, align 4
  %7463 = load i32, ptr %1187, align 4
  %7464 = or i32 %7463, %7462
  store i32 %7464, ptr %1187, align 4
  %7465 = load i32, ptr %1188, align 4
  %7466 = icmp slt i32 %7465, 64
  br i1 %7466, label %7467, label %7475

7467:                                             ; preds = %7461
  %7468 = load i32, ptr %1185, align 4
  %7469 = load i32, ptr %1195, align 4
  %7470 = shl i32 %7468, %7469
  store i32 %7470, ptr %1194, align 4
  %7471 = load i32, ptr %1185, align 4
  %7472 = load i32, ptr %1188, align 4
  %7473 = and i32 %7472, 31
  %7474 = lshr i32 %7471, %7473
  store i32 %7474, ptr %1193, align 4
  br label %7486

7475:                                             ; preds = %7461
  %7476 = load i32, ptr %1188, align 4
  %7477 = icmp eq i32 %7476, 64
  br i1 %7477, label %7478, label %7480

7478:                                             ; preds = %7475
  %7479 = load i32, ptr %1185, align 4
  br label %7484

7480:                                             ; preds = %7475
  %7481 = load i32, ptr %1185, align 4
  %7482 = icmp ne i32 %7481, 0
  %7483 = zext i1 %7482 to i32
  br label %7484

7484:                                             ; preds = %7480, %7478
  %7485 = phi i32 [ %7479, %7478 ], [ %7483, %7480 ]
  store i32 %7485, ptr %1194, align 4
  store i32 0, ptr %1193, align 4
  br label %7486

7486:                                             ; preds = %7484, %7467
  br label %7487

7487:                                             ; preds = %7486, %7458
  store i32 0, ptr %1192, align 4
  br label %7488

7488:                                             ; preds = %7487, %7441
  %7489 = load i32, ptr %1187, align 4
  %7490 = icmp ne i32 %7489, 0
  %7491 = zext i1 %7490 to i32
  %7492 = load i32, ptr %1194, align 4
  %7493 = or i32 %7492, %7491
  store i32 %7493, ptr %1194, align 4
  br label %shift64ExtraRightJamming.exit25

shift64ExtraRightJamming.exit25:                  ; preds = %7434, %7488
  %7494 = load i32, ptr %1194, align 4
  %7495 = load ptr, ptr %1191, align 8
  store i32 %7494, ptr %7495, align 4
  %7496 = load i32, ptr %1193, align 4
  %7497 = load ptr, ptr %1190, align 8
  store i32 %7496, ptr %7497, align 4
  %7498 = load i32, ptr %1192, align 4
  %7499 = load ptr, ptr %1189, align 8
  store i32 %7498, ptr %7499, align 4
  %7500 = load i32, ptr %1254, align 4
  %7501 = load i32, ptr %1257, align 4
  %7502 = load i32, ptr %1262, align 4
  %7503 = load i32, ptr %1263, align 4
  %7504 = load i32, ptr %1264, align 4
  store i32 %7500, ptr %1240, align 4
  store i32 %7501, ptr %1241, align 4
  store i32 %7502, ptr %1242, align 4
  store i32 %7503, ptr %1243, align 4
  store i32 %7504, ptr %1244, align 4
  %7505 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %7505, ptr %1245, align 4
  %7506 = load i32, ptr %1245, align 4
  %7507 = icmp eq i32 %7506, 0
  %7508 = zext i1 %7507 to i32
  store i32 %7508, ptr %1246, align 4
  %7509 = load i32, ptr %1244, align 4
  %7510 = icmp slt i32 %7509, 0
  %7511 = zext i1 %7510 to i32
  store i32 %7511, ptr %1247, align 4
  %7512 = load i32, ptr %1246, align 4
  %7513 = icmp ne i32 %7512, 0
  br i1 %7513, label %7541, label %7514

7514:                                             ; preds = %shift64ExtraRightJamming.exit25
  %7515 = load i32, ptr %1245, align 4
  %7516 = icmp eq i32 %7515, 1
  br i1 %7516, label %7517, label %7518

7517:                                             ; preds = %7514
  store i32 0, ptr %1247, align 4
  br label %7540

7518:                                             ; preds = %7514
  %7519 = load i32, ptr %1240, align 4
  %7520 = icmp ne i32 %7519, 0
  br i1 %7520, label %7521, label %7530

7521:                                             ; preds = %7518
  %7522 = load i32, ptr %1245, align 4
  %7523 = icmp eq i32 %7522, 2
  br i1 %7523, label %7524, label %7527

7524:                                             ; preds = %7521
  %7525 = load i32, ptr %1244, align 4
  %7526 = icmp ne i32 %7525, 0
  br label %7527

7527:                                             ; preds = %7524, %7521
  %7528 = phi i1 [ false, %7521 ], [ %7526, %7524 ]
  %7529 = zext i1 %7528 to i32
  store i32 %7529, ptr %1247, align 4
  br label %7539

7530:                                             ; preds = %7518
  %7531 = load i32, ptr %1245, align 4
  %7532 = icmp eq i32 %7531, 3
  br i1 %7532, label %7533, label %7536

7533:                                             ; preds = %7530
  %7534 = load i32, ptr %1244, align 4
  %7535 = icmp ne i32 %7534, 0
  br label %7536

7536:                                             ; preds = %7533, %7530
  %7537 = phi i1 [ false, %7530 ], [ %7535, %7533 ]
  %7538 = zext i1 %7537 to i32
  store i32 %7538, ptr %1247, align 4
  br label %7539

7539:                                             ; preds = %7536, %7527
  br label %7540

7540:                                             ; preds = %7539, %7517
  br label %7541

7541:                                             ; preds = %7540, %shift64ExtraRightJamming.exit25
  %7542 = load i32, ptr %1241, align 4
  %7543 = trunc i32 %7542 to i16
  %7544 = zext i16 %7543 to i32
  %7545 = icmp sle i32 2045, %7544
  br i1 %7545, label %7546, label %7760

7546:                                             ; preds = %7541
  %7547 = load i32, ptr %1241, align 4
  %7548 = icmp slt i32 2045, %7547
  br i1 %7548, label %7568, label %7549

7549:                                             ; preds = %7546
  %7550 = load i32, ptr %1241, align 4
  %7551 = icmp eq i32 %7550, 2045
  br i1 %7551, label %7552, label %7610

7552:                                             ; preds = %7549
  %7553 = load i32, ptr %1242, align 4
  %7554 = load i32, ptr %1243, align 4
  store i32 2097151, ptr %1196, align 4
  store i32 -1, ptr %1197, align 4
  store i32 %7553, ptr %1198, align 4
  store i32 %7554, ptr %1199, align 4
  %7555 = load i32, ptr %1196, align 4
  %7556 = load i32, ptr %1198, align 4
  %7557 = icmp eq i32 %7555, %7556
  br i1 %7557, label %7558, label %eq64.exit24

7558:                                             ; preds = %7552
  %7559 = load i32, ptr %1197, align 4
  %7560 = load i32, ptr %1199, align 4
  %7561 = icmp eq i32 %7559, %7560
  br label %eq64.exit24

eq64.exit24:                                      ; preds = %7552, %7558
  %7562 = phi i1 [ false, %7552 ], [ %7561, %7558 ]
  %7563 = zext i1 %7562 to i32
  %7564 = icmp ne i32 %7563, 0
  br i1 %7564, label %7565, label %7610

7565:                                             ; preds = %eq64.exit24
  %7566 = load i32, ptr %1247, align 4
  %7567 = icmp ne i32 %7566, 0
  br i1 %7567, label %7568, label %7610

7568:                                             ; preds = %7565, %7546
  store i32 5, ptr %1200, align 4
  %7569 = load i32, ptr %1200, align 4
  %7570 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7571 = or i32 %7570, %7569
  store i32 %7571, ptr @movlite_inline_float_exception_flags, align 4
  %7572 = load i32, ptr %1245, align 4
  %7573 = icmp eq i32 %7572, 1
  br i1 %7573, label %7586, label %7574

7574:                                             ; preds = %7568
  %7575 = load i32, ptr %1240, align 4
  %7576 = icmp ne i32 %7575, 0
  br i1 %7576, label %7577, label %7580

7577:                                             ; preds = %7574
  %7578 = load i32, ptr %1245, align 4
  %7579 = icmp eq i32 %7578, 3
  br i1 %7579, label %7586, label %7580

7580:                                             ; preds = %7577, %7574
  %7581 = load i32, ptr %1240, align 4
  %7582 = icmp ne i32 %7581, 0
  br i1 %7582, label %7598, label %7583

7583:                                             ; preds = %7580
  %7584 = load i32, ptr %1245, align 4
  %7585 = icmp eq i32 %7584, 2
  br i1 %7585, label %7586, label %7598

7586:                                             ; preds = %7583, %7577, %7568
  %7587 = load i32, ptr %1240, align 4
  store i32 %7587, ptr %1202, align 4
  store i32 2046, ptr %1203, align 4
  store i32 1048575, ptr %1204, align 4
  store i32 -1, ptr %1205, align 4
  %7588 = load i32, ptr %1205, align 4
  %7589 = getelementptr inbounds nuw %struct.float64, ptr %1201, i32 0, i32 1
  store i32 %7588, ptr %7589, align 4
  %7590 = load i32, ptr %1202, align 4
  %7591 = shl i32 %7590, 31
  %7592 = load i32, ptr %1203, align 4
  %7593 = shl i32 %7592, 20
  %7594 = add i32 %7591, %7593
  %7595 = load i32, ptr %1204, align 4
  %7596 = add i32 %7594, %7595
  store i32 %7596, ptr %1201, align 4
  %7597 = load i64, ptr %1201, align 4
  store i64 %7597, ptr %1239, align 4
  br label %roundAndPackFloat64.exit21

7598:                                             ; preds = %7583, %7580
  %7599 = load i32, ptr %1240, align 4
  store i32 %7599, ptr %1207, align 4
  store i32 2047, ptr %1208, align 4
  store i32 0, ptr %1209, align 4
  store i32 0, ptr %1210, align 4
  %7600 = load i32, ptr %1210, align 4
  %7601 = getelementptr inbounds nuw %struct.float64, ptr %1206, i32 0, i32 1
  store i32 %7600, ptr %7601, align 4
  %7602 = load i32, ptr %1207, align 4
  %7603 = shl i32 %7602, 31
  %7604 = load i32, ptr %1208, align 4
  %7605 = shl i32 %7604, 20
  %7606 = add i32 %7603, %7605
  %7607 = load i32, ptr %1209, align 4
  %7608 = add i32 %7606, %7607
  store i32 %7608, ptr %1206, align 4
  %7609 = load i64, ptr %1206, align 4
  store i64 %7609, ptr %1239, align 4
  br label %roundAndPackFloat64.exit21

7610:                                             ; preds = %7565, %eq64.exit24, %7549
  %7611 = load i32, ptr %1241, align 4
  %7612 = icmp slt i32 %7611, 0
  br i1 %7612, label %7613, label %7759

7613:                                             ; preds = %7610
  %7614 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %7615 = icmp eq i32 %7614, 1
  br i1 %7615, label %7641, label %7616

7616:                                             ; preds = %7613
  %7617 = load i32, ptr %1241, align 4
  %7618 = icmp slt i32 %7617, -1
  br i1 %7618, label %7641, label %7619

7619:                                             ; preds = %7616
  %7620 = load i32, ptr %1247, align 4
  %7621 = icmp ne i32 %7620, 0
  br i1 %7621, label %7622, label %7641

7622:                                             ; preds = %7619
  %7623 = load i32, ptr %1242, align 4
  %7624 = load i32, ptr %1243, align 4
  store i32 %7623, ptr %1211, align 4
  store i32 %7624, ptr %1212, align 4
  store i32 2097151, ptr %1213, align 4
  store i32 -1, ptr %1214, align 4
  %7625 = load i32, ptr %1211, align 4
  %7626 = load i32, ptr %1213, align 4
  %7627 = icmp ult i32 %7625, %7626
  br i1 %7627, label %lt64.exit23, label %7628

7628:                                             ; preds = %7622
  %7629 = load i32, ptr %1211, align 4
  %7630 = load i32, ptr %1213, align 4
  %7631 = icmp eq i32 %7629, %7630
  br i1 %7631, label %7632, label %7636

7632:                                             ; preds = %7628
  %7633 = load i32, ptr %1212, align 4
  %7634 = load i32, ptr %1214, align 4
  %7635 = icmp ult i32 %7633, %7634
  br label %7636

7636:                                             ; preds = %7632, %7628
  %7637 = phi i1 [ false, %7628 ], [ %7635, %7632 ]
  br label %lt64.exit23

lt64.exit23:                                      ; preds = %7622, %7636
  %7638 = phi i1 [ true, %7622 ], [ %7637, %7636 ]
  %7639 = zext i1 %7638 to i32
  %7640 = icmp ne i32 %7639, 0
  br label %7641

7641:                                             ; preds = %lt64.exit23, %7619, %7616, %7613
  %7642 = phi i1 [ true, %7619 ], [ true, %7616 ], [ true, %7613 ], [ %7640, %lt64.exit23 ]
  %7643 = zext i1 %7642 to i32
  store i32 %7643, ptr %1248, align 4
  %7644 = load i32, ptr %1242, align 4
  %7645 = load i32, ptr %1243, align 4
  %7646 = load i32, ptr %1244, align 4
  %7647 = load i32, ptr %1241, align 4
  %7648 = sub nsw i32 0, %7647
  store i32 %7644, ptr %1215, align 4
  store i32 %7645, ptr %1216, align 4
  store i32 %7646, ptr %1217, align 4
  store i32 %7648, ptr %1218, align 4
  store ptr %1242, ptr %1219, align 8
  store ptr %1243, ptr %1220, align 8
  store ptr %1244, ptr %1221, align 8
  %7649 = load i32, ptr %1218, align 4
  %7650 = sub nsw i32 0, %7649
  %7651 = and i32 %7650, 31
  store i32 %7651, ptr %1225, align 4
  %7652 = load i32, ptr %1218, align 4
  %7653 = icmp eq i32 %7652, 0
  br i1 %7653, label %7654, label %7658

7654:                                             ; preds = %7641
  %7655 = load i32, ptr %1217, align 4
  store i32 %7655, ptr %1224, align 4
  %7656 = load i32, ptr %1216, align 4
  store i32 %7656, ptr %1223, align 4
  %7657 = load i32, ptr %1215, align 4
  store i32 %7657, ptr %1222, align 4
  br label %shift64ExtraRightJamming.exit22

7658:                                             ; preds = %7641
  %7659 = load i32, ptr %1218, align 4
  %7660 = icmp slt i32 %7659, 32
  br i1 %7660, label %7661, label %7675

7661:                                             ; preds = %7658
  %7662 = load i32, ptr %1216, align 4
  %7663 = load i32, ptr %1225, align 4
  %7664 = shl i32 %7662, %7663
  store i32 %7664, ptr %1224, align 4
  %7665 = load i32, ptr %1215, align 4
  %7666 = load i32, ptr %1225, align 4
  %7667 = shl i32 %7665, %7666
  %7668 = load i32, ptr %1216, align 4
  %7669 = load i32, ptr %1218, align 4
  %7670 = lshr i32 %7668, %7669
  %7671 = or i32 %7667, %7670
  store i32 %7671, ptr %1223, align 4
  %7672 = load i32, ptr %1215, align 4
  %7673 = load i32, ptr %1218, align 4
  %7674 = lshr i32 %7672, %7673
  store i32 %7674, ptr %1222, align 4
  br label %7708

7675:                                             ; preds = %7658
  %7676 = load i32, ptr %1218, align 4
  %7677 = icmp eq i32 %7676, 32
  br i1 %7677, label %7678, label %7681

7678:                                             ; preds = %7675
  %7679 = load i32, ptr %1216, align 4
  store i32 %7679, ptr %1224, align 4
  %7680 = load i32, ptr %1215, align 4
  store i32 %7680, ptr %1223, align 4
  br label %7707

7681:                                             ; preds = %7675
  %7682 = load i32, ptr %1216, align 4
  %7683 = load i32, ptr %1217, align 4
  %7684 = or i32 %7683, %7682
  store i32 %7684, ptr %1217, align 4
  %7685 = load i32, ptr %1218, align 4
  %7686 = icmp slt i32 %7685, 64
  br i1 %7686, label %7687, label %7695

7687:                                             ; preds = %7681
  %7688 = load i32, ptr %1215, align 4
  %7689 = load i32, ptr %1225, align 4
  %7690 = shl i32 %7688, %7689
  store i32 %7690, ptr %1224, align 4
  %7691 = load i32, ptr %1215, align 4
  %7692 = load i32, ptr %1218, align 4
  %7693 = and i32 %7692, 31
  %7694 = lshr i32 %7691, %7693
  store i32 %7694, ptr %1223, align 4
  br label %7706

7695:                                             ; preds = %7681
  %7696 = load i32, ptr %1218, align 4
  %7697 = icmp eq i32 %7696, 64
  br i1 %7697, label %7698, label %7700

7698:                                             ; preds = %7695
  %7699 = load i32, ptr %1215, align 4
  br label %7704

7700:                                             ; preds = %7695
  %7701 = load i32, ptr %1215, align 4
  %7702 = icmp ne i32 %7701, 0
  %7703 = zext i1 %7702 to i32
  br label %7704

7704:                                             ; preds = %7700, %7698
  %7705 = phi i32 [ %7699, %7698 ], [ %7703, %7700 ]
  store i32 %7705, ptr %1224, align 4
  store i32 0, ptr %1223, align 4
  br label %7706

7706:                                             ; preds = %7704, %7687
  br label %7707

7707:                                             ; preds = %7706, %7678
  store i32 0, ptr %1222, align 4
  br label %7708

7708:                                             ; preds = %7707, %7661
  %7709 = load i32, ptr %1217, align 4
  %7710 = icmp ne i32 %7709, 0
  %7711 = zext i1 %7710 to i32
  %7712 = load i32, ptr %1224, align 4
  %7713 = or i32 %7712, %7711
  store i32 %7713, ptr %1224, align 4
  br label %shift64ExtraRightJamming.exit22

shift64ExtraRightJamming.exit22:                  ; preds = %7654, %7708
  %7714 = load i32, ptr %1224, align 4
  %7715 = load ptr, ptr %1221, align 8
  store i32 %7714, ptr %7715, align 4
  %7716 = load i32, ptr %1223, align 4
  %7717 = load ptr, ptr %1220, align 8
  store i32 %7716, ptr %7717, align 4
  %7718 = load i32, ptr %1222, align 4
  %7719 = load ptr, ptr %1219, align 8
  store i32 %7718, ptr %7719, align 4
  store i32 0, ptr %1241, align 4
  %7720 = load i32, ptr %1248, align 4
  %7721 = icmp ne i32 %7720, 0
  br i1 %7721, label %7722, label %7729

7722:                                             ; preds = %shift64ExtraRightJamming.exit22
  %7723 = load i32, ptr %1244, align 4
  %7724 = icmp ne i32 %7723, 0
  br i1 %7724, label %7725, label %7729

7725:                                             ; preds = %7722
  store i32 2, ptr %1226, align 4
  %7726 = load i32, ptr %1226, align 4
  %7727 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7728 = or i32 %7727, %7726
  store i32 %7728, ptr @movlite_inline_float_exception_flags, align 4
  br label %7729

7729:                                             ; preds = %7725, %7722, %shift64ExtraRightJamming.exit22
  %7730 = load i32, ptr %1246, align 4
  %7731 = icmp ne i32 %7730, 0
  br i1 %7731, label %7732, label %7736

7732:                                             ; preds = %7729
  %7733 = load i32, ptr %1244, align 4
  %7734 = icmp slt i32 %7733, 0
  %7735 = zext i1 %7734 to i32
  store i32 %7735, ptr %1247, align 4
  br label %7758

7736:                                             ; preds = %7729
  %7737 = load i32, ptr %1240, align 4
  %7738 = icmp ne i32 %7737, 0
  br i1 %7738, label %7739, label %7748

7739:                                             ; preds = %7736
  %7740 = load i32, ptr %1245, align 4
  %7741 = icmp eq i32 %7740, 2
  br i1 %7741, label %7742, label %7745

7742:                                             ; preds = %7739
  %7743 = load i32, ptr %1244, align 4
  %7744 = icmp ne i32 %7743, 0
  br label %7745

7745:                                             ; preds = %7742, %7739
  %7746 = phi i1 [ false, %7739 ], [ %7744, %7742 ]
  %7747 = zext i1 %7746 to i32
  store i32 %7747, ptr %1247, align 4
  br label %7757

7748:                                             ; preds = %7736
  %7749 = load i32, ptr %1245, align 4
  %7750 = icmp eq i32 %7749, 3
  br i1 %7750, label %7751, label %7754

7751:                                             ; preds = %7748
  %7752 = load i32, ptr %1244, align 4
  %7753 = icmp ne i32 %7752, 0
  br label %7754

7754:                                             ; preds = %7751, %7748
  %7755 = phi i1 [ false, %7748 ], [ %7753, %7751 ]
  %7756 = zext i1 %7755 to i32
  store i32 %7756, ptr %1247, align 4
  br label %7757

7757:                                             ; preds = %7754, %7745
  br label %7758

7758:                                             ; preds = %7757, %7732
  br label %7759

7759:                                             ; preds = %7758, %7610
  br label %7760

7760:                                             ; preds = %7759, %7541
  %7761 = load i32, ptr %1244, align 4
  %7762 = icmp ne i32 %7761, 0
  br i1 %7762, label %7763, label %7766

7763:                                             ; preds = %7760
  %7764 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7765 = or i32 %7764, 1
  store i32 %7765, ptr @movlite_inline_float_exception_flags, align 4
  br label %7766

7766:                                             ; preds = %7763, %7760
  %7767 = load i32, ptr %1247, align 4
  %7768 = icmp ne i32 %7767, 0
  br i1 %7768, label %7769, label %7796

7769:                                             ; preds = %7766
  %7770 = load i32, ptr %1242, align 4
  %7771 = load i32, ptr %1243, align 4
  store i32 %7770, ptr %1227, align 4
  store i32 %7771, ptr %1228, align 4
  store i32 0, ptr %1229, align 4
  store i32 1, ptr %1230, align 4
  store ptr %1242, ptr %1231, align 8
  store ptr %1243, ptr %1232, align 8
  %7772 = load i32, ptr %1228, align 4
  %7773 = load i32, ptr %1230, align 4
  %7774 = add i32 %7772, %7773
  store i32 %7774, ptr %1233, align 4
  %7775 = load i32, ptr %1233, align 4
  %7776 = load ptr, ptr %1232, align 8
  store i32 %7775, ptr %7776, align 4
  %7777 = load i32, ptr %1227, align 4
  %7778 = load i32, ptr %1229, align 4
  %7779 = add i32 %7777, %7778
  %7780 = load i32, ptr %1233, align 4
  %7781 = load i32, ptr %1228, align 4
  %7782 = icmp ult i32 %7780, %7781
  %7783 = zext i1 %7782 to i32
  %7784 = add i32 %7779, %7783
  %7785 = load ptr, ptr %1231, align 8
  store i32 %7784, ptr %7785, align 4
  %7786 = load i32, ptr %1244, align 4
  %7787 = load i32, ptr %1244, align 4
  %7788 = add i32 %7786, %7787
  %7789 = icmp eq i32 %7788, 0
  %7790 = zext i1 %7789 to i32
  %7791 = load i32, ptr %1246, align 4
  %7792 = and i32 %7790, %7791
  %7793 = xor i32 %7792, -1
  %7794 = load i32, ptr %1243, align 4
  %7795 = and i32 %7794, %7793
  store i32 %7795, ptr %1243, align 4
  br label %7803

7796:                                             ; preds = %7766
  %7797 = load i32, ptr %1242, align 4
  %7798 = load i32, ptr %1243, align 4
  %7799 = or i32 %7797, %7798
  %7800 = icmp eq i32 %7799, 0
  br i1 %7800, label %7801, label %7802

7801:                                             ; preds = %7796
  store i32 0, ptr %1241, align 4
  br label %7802

7802:                                             ; preds = %7801, %7796
  br label %7803

7803:                                             ; preds = %7802, %7769
  %7804 = load i32, ptr %1240, align 4
  %7805 = load i32, ptr %1241, align 4
  %7806 = load i32, ptr %1242, align 4
  %7807 = load i32, ptr %1243, align 4
  store i32 %7804, ptr %1235, align 4
  store i32 %7805, ptr %1236, align 4
  store i32 %7806, ptr %1237, align 4
  store i32 %7807, ptr %1238, align 4
  %7808 = load i32, ptr %1238, align 4
  %7809 = getelementptr inbounds nuw %struct.float64, ptr %1234, i32 0, i32 1
  store i32 %7808, ptr %7809, align 4
  %7810 = load i32, ptr %1235, align 4
  %7811 = shl i32 %7810, 31
  %7812 = load i32, ptr %1236, align 4
  %7813 = shl i32 %7812, 20
  %7814 = add i32 %7811, %7813
  %7815 = load i32, ptr %1237, align 4
  %7816 = add i32 %7814, %7815
  store i32 %7816, ptr %1234, align 4
  %7817 = load i64, ptr %1234, align 4
  store i64 %7817, ptr %1239, align 4
  br label %roundAndPackFloat64.exit21

roundAndPackFloat64.exit21:                       ; preds = %7586, %7598, %7803
  %7818 = load i64, ptr %1239, align 4
  store i64 %7818, ptr %1249, align 4
  br label %float64_div.exit

float64_div.exit:                                 ; preds = %propagateFloat64NaN.exit51, %propagateFloat64NaN.exit44, %6066, %propagateFloat64NaN.exit37, %6254, %6282, %6287, %6419, %roundAndPackFloat64.exit21
  %7819 = load i64, ptr %1249, align 4
  %7820 = shl i64 %7819, 32
  %7821 = lshr i64 %7819, 32
  %7822 = or i64 %7820, %7821
  %7823 = bitcast i64 %7822 to double
  store double %7823, ptr %1573, align 8
  %7824 = load double, ptr %1573, align 8
  %7825 = bitcast double %7824 to i64
  %7826 = shl i64 %7825, 32
  %7827 = lshr i64 %7825, 32
  %7828 = or i64 %7826, %7827
  store i64 %7828, ptr %1540, align 4
  store i64 -7378697626696705639, ptr %1541, align 4
  %7829 = load i64, ptr %1540, align 4
  store i64 %7829, ptr %1274, align 4
  %7830 = getelementptr inbounds nuw %struct.float64, ptr %1274, i32 0, i32 1
  %7831 = load i32, ptr %7830, align 4
  store i32 %7831, ptr %1549, align 4
  %7832 = load i64, ptr %1540, align 4
  store i64 %7832, ptr %1275, align 4
  %7833 = load i32, ptr %1275, align 4
  %7834 = and i32 %7833, 1048575
  store i32 %7834, ptr %1548, align 4
  %7835 = load i64, ptr %1540, align 4
  store i64 %7835, ptr %1276, align 4
  %7836 = load i32, ptr %1276, align 4
  %7837 = lshr i32 %7836, 20
  %7838 = and i32 %7837, 2047
  store i32 %7838, ptr %1545, align 4
  %7839 = load i64, ptr %1540, align 4
  store i64 %7839, ptr %1277, align 4
  %7840 = load i32, ptr %1277, align 4
  %7841 = lshr i32 %7840, 31
  store i32 %7841, ptr %1542, align 4
  %7842 = load i64, ptr %1541, align 4
  store i64 %7842, ptr %1278, align 4
  %7843 = getelementptr inbounds nuw %struct.float64, ptr %1278, i32 0, i32 1
  %7844 = load i32, ptr %7843, align 4
  store i32 %7844, ptr %1551, align 4
  %7845 = load i64, ptr %1541, align 4
  store i64 %7845, ptr %1279, align 4
  %7846 = load i32, ptr %1279, align 4
  %7847 = and i32 %7846, 1048575
  store i32 %7847, ptr %1550, align 4
  %7848 = load i64, ptr %1541, align 4
  store i64 %7848, ptr %1280, align 4
  %7849 = load i32, ptr %1280, align 4
  %7850 = lshr i32 %7849, 20
  %7851 = and i32 %7850, 2047
  store i32 %7851, ptr %1546, align 4
  %7852 = load i64, ptr %1541, align 4
  store i64 %7852, ptr %1281, align 4
  %7853 = load i32, ptr %1281, align 4
  %7854 = lshr i32 %7853, 31
  store i32 %7854, ptr %1543, align 4
  %7855 = load i32, ptr %1542, align 4
  %7856 = load i32, ptr %1543, align 4
  %7857 = xor i32 %7855, %7856
  store i32 %7857, ptr %1544, align 4
  %7858 = load i32, ptr %1545, align 4
  %7859 = icmp eq i32 %7858, 2047
  br i1 %7859, label %7860, label %8061

7860:                                             ; preds = %float64_div.exit
  %7861 = load i32, ptr %1548, align 4
  %7862 = load i32, ptr %1549, align 4
  %7863 = or i32 %7861, %7862
  %7864 = icmp ne i32 %7863, 0
  br i1 %7864, label %7873, label %7865

7865:                                             ; preds = %7860
  %7866 = load i32, ptr %1546, align 4
  %7867 = icmp eq i32 %7866, 2047
  br i1 %7867, label %7868, label %8041

7868:                                             ; preds = %7865
  %7869 = load i32, ptr %1550, align 4
  %7870 = load i32, ptr %1551, align 4
  %7871 = or i32 %7869, %7870
  %7872 = icmp ne i32 %7871, 0
  br i1 %7872, label %7873, label %8041

7873:                                             ; preds = %7868, %7860
  %7874 = load i64, ptr %1540, align 4
  %7875 = load i64, ptr %1541, align 4
  store i64 %7874, ptr %1296, align 4
  store i64 %7875, ptr %1297, align 4
  %7876 = load i64, ptr %1296, align 4
  store i64 %7876, ptr %1282, align 4
  %7877 = load i32, ptr %1282, align 4
  %7878 = shl i32 %7877, 1
  %7879 = icmp ule i32 -2097152, %7878
  br i1 %7879, label %7880, label %float64_is_nan.exit20

7880:                                             ; preds = %7873
  %7881 = getelementptr inbounds nuw %struct.float64, ptr %1282, i32 0, i32 1
  %7882 = load i32, ptr %7881, align 4
  %7883 = icmp ne i32 %7882, 0
  br i1 %7883, label %7888, label %7884

7884:                                             ; preds = %7880
  %7885 = load i32, ptr %1282, align 4
  %7886 = and i32 %7885, 1048575
  %7887 = icmp ne i32 %7886, 0
  br label %7888

7888:                                             ; preds = %7884, %7880
  %7889 = phi i1 [ true, %7880 ], [ %7887, %7884 ]
  br label %float64_is_nan.exit20

float64_is_nan.exit20:                            ; preds = %7873, %7888
  %7890 = phi i1 [ false, %7873 ], [ %7889, %7888 ]
  %7891 = zext i1 %7890 to i32
  store i32 %7891, ptr %1298, align 4
  %7892 = load i64, ptr %1296, align 4
  store i64 %7892, ptr %1283, align 4
  %7893 = load i32, ptr %1283, align 4
  %7894 = lshr i32 %7893, 19
  %7895 = and i32 %7894, 4095
  %7896 = icmp eq i32 %7895, 4094
  br i1 %7896, label %7897, label %float64_is_signaling_nan.exit19

7897:                                             ; preds = %float64_is_nan.exit20
  %7898 = getelementptr inbounds nuw %struct.float64, ptr %1283, i32 0, i32 1
  %7899 = load i32, ptr %7898, align 4
  %7900 = icmp ne i32 %7899, 0
  br i1 %7900, label %7905, label %7901

7901:                                             ; preds = %7897
  %7902 = load i32, ptr %1283, align 4
  %7903 = and i32 %7902, 524287
  %7904 = icmp ne i32 %7903, 0
  br label %7905

7905:                                             ; preds = %7901, %7897
  %7906 = phi i1 [ true, %7897 ], [ %7904, %7901 ]
  br label %float64_is_signaling_nan.exit19

float64_is_signaling_nan.exit19:                  ; preds = %float64_is_nan.exit20, %7905
  %7907 = phi i1 [ false, %float64_is_nan.exit20 ], [ %7906, %7905 ]
  %7908 = zext i1 %7907 to i32
  store i32 %7908, ptr %1299, align 4
  %7909 = load i64, ptr %1297, align 4
  store i64 %7909, ptr %1284, align 4
  %7910 = load i32, ptr %1284, align 4
  %7911 = shl i32 %7910, 1
  %7912 = icmp ule i32 -2097152, %7911
  br i1 %7912, label %7913, label %float64_is_nan.exit18

7913:                                             ; preds = %float64_is_signaling_nan.exit19
  %7914 = getelementptr inbounds nuw %struct.float64, ptr %1284, i32 0, i32 1
  %7915 = load i32, ptr %7914, align 4
  %7916 = icmp ne i32 %7915, 0
  br i1 %7916, label %7921, label %7917

7917:                                             ; preds = %7913
  %7918 = load i32, ptr %1284, align 4
  %7919 = and i32 %7918, 1048575
  %7920 = icmp ne i32 %7919, 0
  br label %7921

7921:                                             ; preds = %7917, %7913
  %7922 = phi i1 [ true, %7913 ], [ %7920, %7917 ]
  br label %float64_is_nan.exit18

float64_is_nan.exit18:                            ; preds = %float64_is_signaling_nan.exit19, %7921
  %7923 = phi i1 [ false, %float64_is_signaling_nan.exit19 ], [ %7922, %7921 ]
  %7924 = zext i1 %7923 to i32
  store i32 %7924, ptr %1300, align 4
  %7925 = load i64, ptr %1297, align 4
  store i64 %7925, ptr %1285, align 4
  %7926 = load i32, ptr %1285, align 4
  %7927 = lshr i32 %7926, 19
  %7928 = and i32 %7927, 4095
  %7929 = icmp eq i32 %7928, 4094
  br i1 %7929, label %7930, label %float64_is_signaling_nan.exit17

7930:                                             ; preds = %float64_is_nan.exit18
  %7931 = getelementptr inbounds nuw %struct.float64, ptr %1285, i32 0, i32 1
  %7932 = load i32, ptr %7931, align 4
  %7933 = icmp ne i32 %7932, 0
  br i1 %7933, label %7938, label %7934

7934:                                             ; preds = %7930
  %7935 = load i32, ptr %1285, align 4
  %7936 = and i32 %7935, 524287
  %7937 = icmp ne i32 %7936, 0
  br label %7938

7938:                                             ; preds = %7934, %7930
  %7939 = phi i1 [ true, %7930 ], [ %7937, %7934 ]
  br label %float64_is_signaling_nan.exit17

float64_is_signaling_nan.exit17:                  ; preds = %float64_is_nan.exit18, %7938
  %7940 = phi i1 [ false, %float64_is_nan.exit18 ], [ %7939, %7938 ]
  %7941 = zext i1 %7940 to i32
  store i32 %7941, ptr %1301, align 4
  %7942 = load i32, ptr %1296, align 4
  %7943 = or i32 %7942, 524288
  store i32 %7943, ptr %1296, align 4
  %7944 = load i32, ptr %1297, align 4
  %7945 = or i32 %7944, 524288
  store i32 %7945, ptr %1297, align 4
  %7946 = load i32, ptr %1299, align 4
  %7947 = load i32, ptr %1301, align 4
  %7948 = or i32 %7946, %7947
  %7949 = icmp ne i32 %7948, 0
  br i1 %7949, label %7950, label %7954

7950:                                             ; preds = %float64_is_signaling_nan.exit17
  store i32 16, ptr %1286, align 4
  %7951 = load i32, ptr %1286, align 4
  %7952 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7953 = or i32 %7952, %7951
  store i32 %7953, ptr @movlite_inline_float_exception_flags, align 4
  br label %7954

7954:                                             ; preds = %7950, %float64_is_signaling_nan.exit17
  %7955 = load i32, ptr %1299, align 4
  %7956 = icmp ne i32 %7955, 0
  br i1 %7956, label %7957, label %7967

7957:                                             ; preds = %7954
  %7958 = load i32, ptr %1301, align 4
  %7959 = icmp ne i32 %7958, 0
  br i1 %7959, label %7960, label %7961

7960:                                             ; preds = %7957
  br label %7980

7961:                                             ; preds = %7957
  %7962 = load i32, ptr %1300, align 4
  %7963 = icmp ne i32 %7962, 0
  br i1 %7963, label %7964, label %7965

7964:                                             ; preds = %7961
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1295, ptr align 4 %1297, i64 8, i1 false)
  br label %7966

7965:                                             ; preds = %7961
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1295, ptr align 4 %1296, i64 8, i1 false)
  br label %7966

7966:                                             ; preds = %7965, %7964
  br label %propagateFloat64NaN.exit14

7967:                                             ; preds = %7954
  %7968 = load i32, ptr %1298, align 4
  %7969 = icmp ne i32 %7968, 0
  br i1 %7969, label %7970, label %8039

7970:                                             ; preds = %7967
  %7971 = load i32, ptr %1301, align 4
  %7972 = load i32, ptr %1300, align 4
  %7973 = icmp ne i32 %7972, 0
  %7974 = xor i1 %7973, true
  %7975 = zext i1 %7974 to i32
  %7976 = or i32 %7971, %7975
  %7977 = icmp ne i32 %7976, 0
  br i1 %7977, label %7978, label %7979

7978:                                             ; preds = %7970
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1295, ptr align 4 %1296, i64 8, i1 false)
  br label %propagateFloat64NaN.exit14

7979:                                             ; preds = %7970
  br label %7980

7980:                                             ; preds = %7979, %7960
  %7981 = load i32, ptr %1296, align 4
  %7982 = shl i32 %7981, 1
  %7983 = getelementptr inbounds nuw %struct.float64, ptr %1296, i32 0, i32 1
  %7984 = load i32, ptr %7983, align 4
  %7985 = load i32, ptr %1297, align 4
  %7986 = shl i32 %7985, 1
  %7987 = getelementptr inbounds nuw %struct.float64, ptr %1297, i32 0, i32 1
  %7988 = load i32, ptr %7987, align 4
  store i32 %7982, ptr %1287, align 4
  store i32 %7984, ptr %1288, align 4
  store i32 %7986, ptr %1289, align 4
  store i32 %7988, ptr %1290, align 4
  %7989 = load i32, ptr %1287, align 4
  %7990 = load i32, ptr %1289, align 4
  %7991 = icmp ult i32 %7989, %7990
  br i1 %7991, label %lt64.exit16, label %7992

7992:                                             ; preds = %7980
  %7993 = load i32, ptr %1287, align 4
  %7994 = load i32, ptr %1289, align 4
  %7995 = icmp eq i32 %7993, %7994
  br i1 %7995, label %7996, label %8000

7996:                                             ; preds = %7992
  %7997 = load i32, ptr %1288, align 4
  %7998 = load i32, ptr %1290, align 4
  %7999 = icmp ult i32 %7997, %7998
  br label %8000

8000:                                             ; preds = %7996, %7992
  %8001 = phi i1 [ false, %7992 ], [ %7999, %7996 ]
  br label %lt64.exit16

lt64.exit16:                                      ; preds = %7980, %8000
  %8002 = phi i1 [ true, %7980 ], [ %8001, %8000 ]
  %8003 = zext i1 %8002 to i32
  %8004 = icmp ne i32 %8003, 0
  br i1 %8004, label %8005, label %8006

8005:                                             ; preds = %lt64.exit16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1295, ptr align 4 %1297, i64 8, i1 false)
  br label %propagateFloat64NaN.exit14

8006:                                             ; preds = %lt64.exit16
  %8007 = load i32, ptr %1297, align 4
  %8008 = shl i32 %8007, 1
  %8009 = getelementptr inbounds nuw %struct.float64, ptr %1297, i32 0, i32 1
  %8010 = load i32, ptr %8009, align 4
  %8011 = load i32, ptr %1296, align 4
  %8012 = shl i32 %8011, 1
  %8013 = getelementptr inbounds nuw %struct.float64, ptr %1296, i32 0, i32 1
  %8014 = load i32, ptr %8013, align 4
  store i32 %8008, ptr %1291, align 4
  store i32 %8010, ptr %1292, align 4
  store i32 %8012, ptr %1293, align 4
  store i32 %8014, ptr %1294, align 4
  %8015 = load i32, ptr %1291, align 4
  %8016 = load i32, ptr %1293, align 4
  %8017 = icmp ult i32 %8015, %8016
  br i1 %8017, label %lt64.exit15, label %8018

8018:                                             ; preds = %8006
  %8019 = load i32, ptr %1291, align 4
  %8020 = load i32, ptr %1293, align 4
  %8021 = icmp eq i32 %8019, %8020
  br i1 %8021, label %8022, label %8026

8022:                                             ; preds = %8018
  %8023 = load i32, ptr %1292, align 4
  %8024 = load i32, ptr %1294, align 4
  %8025 = icmp ult i32 %8023, %8024
  br label %8026

8026:                                             ; preds = %8022, %8018
  %8027 = phi i1 [ false, %8018 ], [ %8025, %8022 ]
  br label %lt64.exit15

lt64.exit15:                                      ; preds = %8006, %8026
  %8028 = phi i1 [ true, %8006 ], [ %8027, %8026 ]
  %8029 = zext i1 %8028 to i32
  %8030 = icmp ne i32 %8029, 0
  br i1 %8030, label %8031, label %8032

8031:                                             ; preds = %lt64.exit15
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1295, ptr align 4 %1296, i64 8, i1 false)
  br label %propagateFloat64NaN.exit14

8032:                                             ; preds = %lt64.exit15
  %8033 = load i32, ptr %1296, align 4
  %8034 = load i32, ptr %1297, align 4
  %8035 = icmp ult i32 %8033, %8034
  br i1 %8035, label %8036, label %8037

8036:                                             ; preds = %8032
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1295, ptr align 4 %1296, i64 8, i1 false)
  br label %8038

8037:                                             ; preds = %8032
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1295, ptr align 4 %1297, i64 8, i1 false)
  br label %8038

8038:                                             ; preds = %8037, %8036
  br label %propagateFloat64NaN.exit14

8039:                                             ; preds = %7967
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1295, ptr align 4 %1297, i64 8, i1 false)
  br label %propagateFloat64NaN.exit14

propagateFloat64NaN.exit14:                       ; preds = %7966, %7978, %8005, %8031, %8038, %8039
  %8040 = load i64, ptr %1295, align 4
  store i64 %8040, ptr %1539, align 4
  br label %float64_mul.exit

8041:                                             ; preds = %7868, %7865
  %8042 = load i32, ptr %1546, align 4
  %8043 = load i32, ptr %1550, align 4
  %8044 = or i32 %8042, %8043
  %8045 = load i32, ptr %1551, align 4
  %8046 = or i32 %8044, %8045
  %8047 = icmp eq i32 %8046, 0
  br i1 %8047, label %8048, label %8049

8048:                                             ; preds = %8041
  br label %8245

8049:                                             ; preds = %8041
  %8050 = load i32, ptr %1544, align 4
  store i32 %8050, ptr %1303, align 4
  store i32 2047, ptr %1304, align 4
  store i32 0, ptr %1305, align 4
  store i32 0, ptr %1306, align 4
  %8051 = load i32, ptr %1306, align 4
  %8052 = getelementptr inbounds nuw %struct.float64, ptr %1302, i32 0, i32 1
  store i32 %8051, ptr %8052, align 4
  %8053 = load i32, ptr %1303, align 4
  %8054 = shl i32 %8053, 31
  %8055 = load i32, ptr %1304, align 4
  %8056 = shl i32 %8055, 20
  %8057 = add i32 %8054, %8056
  %8058 = load i32, ptr %1305, align 4
  %8059 = add i32 %8057, %8058
  store i32 %8059, ptr %1302, align 4
  %8060 = load i64, ptr %1302, align 4
  store i64 %8060, ptr %1539, align 4
  br label %float64_mul.exit

8061:                                             ; preds = %float64_div.exit
  %8062 = load i32, ptr %1546, align 4
  %8063 = icmp eq i32 %8062, 2047
  br i1 %8063, label %8064, label %8262

8064:                                             ; preds = %8061
  %8065 = load i32, ptr %1550, align 4
  %8066 = load i32, ptr %1551, align 4
  %8067 = or i32 %8065, %8066
  %8068 = icmp ne i32 %8067, 0
  br i1 %8068, label %8069, label %8237

8069:                                             ; preds = %8064
  %8070 = load i64, ptr %1540, align 4
  %8071 = load i64, ptr %1541, align 4
  store i64 %8070, ptr %1321, align 4
  store i64 %8071, ptr %1322, align 4
  %8072 = load i64, ptr %1321, align 4
  store i64 %8072, ptr %1307, align 4
  %8073 = load i32, ptr %1307, align 4
  %8074 = shl i32 %8073, 1
  %8075 = icmp ule i32 -2097152, %8074
  br i1 %8075, label %8076, label %float64_is_nan.exit13

8076:                                             ; preds = %8069
  %8077 = getelementptr inbounds nuw %struct.float64, ptr %1307, i32 0, i32 1
  %8078 = load i32, ptr %8077, align 4
  %8079 = icmp ne i32 %8078, 0
  br i1 %8079, label %8084, label %8080

8080:                                             ; preds = %8076
  %8081 = load i32, ptr %1307, align 4
  %8082 = and i32 %8081, 1048575
  %8083 = icmp ne i32 %8082, 0
  br label %8084

8084:                                             ; preds = %8080, %8076
  %8085 = phi i1 [ true, %8076 ], [ %8083, %8080 ]
  br label %float64_is_nan.exit13

float64_is_nan.exit13:                            ; preds = %8069, %8084
  %8086 = phi i1 [ false, %8069 ], [ %8085, %8084 ]
  %8087 = zext i1 %8086 to i32
  store i32 %8087, ptr %1323, align 4
  %8088 = load i64, ptr %1321, align 4
  store i64 %8088, ptr %1308, align 4
  %8089 = load i32, ptr %1308, align 4
  %8090 = lshr i32 %8089, 19
  %8091 = and i32 %8090, 4095
  %8092 = icmp eq i32 %8091, 4094
  br i1 %8092, label %8093, label %float64_is_signaling_nan.exit12

8093:                                             ; preds = %float64_is_nan.exit13
  %8094 = getelementptr inbounds nuw %struct.float64, ptr %1308, i32 0, i32 1
  %8095 = load i32, ptr %8094, align 4
  %8096 = icmp ne i32 %8095, 0
  br i1 %8096, label %8101, label %8097

8097:                                             ; preds = %8093
  %8098 = load i32, ptr %1308, align 4
  %8099 = and i32 %8098, 524287
  %8100 = icmp ne i32 %8099, 0
  br label %8101

8101:                                             ; preds = %8097, %8093
  %8102 = phi i1 [ true, %8093 ], [ %8100, %8097 ]
  br label %float64_is_signaling_nan.exit12

float64_is_signaling_nan.exit12:                  ; preds = %float64_is_nan.exit13, %8101
  %8103 = phi i1 [ false, %float64_is_nan.exit13 ], [ %8102, %8101 ]
  %8104 = zext i1 %8103 to i32
  store i32 %8104, ptr %1324, align 4
  %8105 = load i64, ptr %1322, align 4
  store i64 %8105, ptr %1309, align 4
  %8106 = load i32, ptr %1309, align 4
  %8107 = shl i32 %8106, 1
  %8108 = icmp ule i32 -2097152, %8107
  br i1 %8108, label %8109, label %float64_is_nan.exit

8109:                                             ; preds = %float64_is_signaling_nan.exit12
  %8110 = getelementptr inbounds nuw %struct.float64, ptr %1309, i32 0, i32 1
  %8111 = load i32, ptr %8110, align 4
  %8112 = icmp ne i32 %8111, 0
  br i1 %8112, label %8117, label %8113

8113:                                             ; preds = %8109
  %8114 = load i32, ptr %1309, align 4
  %8115 = and i32 %8114, 1048575
  %8116 = icmp ne i32 %8115, 0
  br label %8117

8117:                                             ; preds = %8113, %8109
  %8118 = phi i1 [ true, %8109 ], [ %8116, %8113 ]
  br label %float64_is_nan.exit

float64_is_nan.exit:                              ; preds = %float64_is_signaling_nan.exit12, %8117
  %8119 = phi i1 [ false, %float64_is_signaling_nan.exit12 ], [ %8118, %8117 ]
  %8120 = zext i1 %8119 to i32
  store i32 %8120, ptr %1325, align 4
  %8121 = load i64, ptr %1322, align 4
  store i64 %8121, ptr %1310, align 4
  %8122 = load i32, ptr %1310, align 4
  %8123 = lshr i32 %8122, 19
  %8124 = and i32 %8123, 4095
  %8125 = icmp eq i32 %8124, 4094
  br i1 %8125, label %8126, label %float64_is_signaling_nan.exit11

8126:                                             ; preds = %float64_is_nan.exit
  %8127 = getelementptr inbounds nuw %struct.float64, ptr %1310, i32 0, i32 1
  %8128 = load i32, ptr %8127, align 4
  %8129 = icmp ne i32 %8128, 0
  br i1 %8129, label %8134, label %8130

8130:                                             ; preds = %8126
  %8131 = load i32, ptr %1310, align 4
  %8132 = and i32 %8131, 524287
  %8133 = icmp ne i32 %8132, 0
  br label %8134

8134:                                             ; preds = %8130, %8126
  %8135 = phi i1 [ true, %8126 ], [ %8133, %8130 ]
  br label %float64_is_signaling_nan.exit11

float64_is_signaling_nan.exit11:                  ; preds = %float64_is_nan.exit, %8134
  %8136 = phi i1 [ false, %float64_is_nan.exit ], [ %8135, %8134 ]
  %8137 = zext i1 %8136 to i32
  store i32 %8137, ptr %1326, align 4
  %8138 = load i32, ptr %1321, align 4
  %8139 = or i32 %8138, 524288
  store i32 %8139, ptr %1321, align 4
  %8140 = load i32, ptr %1322, align 4
  %8141 = or i32 %8140, 524288
  store i32 %8141, ptr %1322, align 4
  %8142 = load i32, ptr %1324, align 4
  %8143 = load i32, ptr %1326, align 4
  %8144 = or i32 %8142, %8143
  %8145 = icmp ne i32 %8144, 0
  br i1 %8145, label %8146, label %8150

8146:                                             ; preds = %float64_is_signaling_nan.exit11
  store i32 16, ptr %1311, align 4
  %8147 = load i32, ptr %1311, align 4
  %8148 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8149 = or i32 %8148, %8147
  store i32 %8149, ptr @movlite_inline_float_exception_flags, align 4
  br label %8150

8150:                                             ; preds = %8146, %float64_is_signaling_nan.exit11
  %8151 = load i32, ptr %1324, align 4
  %8152 = icmp ne i32 %8151, 0
  br i1 %8152, label %8153, label %8163

8153:                                             ; preds = %8150
  %8154 = load i32, ptr %1326, align 4
  %8155 = icmp ne i32 %8154, 0
  br i1 %8155, label %8156, label %8157

8156:                                             ; preds = %8153
  br label %8176

8157:                                             ; preds = %8153
  %8158 = load i32, ptr %1325, align 4
  %8159 = icmp ne i32 %8158, 0
  br i1 %8159, label %8160, label %8161

8160:                                             ; preds = %8157
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1320, ptr align 4 %1322, i64 8, i1 false)
  br label %8162

8161:                                             ; preds = %8157
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1320, ptr align 4 %1321, i64 8, i1 false)
  br label %8162

8162:                                             ; preds = %8161, %8160
  br label %propagateFloat64NaN.exit

8163:                                             ; preds = %8150
  %8164 = load i32, ptr %1323, align 4
  %8165 = icmp ne i32 %8164, 0
  br i1 %8165, label %8166, label %8235

8166:                                             ; preds = %8163
  %8167 = load i32, ptr %1326, align 4
  %8168 = load i32, ptr %1325, align 4
  %8169 = icmp ne i32 %8168, 0
  %8170 = xor i1 %8169, true
  %8171 = zext i1 %8170 to i32
  %8172 = or i32 %8167, %8171
  %8173 = icmp ne i32 %8172, 0
  br i1 %8173, label %8174, label %8175

8174:                                             ; preds = %8166
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1320, ptr align 4 %1321, i64 8, i1 false)
  br label %propagateFloat64NaN.exit

8175:                                             ; preds = %8166
  br label %8176

8176:                                             ; preds = %8175, %8156
  %8177 = load i32, ptr %1321, align 4
  %8178 = shl i32 %8177, 1
  %8179 = getelementptr inbounds nuw %struct.float64, ptr %1321, i32 0, i32 1
  %8180 = load i32, ptr %8179, align 4
  %8181 = load i32, ptr %1322, align 4
  %8182 = shl i32 %8181, 1
  %8183 = getelementptr inbounds nuw %struct.float64, ptr %1322, i32 0, i32 1
  %8184 = load i32, ptr %8183, align 4
  store i32 %8178, ptr %1312, align 4
  store i32 %8180, ptr %1313, align 4
  store i32 %8182, ptr %1314, align 4
  store i32 %8184, ptr %1315, align 4
  %8185 = load i32, ptr %1312, align 4
  %8186 = load i32, ptr %1314, align 4
  %8187 = icmp ult i32 %8185, %8186
  br i1 %8187, label %lt64.exit10, label %8188

8188:                                             ; preds = %8176
  %8189 = load i32, ptr %1312, align 4
  %8190 = load i32, ptr %1314, align 4
  %8191 = icmp eq i32 %8189, %8190
  br i1 %8191, label %8192, label %8196

8192:                                             ; preds = %8188
  %8193 = load i32, ptr %1313, align 4
  %8194 = load i32, ptr %1315, align 4
  %8195 = icmp ult i32 %8193, %8194
  br label %8196

8196:                                             ; preds = %8192, %8188
  %8197 = phi i1 [ false, %8188 ], [ %8195, %8192 ]
  br label %lt64.exit10

lt64.exit10:                                      ; preds = %8176, %8196
  %8198 = phi i1 [ true, %8176 ], [ %8197, %8196 ]
  %8199 = zext i1 %8198 to i32
  %8200 = icmp ne i32 %8199, 0
  br i1 %8200, label %8201, label %8202

8201:                                             ; preds = %lt64.exit10
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1320, ptr align 4 %1322, i64 8, i1 false)
  br label %propagateFloat64NaN.exit

8202:                                             ; preds = %lt64.exit10
  %8203 = load i32, ptr %1322, align 4
  %8204 = shl i32 %8203, 1
  %8205 = getelementptr inbounds nuw %struct.float64, ptr %1322, i32 0, i32 1
  %8206 = load i32, ptr %8205, align 4
  %8207 = load i32, ptr %1321, align 4
  %8208 = shl i32 %8207, 1
  %8209 = getelementptr inbounds nuw %struct.float64, ptr %1321, i32 0, i32 1
  %8210 = load i32, ptr %8209, align 4
  store i32 %8204, ptr %1316, align 4
  store i32 %8206, ptr %1317, align 4
  store i32 %8208, ptr %1318, align 4
  store i32 %8210, ptr %1319, align 4
  %8211 = load i32, ptr %1316, align 4
  %8212 = load i32, ptr %1318, align 4
  %8213 = icmp ult i32 %8211, %8212
  br i1 %8213, label %lt64.exit9, label %8214

8214:                                             ; preds = %8202
  %8215 = load i32, ptr %1316, align 4
  %8216 = load i32, ptr %1318, align 4
  %8217 = icmp eq i32 %8215, %8216
  br i1 %8217, label %8218, label %8222

8218:                                             ; preds = %8214
  %8219 = load i32, ptr %1317, align 4
  %8220 = load i32, ptr %1319, align 4
  %8221 = icmp ult i32 %8219, %8220
  br label %8222

8222:                                             ; preds = %8218, %8214
  %8223 = phi i1 [ false, %8214 ], [ %8221, %8218 ]
  br label %lt64.exit9

lt64.exit9:                                       ; preds = %8202, %8222
  %8224 = phi i1 [ true, %8202 ], [ %8223, %8222 ]
  %8225 = zext i1 %8224 to i32
  %8226 = icmp ne i32 %8225, 0
  br i1 %8226, label %8227, label %8228

8227:                                             ; preds = %lt64.exit9
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1320, ptr align 4 %1321, i64 8, i1 false)
  br label %propagateFloat64NaN.exit

8228:                                             ; preds = %lt64.exit9
  %8229 = load i32, ptr %1321, align 4
  %8230 = load i32, ptr %1322, align 4
  %8231 = icmp ult i32 %8229, %8230
  br i1 %8231, label %8232, label %8233

8232:                                             ; preds = %8228
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1320, ptr align 4 %1321, i64 8, i1 false)
  br label %8234

8233:                                             ; preds = %8228
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1320, ptr align 4 %1322, i64 8, i1 false)
  br label %8234

8234:                                             ; preds = %8233, %8232
  br label %propagateFloat64NaN.exit

8235:                                             ; preds = %8163
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1320, ptr align 4 %1322, i64 8, i1 false)
  br label %propagateFloat64NaN.exit

propagateFloat64NaN.exit:                         ; preds = %8162, %8174, %8201, %8227, %8234, %8235
  %8236 = load i64, ptr %1320, align 4
  store i64 %8236, ptr %1539, align 4
  br label %float64_mul.exit

8237:                                             ; preds = %8064
  %8238 = load i32, ptr %1545, align 4
  %8239 = load i32, ptr %1548, align 4
  %8240 = or i32 %8238, %8239
  %8241 = load i32, ptr %1549, align 4
  %8242 = or i32 %8240, %8241
  %8243 = icmp eq i32 %8242, 0
  br i1 %8243, label %8244, label %8250

8244:                                             ; preds = %8237
  br label %8245

8245:                                             ; preds = %8244, %8048
  store i32 16, ptr %1327, align 4
  %8246 = load i32, ptr %1327, align 4
  %8247 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8248 = or i32 %8247, %8246
  store i32 %8248, ptr @movlite_inline_float_exception_flags, align 4
  %8249 = getelementptr inbounds nuw %struct.float64, ptr %1556, i32 0, i32 1
  store i32 0, ptr %8249, align 4
  store i32 -524288, ptr %1556, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %1539, ptr align 4 %1556, i64 8, i1 false)
  br label %float64_mul.exit

8250:                                             ; preds = %8237
  %8251 = load i32, ptr %1544, align 4
  store i32 %8251, ptr %1329, align 4
  store i32 2047, ptr %1330, align 4
  store i32 0, ptr %1331, align 4
  store i32 0, ptr %1332, align 4
  %8252 = load i32, ptr %1332, align 4
  %8253 = getelementptr inbounds nuw %struct.float64, ptr %1328, i32 0, i32 1
  store i32 %8252, ptr %8253, align 4
  %8254 = load i32, ptr %1329, align 4
  %8255 = shl i32 %8254, 31
  %8256 = load i32, ptr %1330, align 4
  %8257 = shl i32 %8256, 20
  %8258 = add i32 %8255, %8257
  %8259 = load i32, ptr %1331, align 4
  %8260 = add i32 %8258, %8259
  store i32 %8260, ptr %1328, align 4
  %8261 = load i64, ptr %1328, align 4
  store i64 %8261, ptr %1539, align 4
  br label %float64_mul.exit

8262:                                             ; preds = %8061
  %8263 = load i32, ptr %1545, align 4
  %8264 = icmp eq i32 %8263, 0
  br i1 %8264, label %8265, label %8391

8265:                                             ; preds = %8262
  %8266 = load i32, ptr %1548, align 4
  %8267 = load i32, ptr %1549, align 4
  %8268 = or i32 %8266, %8267
  %8269 = icmp eq i32 %8268, 0
  br i1 %8269, label %8270, label %8282

8270:                                             ; preds = %8265
  %8271 = load i32, ptr %1544, align 4
  store i32 %8271, ptr %1334, align 4
  store i32 0, ptr %1335, align 4
  store i32 0, ptr %1336, align 4
  store i32 0, ptr %1337, align 4
  %8272 = load i32, ptr %1337, align 4
  %8273 = getelementptr inbounds nuw %struct.float64, ptr %1333, i32 0, i32 1
  store i32 %8272, ptr %8273, align 4
  %8274 = load i32, ptr %1334, align 4
  %8275 = shl i32 %8274, 31
  %8276 = load i32, ptr %1335, align 4
  %8277 = shl i32 %8276, 20
  %8278 = add i32 %8275, %8277
  %8279 = load i32, ptr %1336, align 4
  %8280 = add i32 %8278, %8279
  store i32 %8280, ptr %1333, align 4
  %8281 = load i64, ptr %1333, align 4
  store i64 %8281, ptr %1539, align 4
  br label %float64_mul.exit

8282:                                             ; preds = %8265
  %8283 = load i32, ptr %1548, align 4
  %8284 = load i32, ptr %1549, align 4
  store i32 %8283, ptr %1347, align 4
  store i32 %8284, ptr %1348, align 4
  store ptr %1545, ptr %1349, align 8
  store ptr %1548, ptr %1350, align 8
  store ptr %1549, ptr %1351, align 8
  %8285 = load i32, ptr %1347, align 4
  %8286 = icmp eq i32 %8285, 0
  br i1 %8286, label %8287, label %8337

8287:                                             ; preds = %8282
  %8288 = load i32, ptr %1348, align 4
  store i32 %8288, ptr %1338, align 4
  store i32 0, ptr %1339, align 4
  %8289 = load i32, ptr %1338, align 4
  %8290 = icmp ult i32 %8289, 65536
  br i1 %8290, label %8291, label %8296

8291:                                             ; preds = %8287
  %8292 = load i32, ptr %1339, align 4
  %8293 = add nsw i32 %8292, 16
  store i32 %8293, ptr %1339, align 4
  %8294 = load i32, ptr %1338, align 4
  %8295 = shl i32 %8294, 16
  store i32 %8295, ptr %1338, align 4
  br label %8296

8296:                                             ; preds = %8291, %8287
  %8297 = load i32, ptr %1338, align 4
  %8298 = icmp ult i32 %8297, 16777216
  br i1 %8298, label %8299, label %countLeadingZeros32.exit8

8299:                                             ; preds = %8296
  %8300 = load i32, ptr %1339, align 4
  %8301 = add nsw i32 %8300, 8
  store i32 %8301, ptr %1339, align 4
  %8302 = load i32, ptr %1338, align 4
  %8303 = shl i32 %8302, 8
  store i32 %8303, ptr %1338, align 4
  br label %countLeadingZeros32.exit8

countLeadingZeros32.exit8:                        ; preds = %8296, %8299
  %8304 = load i32, ptr %1338, align 4
  %8305 = lshr i32 %8304, 24
  %8306 = zext i32 %8305 to i64
  %8307 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %8306
  %8308 = load i32, ptr %8307, align 4
  %8309 = load i32, ptr %1339, align 4
  %8310 = add nsw i32 %8309, %8308
  store i32 %8310, ptr %1339, align 4
  %8311 = load i32, ptr %1339, align 4
  %8312 = sub nsw i32 %8311, 11
  store i32 %8312, ptr %1352, align 4
  %8313 = load i32, ptr %1352, align 4
  %8314 = icmp slt i32 %8313, 0
  br i1 %8314, label %8315, label %8326

8315:                                             ; preds = %countLeadingZeros32.exit8
  %8316 = load i32, ptr %1348, align 4
  %8317 = load i32, ptr %1352, align 4
  %8318 = sub nsw i32 0, %8317
  %8319 = lshr i32 %8316, %8318
  %8320 = load ptr, ptr %1350, align 8
  store i32 %8319, ptr %8320, align 4
  %8321 = load i32, ptr %1348, align 4
  %8322 = load i32, ptr %1352, align 4
  %8323 = and i32 %8322, 31
  %8324 = shl i32 %8321, %8323
  %8325 = load ptr, ptr %1351, align 8
  store i32 %8324, ptr %8325, align 4
  br label %8332

8326:                                             ; preds = %countLeadingZeros32.exit8
  %8327 = load i32, ptr %1348, align 4
  %8328 = load i32, ptr %1352, align 4
  %8329 = shl i32 %8327, %8328
  %8330 = load ptr, ptr %1350, align 8
  store i32 %8329, ptr %8330, align 4
  %8331 = load ptr, ptr %1351, align 8
  store i32 0, ptr %8331, align 4
  br label %8332

8332:                                             ; preds = %8326, %8315
  %8333 = load i32, ptr %1352, align 4
  %8334 = sub nsw i32 0, %8333
  %8335 = sub nsw i32 %8334, 31
  %8336 = load ptr, ptr %1349, align 8
  store i32 %8335, ptr %8336, align 4
  br label %normalizeFloat64Subnormal.exit5

8337:                                             ; preds = %8282
  %8338 = load i32, ptr %1347, align 4
  store i32 %8338, ptr %1340, align 4
  store i32 0, ptr %1341, align 4
  %8339 = load i32, ptr %1340, align 4
  %8340 = icmp ult i32 %8339, 65536
  br i1 %8340, label %8341, label %8346

8341:                                             ; preds = %8337
  %8342 = load i32, ptr %1341, align 4
  %8343 = add nsw i32 %8342, 16
  store i32 %8343, ptr %1341, align 4
  %8344 = load i32, ptr %1340, align 4
  %8345 = shl i32 %8344, 16
  store i32 %8345, ptr %1340, align 4
  br label %8346

8346:                                             ; preds = %8341, %8337
  %8347 = load i32, ptr %1340, align 4
  %8348 = icmp ult i32 %8347, 16777216
  br i1 %8348, label %8349, label %countLeadingZeros32.exit7

8349:                                             ; preds = %8346
  %8350 = load i32, ptr %1341, align 4
  %8351 = add nsw i32 %8350, 8
  store i32 %8351, ptr %1341, align 4
  %8352 = load i32, ptr %1340, align 4
  %8353 = shl i32 %8352, 8
  store i32 %8353, ptr %1340, align 4
  br label %countLeadingZeros32.exit7

countLeadingZeros32.exit7:                        ; preds = %8346, %8349
  %8354 = load i32, ptr %1340, align 4
  %8355 = lshr i32 %8354, 24
  %8356 = zext i32 %8355 to i64
  %8357 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %8356
  %8358 = load i32, ptr %8357, align 4
  %8359 = load i32, ptr %1341, align 4
  %8360 = add nsw i32 %8359, %8358
  store i32 %8360, ptr %1341, align 4
  %8361 = load i32, ptr %1341, align 4
  %8362 = sub nsw i32 %8361, 11
  store i32 %8362, ptr %1352, align 4
  %8363 = load i32, ptr %1347, align 4
  %8364 = load i32, ptr %1348, align 4
  %8365 = load i32, ptr %1352, align 4
  %8366 = load ptr, ptr %1350, align 8
  %8367 = load ptr, ptr %1351, align 8
  store i32 %8363, ptr %1342, align 4
  store i32 %8364, ptr %1343, align 4
  store i32 %8365, ptr %1344, align 4
  store ptr %8366, ptr %1345, align 8
  store ptr %8367, ptr %1346, align 8
  %8368 = load i32, ptr %1343, align 4
  %8369 = load i32, ptr %1344, align 4
  %8370 = shl i32 %8368, %8369
  %8371 = load ptr, ptr %1346, align 8
  store i32 %8370, ptr %8371, align 4
  %8372 = load i32, ptr %1344, align 4
  %8373 = icmp eq i32 %8372, 0
  br i1 %8373, label %8374, label %8376

8374:                                             ; preds = %countLeadingZeros32.exit7
  %8375 = load i32, ptr %1342, align 4
  br label %shortShift64Left.exit6

8376:                                             ; preds = %countLeadingZeros32.exit7
  %8377 = load i32, ptr %1342, align 4
  %8378 = load i32, ptr %1344, align 4
  %8379 = shl i32 %8377, %8378
  %8380 = load i32, ptr %1343, align 4
  %8381 = load i32, ptr %1344, align 4
  %8382 = sub nsw i32 0, %8381
  %8383 = and i32 %8382, 31
  %8384 = lshr i32 %8380, %8383
  %8385 = or i32 %8379, %8384
  br label %shortShift64Left.exit6

shortShift64Left.exit6:                           ; preds = %8374, %8376
  %8386 = phi i32 [ %8375, %8374 ], [ %8385, %8376 ]
  %8387 = load ptr, ptr %1345, align 8
  store i32 %8386, ptr %8387, align 4
  %8388 = load i32, ptr %1352, align 4
  %8389 = sub nsw i32 1, %8388
  %8390 = load ptr, ptr %1349, align 8
  store i32 %8389, ptr %8390, align 4
  br label %normalizeFloat64Subnormal.exit5

normalizeFloat64Subnormal.exit5:                  ; preds = %8332, %shortShift64Left.exit6
  br label %8391

8391:                                             ; preds = %normalizeFloat64Subnormal.exit5, %8262
  %8392 = load i32, ptr %1546, align 4
  %8393 = icmp eq i32 %8392, 0
  br i1 %8393, label %8394, label %8520

8394:                                             ; preds = %8391
  %8395 = load i32, ptr %1550, align 4
  %8396 = load i32, ptr %1551, align 4
  %8397 = or i32 %8395, %8396
  %8398 = icmp eq i32 %8397, 0
  br i1 %8398, label %8399, label %8411

8399:                                             ; preds = %8394
  %8400 = load i32, ptr %1544, align 4
  store i32 %8400, ptr %1354, align 4
  store i32 0, ptr %1355, align 4
  store i32 0, ptr %1356, align 4
  store i32 0, ptr %1357, align 4
  %8401 = load i32, ptr %1357, align 4
  %8402 = getelementptr inbounds nuw %struct.float64, ptr %1353, i32 0, i32 1
  store i32 %8401, ptr %8402, align 4
  %8403 = load i32, ptr %1354, align 4
  %8404 = shl i32 %8403, 31
  %8405 = load i32, ptr %1355, align 4
  %8406 = shl i32 %8405, 20
  %8407 = add i32 %8404, %8406
  %8408 = load i32, ptr %1356, align 4
  %8409 = add i32 %8407, %8408
  store i32 %8409, ptr %1353, align 4
  %8410 = load i64, ptr %1353, align 4
  store i64 %8410, ptr %1539, align 4
  br label %float64_mul.exit

8411:                                             ; preds = %8394
  %8412 = load i32, ptr %1550, align 4
  %8413 = load i32, ptr %1551, align 4
  store i32 %8412, ptr %1367, align 4
  store i32 %8413, ptr %1368, align 4
  store ptr %1546, ptr %1369, align 8
  store ptr %1550, ptr %1370, align 8
  store ptr %1551, ptr %1371, align 8
  %8414 = load i32, ptr %1367, align 4
  %8415 = icmp eq i32 %8414, 0
  br i1 %8415, label %8416, label %8466

8416:                                             ; preds = %8411
  %8417 = load i32, ptr %1368, align 4
  store i32 %8417, ptr %1358, align 4
  store i32 0, ptr %1359, align 4
  %8418 = load i32, ptr %1358, align 4
  %8419 = icmp ult i32 %8418, 65536
  br i1 %8419, label %8420, label %8425

8420:                                             ; preds = %8416
  %8421 = load i32, ptr %1359, align 4
  %8422 = add nsw i32 %8421, 16
  store i32 %8422, ptr %1359, align 4
  %8423 = load i32, ptr %1358, align 4
  %8424 = shl i32 %8423, 16
  store i32 %8424, ptr %1358, align 4
  br label %8425

8425:                                             ; preds = %8420, %8416
  %8426 = load i32, ptr %1358, align 4
  %8427 = icmp ult i32 %8426, 16777216
  br i1 %8427, label %8428, label %countLeadingZeros32.exit4

8428:                                             ; preds = %8425
  %8429 = load i32, ptr %1359, align 4
  %8430 = add nsw i32 %8429, 8
  store i32 %8430, ptr %1359, align 4
  %8431 = load i32, ptr %1358, align 4
  %8432 = shl i32 %8431, 8
  store i32 %8432, ptr %1358, align 4
  br label %countLeadingZeros32.exit4

countLeadingZeros32.exit4:                        ; preds = %8425, %8428
  %8433 = load i32, ptr %1358, align 4
  %8434 = lshr i32 %8433, 24
  %8435 = zext i32 %8434 to i64
  %8436 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %8435
  %8437 = load i32, ptr %8436, align 4
  %8438 = load i32, ptr %1359, align 4
  %8439 = add nsw i32 %8438, %8437
  store i32 %8439, ptr %1359, align 4
  %8440 = load i32, ptr %1359, align 4
  %8441 = sub nsw i32 %8440, 11
  store i32 %8441, ptr %1372, align 4
  %8442 = load i32, ptr %1372, align 4
  %8443 = icmp slt i32 %8442, 0
  br i1 %8443, label %8444, label %8455

8444:                                             ; preds = %countLeadingZeros32.exit4
  %8445 = load i32, ptr %1368, align 4
  %8446 = load i32, ptr %1372, align 4
  %8447 = sub nsw i32 0, %8446
  %8448 = lshr i32 %8445, %8447
  %8449 = load ptr, ptr %1370, align 8
  store i32 %8448, ptr %8449, align 4
  %8450 = load i32, ptr %1368, align 4
  %8451 = load i32, ptr %1372, align 4
  %8452 = and i32 %8451, 31
  %8453 = shl i32 %8450, %8452
  %8454 = load ptr, ptr %1371, align 8
  store i32 %8453, ptr %8454, align 4
  br label %8461

8455:                                             ; preds = %countLeadingZeros32.exit4
  %8456 = load i32, ptr %1368, align 4
  %8457 = load i32, ptr %1372, align 4
  %8458 = shl i32 %8456, %8457
  %8459 = load ptr, ptr %1370, align 8
  store i32 %8458, ptr %8459, align 4
  %8460 = load ptr, ptr %1371, align 8
  store i32 0, ptr %8460, align 4
  br label %8461

8461:                                             ; preds = %8455, %8444
  %8462 = load i32, ptr %1372, align 4
  %8463 = sub nsw i32 0, %8462
  %8464 = sub nsw i32 %8463, 31
  %8465 = load ptr, ptr %1369, align 8
  store i32 %8464, ptr %8465, align 4
  br label %normalizeFloat64Subnormal.exit

8466:                                             ; preds = %8411
  %8467 = load i32, ptr %1367, align 4
  store i32 %8467, ptr %1360, align 4
  store i32 0, ptr %1361, align 4
  %8468 = load i32, ptr %1360, align 4
  %8469 = icmp ult i32 %8468, 65536
  br i1 %8469, label %8470, label %8475

8470:                                             ; preds = %8466
  %8471 = load i32, ptr %1361, align 4
  %8472 = add nsw i32 %8471, 16
  store i32 %8472, ptr %1361, align 4
  %8473 = load i32, ptr %1360, align 4
  %8474 = shl i32 %8473, 16
  store i32 %8474, ptr %1360, align 4
  br label %8475

8475:                                             ; preds = %8470, %8466
  %8476 = load i32, ptr %1360, align 4
  %8477 = icmp ult i32 %8476, 16777216
  br i1 %8477, label %8478, label %countLeadingZeros32.exit

8478:                                             ; preds = %8475
  %8479 = load i32, ptr %1361, align 4
  %8480 = add nsw i32 %8479, 8
  store i32 %8480, ptr %1361, align 4
  %8481 = load i32, ptr %1360, align 4
  %8482 = shl i32 %8481, 8
  store i32 %8482, ptr %1360, align 4
  br label %countLeadingZeros32.exit

countLeadingZeros32.exit:                         ; preds = %8475, %8478
  %8483 = load i32, ptr %1360, align 4
  %8484 = lshr i32 %8483, 24
  %8485 = zext i32 %8484 to i64
  %8486 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %8485
  %8487 = load i32, ptr %8486, align 4
  %8488 = load i32, ptr %1361, align 4
  %8489 = add nsw i32 %8488, %8487
  store i32 %8489, ptr %1361, align 4
  %8490 = load i32, ptr %1361, align 4
  %8491 = sub nsw i32 %8490, 11
  store i32 %8491, ptr %1372, align 4
  %8492 = load i32, ptr %1367, align 4
  %8493 = load i32, ptr %1368, align 4
  %8494 = load i32, ptr %1372, align 4
  %8495 = load ptr, ptr %1370, align 8
  %8496 = load ptr, ptr %1371, align 8
  store i32 %8492, ptr %1362, align 4
  store i32 %8493, ptr %1363, align 4
  store i32 %8494, ptr %1364, align 4
  store ptr %8495, ptr %1365, align 8
  store ptr %8496, ptr %1366, align 8
  %8497 = load i32, ptr %1363, align 4
  %8498 = load i32, ptr %1364, align 4
  %8499 = shl i32 %8497, %8498
  %8500 = load ptr, ptr %1366, align 8
  store i32 %8499, ptr %8500, align 4
  %8501 = load i32, ptr %1364, align 4
  %8502 = icmp eq i32 %8501, 0
  br i1 %8502, label %8503, label %8505

8503:                                             ; preds = %countLeadingZeros32.exit
  %8504 = load i32, ptr %1362, align 4
  br label %shortShift64Left.exit3

8505:                                             ; preds = %countLeadingZeros32.exit
  %8506 = load i32, ptr %1362, align 4
  %8507 = load i32, ptr %1364, align 4
  %8508 = shl i32 %8506, %8507
  %8509 = load i32, ptr %1363, align 4
  %8510 = load i32, ptr %1364, align 4
  %8511 = sub nsw i32 0, %8510
  %8512 = and i32 %8511, 31
  %8513 = lshr i32 %8509, %8512
  %8514 = or i32 %8508, %8513
  br label %shortShift64Left.exit3

shortShift64Left.exit3:                           ; preds = %8503, %8505
  %8515 = phi i32 [ %8504, %8503 ], [ %8514, %8505 ]
  %8516 = load ptr, ptr %1365, align 8
  store i32 %8515, ptr %8516, align 4
  %8517 = load i32, ptr %1372, align 4
  %8518 = sub nsw i32 1, %8517
  %8519 = load ptr, ptr %1369, align 8
  store i32 %8518, ptr %8519, align 4
  br label %normalizeFloat64Subnormal.exit

normalizeFloat64Subnormal.exit:                   ; preds = %8461, %shortShift64Left.exit3
  br label %8520

8520:                                             ; preds = %normalizeFloat64Subnormal.exit, %8391
  %8521 = load i32, ptr %1545, align 4
  %8522 = load i32, ptr %1546, align 4
  %8523 = add nsw i32 %8521, %8522
  %8524 = sub nsw i32 %8523, 1024
  store i32 %8524, ptr %1547, align 4
  %8525 = load i32, ptr %1548, align 4
  %8526 = or i32 %8525, 1048576
  store i32 %8526, ptr %1548, align 4
  %8527 = load i32, ptr %1550, align 4
  %8528 = load i32, ptr %1551, align 4
  store i32 %8527, ptr %1373, align 4
  store i32 %8528, ptr %1374, align 4
  store i32 12, ptr %1375, align 4
  store ptr %1550, ptr %1376, align 8
  store ptr %1551, ptr %1377, align 8
  %8529 = load i32, ptr %1374, align 4
  %8530 = load i32, ptr %1375, align 4
  %8531 = shl i32 %8529, %8530
  %8532 = load ptr, ptr %1377, align 8
  store i32 %8531, ptr %8532, align 4
  %8533 = load i32, ptr %1375, align 4
  %8534 = icmp eq i32 %8533, 0
  br i1 %8534, label %8535, label %8537

8535:                                             ; preds = %8520
  %8536 = load i32, ptr %1373, align 4
  br label %shortShift64Left.exit

8537:                                             ; preds = %8520
  %8538 = load i32, ptr %1373, align 4
  %8539 = load i32, ptr %1375, align 4
  %8540 = shl i32 %8538, %8539
  %8541 = load i32, ptr %1374, align 4
  %8542 = load i32, ptr %1375, align 4
  %8543 = sub nsw i32 0, %8542
  %8544 = and i32 %8543, 31
  %8545 = lshr i32 %8541, %8544
  %8546 = or i32 %8540, %8545
  br label %shortShift64Left.exit

shortShift64Left.exit:                            ; preds = %8535, %8537
  %8547 = phi i32 [ %8536, %8535 ], [ %8546, %8537 ]
  %8548 = load ptr, ptr %1376, align 8
  store i32 %8547, ptr %8548, align 4
  %8549 = load i32, ptr %1548, align 4
  %8550 = load i32, ptr %1549, align 4
  %8551 = load i32, ptr %1550, align 4
  %8552 = load i32, ptr %1551, align 4
  store i32 %8549, ptr %1454, align 4
  store i32 %8550, ptr %1455, align 4
  store i32 %8551, ptr %1456, align 4
  store i32 %8552, ptr %1457, align 4
  store ptr %1552, ptr %1458, align 8
  store ptr %1553, ptr %1459, align 8
  store ptr %1554, ptr %1460, align 8
  store ptr %1555, ptr %1461, align 8
  %8553 = load i32, ptr %1455, align 4
  %8554 = load i32, ptr %1457, align 4
  store i32 %8553, ptr %1378, align 4
  store i32 %8554, ptr %1379, align 4
  store ptr %1464, ptr %1380, align 8
  store ptr %1465, ptr %1381, align 8
  %8555 = load i32, ptr %1378, align 4
  %8556 = trunc i32 %8555 to i16
  store i16 %8556, ptr %1383, align 2
  %8557 = load i32, ptr %1378, align 4
  %8558 = lshr i32 %8557, 16
  %8559 = trunc i32 %8558 to i16
  store i16 %8559, ptr %1382, align 2
  %8560 = load i32, ptr %1379, align 4
  %8561 = trunc i32 %8560 to i16
  store i16 %8561, ptr %1385, align 2
  %8562 = load i32, ptr %1379, align 4
  %8563 = lshr i32 %8562, 16
  %8564 = trunc i32 %8563 to i16
  store i16 %8564, ptr %1384, align 2
  %8565 = load i16, ptr %1383, align 2
  %8566 = zext i16 %8565 to i32
  %8567 = load i16, ptr %1385, align 2
  %8568 = zext i16 %8567 to i32
  %8569 = mul i32 %8566, %8568
  store i32 %8569, ptr %1389, align 4
  %8570 = load i16, ptr %1383, align 2
  %8571 = zext i16 %8570 to i32
  %8572 = load i16, ptr %1384, align 2
  %8573 = zext i16 %8572 to i32
  %8574 = mul i32 %8571, %8573
  store i32 %8574, ptr %1387, align 4
  %8575 = load i16, ptr %1382, align 2
  %8576 = zext i16 %8575 to i32
  %8577 = load i16, ptr %1385, align 2
  %8578 = zext i16 %8577 to i32
  %8579 = mul i32 %8576, %8578
  store i32 %8579, ptr %1388, align 4
  %8580 = load i16, ptr %1382, align 2
  %8581 = zext i16 %8580 to i32
  %8582 = load i16, ptr %1384, align 2
  %8583 = zext i16 %8582 to i32
  %8584 = mul i32 %8581, %8583
  store i32 %8584, ptr %1386, align 4
  %8585 = load i32, ptr %1388, align 4
  %8586 = load i32, ptr %1387, align 4
  %8587 = add i32 %8586, %8585
  store i32 %8587, ptr %1387, align 4
  %8588 = load i32, ptr %1387, align 4
  %8589 = load i32, ptr %1388, align 4
  %8590 = icmp ult i32 %8588, %8589
  %8591 = zext i1 %8590 to i32
  %8592 = shl i32 %8591, 16
  %8593 = load i32, ptr %1387, align 4
  %8594 = lshr i32 %8593, 16
  %8595 = add i32 %8592, %8594
  %8596 = load i32, ptr %1386, align 4
  %8597 = add i32 %8596, %8595
  store i32 %8597, ptr %1386, align 4
  %8598 = load i32, ptr %1387, align 4
  %8599 = shl i32 %8598, 16
  store i32 %8599, ptr %1387, align 4
  %8600 = load i32, ptr %1387, align 4
  %8601 = load i32, ptr %1389, align 4
  %8602 = add i32 %8601, %8600
  store i32 %8602, ptr %1389, align 4
  %8603 = load i32, ptr %1389, align 4
  %8604 = load i32, ptr %1387, align 4
  %8605 = icmp ult i32 %8603, %8604
  %8606 = zext i1 %8605 to i32
  %8607 = load i32, ptr %1386, align 4
  %8608 = add i32 %8607, %8606
  store i32 %8608, ptr %1386, align 4
  %8609 = load i32, ptr %1389, align 4
  %8610 = load ptr, ptr %1381, align 8
  store i32 %8609, ptr %8610, align 4
  %8611 = load i32, ptr %1386, align 4
  %8612 = load ptr, ptr %1380, align 8
  store i32 %8611, ptr %8612, align 4
  %8613 = load i32, ptr %1455, align 4
  %8614 = load i32, ptr %1456, align 4
  store i32 %8613, ptr %1390, align 4
  store i32 %8614, ptr %1391, align 4
  store ptr %1463, ptr %1392, align 8
  store ptr %1467, ptr %1393, align 8
  %8615 = load i32, ptr %1390, align 4
  %8616 = trunc i32 %8615 to i16
  store i16 %8616, ptr %1395, align 2
  %8617 = load i32, ptr %1390, align 4
  %8618 = lshr i32 %8617, 16
  %8619 = trunc i32 %8618 to i16
  store i16 %8619, ptr %1394, align 2
  %8620 = load i32, ptr %1391, align 4
  %8621 = trunc i32 %8620 to i16
  store i16 %8621, ptr %1397, align 2
  %8622 = load i32, ptr %1391, align 4
  %8623 = lshr i32 %8622, 16
  %8624 = trunc i32 %8623 to i16
  store i16 %8624, ptr %1396, align 2
  %8625 = load i16, ptr %1395, align 2
  %8626 = zext i16 %8625 to i32
  %8627 = load i16, ptr %1397, align 2
  %8628 = zext i16 %8627 to i32
  %8629 = mul i32 %8626, %8628
  store i32 %8629, ptr %1401, align 4
  %8630 = load i16, ptr %1395, align 2
  %8631 = zext i16 %8630 to i32
  %8632 = load i16, ptr %1396, align 2
  %8633 = zext i16 %8632 to i32
  %8634 = mul i32 %8631, %8633
  store i32 %8634, ptr %1399, align 4
  %8635 = load i16, ptr %1394, align 2
  %8636 = zext i16 %8635 to i32
  %8637 = load i16, ptr %1397, align 2
  %8638 = zext i16 %8637 to i32
  %8639 = mul i32 %8636, %8638
  store i32 %8639, ptr %1400, align 4
  %8640 = load i16, ptr %1394, align 2
  %8641 = zext i16 %8640 to i32
  %8642 = load i16, ptr %1396, align 2
  %8643 = zext i16 %8642 to i32
  %8644 = mul i32 %8641, %8643
  store i32 %8644, ptr %1398, align 4
  %8645 = load i32, ptr %1400, align 4
  %8646 = load i32, ptr %1399, align 4
  %8647 = add i32 %8646, %8645
  store i32 %8647, ptr %1399, align 4
  %8648 = load i32, ptr %1399, align 4
  %8649 = load i32, ptr %1400, align 4
  %8650 = icmp ult i32 %8648, %8649
  %8651 = zext i1 %8650 to i32
  %8652 = shl i32 %8651, 16
  %8653 = load i32, ptr %1399, align 4
  %8654 = lshr i32 %8653, 16
  %8655 = add i32 %8652, %8654
  %8656 = load i32, ptr %1398, align 4
  %8657 = add i32 %8656, %8655
  store i32 %8657, ptr %1398, align 4
  %8658 = load i32, ptr %1399, align 4
  %8659 = shl i32 %8658, 16
  store i32 %8659, ptr %1399, align 4
  %8660 = load i32, ptr %1399, align 4
  %8661 = load i32, ptr %1401, align 4
  %8662 = add i32 %8661, %8660
  store i32 %8662, ptr %1401, align 4
  %8663 = load i32, ptr %1401, align 4
  %8664 = load i32, ptr %1399, align 4
  %8665 = icmp ult i32 %8663, %8664
  %8666 = zext i1 %8665 to i32
  %8667 = load i32, ptr %1398, align 4
  %8668 = add i32 %8667, %8666
  store i32 %8668, ptr %1398, align 4
  %8669 = load i32, ptr %1401, align 4
  %8670 = load ptr, ptr %1393, align 8
  store i32 %8669, ptr %8670, align 4
  %8671 = load i32, ptr %1398, align 4
  %8672 = load ptr, ptr %1392, align 8
  store i32 %8671, ptr %8672, align 4
  %8673 = load i32, ptr %1463, align 4
  %8674 = load i32, ptr %1467, align 4
  %8675 = load i32, ptr %1464, align 4
  store i32 %8673, ptr %1402, align 4
  store i32 %8674, ptr %1403, align 4
  store i32 0, ptr %1404, align 4
  store i32 %8675, ptr %1405, align 4
  store ptr %1463, ptr %1406, align 8
  store ptr %1464, ptr %1407, align 8
  %8676 = load i32, ptr %1403, align 4
  %8677 = load i32, ptr %1405, align 4
  %8678 = add i32 %8676, %8677
  store i32 %8678, ptr %1408, align 4
  %8679 = load i32, ptr %1408, align 4
  %8680 = load ptr, ptr %1407, align 8
  store i32 %8679, ptr %8680, align 4
  %8681 = load i32, ptr %1402, align 4
  %8682 = load i32, ptr %1404, align 4
  %8683 = add i32 %8681, %8682
  %8684 = load i32, ptr %1408, align 4
  %8685 = load i32, ptr %1403, align 4
  %8686 = icmp ult i32 %8684, %8685
  %8687 = zext i1 %8686 to i32
  %8688 = add i32 %8683, %8687
  %8689 = load ptr, ptr %1406, align 8
  store i32 %8688, ptr %8689, align 4
  %8690 = load i32, ptr %1454, align 4
  %8691 = load i32, ptr %1456, align 4
  store i32 %8690, ptr %1409, align 4
  store i32 %8691, ptr %1410, align 4
  store ptr %1462, ptr %1411, align 8
  store ptr %1466, ptr %1412, align 8
  %8692 = load i32, ptr %1409, align 4
  %8693 = trunc i32 %8692 to i16
  store i16 %8693, ptr %1414, align 2
  %8694 = load i32, ptr %1409, align 4
  %8695 = lshr i32 %8694, 16
  %8696 = trunc i32 %8695 to i16
  store i16 %8696, ptr %1413, align 2
  %8697 = load i32, ptr %1410, align 4
  %8698 = trunc i32 %8697 to i16
  store i16 %8698, ptr %1416, align 2
  %8699 = load i32, ptr %1410, align 4
  %8700 = lshr i32 %8699, 16
  %8701 = trunc i32 %8700 to i16
  store i16 %8701, ptr %1415, align 2
  %8702 = load i16, ptr %1414, align 2
  %8703 = zext i16 %8702 to i32
  %8704 = load i16, ptr %1416, align 2
  %8705 = zext i16 %8704 to i32
  %8706 = mul i32 %8703, %8705
  store i32 %8706, ptr %1420, align 4
  %8707 = load i16, ptr %1414, align 2
  %8708 = zext i16 %8707 to i32
  %8709 = load i16, ptr %1415, align 2
  %8710 = zext i16 %8709 to i32
  %8711 = mul i32 %8708, %8710
  store i32 %8711, ptr %1418, align 4
  %8712 = load i16, ptr %1413, align 2
  %8713 = zext i16 %8712 to i32
  %8714 = load i16, ptr %1416, align 2
  %8715 = zext i16 %8714 to i32
  %8716 = mul i32 %8713, %8715
  store i32 %8716, ptr %1419, align 4
  %8717 = load i16, ptr %1413, align 2
  %8718 = zext i16 %8717 to i32
  %8719 = load i16, ptr %1415, align 2
  %8720 = zext i16 %8719 to i32
  %8721 = mul i32 %8718, %8720
  store i32 %8721, ptr %1417, align 4
  %8722 = load i32, ptr %1419, align 4
  %8723 = load i32, ptr %1418, align 4
  %8724 = add i32 %8723, %8722
  store i32 %8724, ptr %1418, align 4
  %8725 = load i32, ptr %1418, align 4
  %8726 = load i32, ptr %1419, align 4
  %8727 = icmp ult i32 %8725, %8726
  %8728 = zext i1 %8727 to i32
  %8729 = shl i32 %8728, 16
  %8730 = load i32, ptr %1418, align 4
  %8731 = lshr i32 %8730, 16
  %8732 = add i32 %8729, %8731
  %8733 = load i32, ptr %1417, align 4
  %8734 = add i32 %8733, %8732
  store i32 %8734, ptr %1417, align 4
  %8735 = load i32, ptr %1418, align 4
  %8736 = shl i32 %8735, 16
  store i32 %8736, ptr %1418, align 4
  %8737 = load i32, ptr %1418, align 4
  %8738 = load i32, ptr %1420, align 4
  %8739 = add i32 %8738, %8737
  store i32 %8739, ptr %1420, align 4
  %8740 = load i32, ptr %1420, align 4
  %8741 = load i32, ptr %1418, align 4
  %8742 = icmp ult i32 %8740, %8741
  %8743 = zext i1 %8742 to i32
  %8744 = load i32, ptr %1417, align 4
  %8745 = add i32 %8744, %8743
  store i32 %8745, ptr %1417, align 4
  %8746 = load i32, ptr %1420, align 4
  %8747 = load ptr, ptr %1412, align 8
  store i32 %8746, ptr %8747, align 4
  %8748 = load i32, ptr %1417, align 4
  %8749 = load ptr, ptr %1411, align 8
  store i32 %8748, ptr %8749, align 4
  %8750 = load i32, ptr %1462, align 4
  %8751 = load i32, ptr %1466, align 4
  %8752 = load i32, ptr %1463, align 4
  store i32 %8750, ptr %1421, align 4
  store i32 %8751, ptr %1422, align 4
  store i32 0, ptr %1423, align 4
  store i32 %8752, ptr %1424, align 4
  store ptr %1462, ptr %1425, align 8
  store ptr %1463, ptr %1426, align 8
  %8753 = load i32, ptr %1422, align 4
  %8754 = load i32, ptr %1424, align 4
  %8755 = add i32 %8753, %8754
  store i32 %8755, ptr %1427, align 4
  %8756 = load i32, ptr %1427, align 4
  %8757 = load ptr, ptr %1426, align 8
  store i32 %8756, ptr %8757, align 4
  %8758 = load i32, ptr %1421, align 4
  %8759 = load i32, ptr %1423, align 4
  %8760 = add i32 %8758, %8759
  %8761 = load i32, ptr %1427, align 4
  %8762 = load i32, ptr %1422, align 4
  %8763 = icmp ult i32 %8761, %8762
  %8764 = zext i1 %8763 to i32
  %8765 = add i32 %8760, %8764
  %8766 = load ptr, ptr %1425, align 8
  store i32 %8765, ptr %8766, align 4
  %8767 = load i32, ptr %1454, align 4
  %8768 = load i32, ptr %1457, align 4
  store i32 %8767, ptr %1428, align 4
  store i32 %8768, ptr %1429, align 4
  store ptr %1466, ptr %1430, align 8
  store ptr %1467, ptr %1431, align 8
  %8769 = load i32, ptr %1428, align 4
  %8770 = trunc i32 %8769 to i16
  store i16 %8770, ptr %1433, align 2
  %8771 = load i32, ptr %1428, align 4
  %8772 = lshr i32 %8771, 16
  %8773 = trunc i32 %8772 to i16
  store i16 %8773, ptr %1432, align 2
  %8774 = load i32, ptr %1429, align 4
  %8775 = trunc i32 %8774 to i16
  store i16 %8775, ptr %1435, align 2
  %8776 = load i32, ptr %1429, align 4
  %8777 = lshr i32 %8776, 16
  %8778 = trunc i32 %8777 to i16
  store i16 %8778, ptr %1434, align 2
  %8779 = load i16, ptr %1433, align 2
  %8780 = zext i16 %8779 to i32
  %8781 = load i16, ptr %1435, align 2
  %8782 = zext i16 %8781 to i32
  %8783 = mul i32 %8780, %8782
  store i32 %8783, ptr %1439, align 4
  %8784 = load i16, ptr %1433, align 2
  %8785 = zext i16 %8784 to i32
  %8786 = load i16, ptr %1434, align 2
  %8787 = zext i16 %8786 to i32
  %8788 = mul i32 %8785, %8787
  store i32 %8788, ptr %1437, align 4
  %8789 = load i16, ptr %1432, align 2
  %8790 = zext i16 %8789 to i32
  %8791 = load i16, ptr %1435, align 2
  %8792 = zext i16 %8791 to i32
  %8793 = mul i32 %8790, %8792
  store i32 %8793, ptr %1438, align 4
  %8794 = load i16, ptr %1432, align 2
  %8795 = zext i16 %8794 to i32
  %8796 = load i16, ptr %1434, align 2
  %8797 = zext i16 %8796 to i32
  %8798 = mul i32 %8795, %8797
  store i32 %8798, ptr %1436, align 4
  %8799 = load i32, ptr %1438, align 4
  %8800 = load i32, ptr %1437, align 4
  %8801 = add i32 %8800, %8799
  store i32 %8801, ptr %1437, align 4
  %8802 = load i32, ptr %1437, align 4
  %8803 = load i32, ptr %1438, align 4
  %8804 = icmp ult i32 %8802, %8803
  %8805 = zext i1 %8804 to i32
  %8806 = shl i32 %8805, 16
  %8807 = load i32, ptr %1437, align 4
  %8808 = lshr i32 %8807, 16
  %8809 = add i32 %8806, %8808
  %8810 = load i32, ptr %1436, align 4
  %8811 = add i32 %8810, %8809
  store i32 %8811, ptr %1436, align 4
  %8812 = load i32, ptr %1437, align 4
  %8813 = shl i32 %8812, 16
  store i32 %8813, ptr %1437, align 4
  %8814 = load i32, ptr %1437, align 4
  %8815 = load i32, ptr %1439, align 4
  %8816 = add i32 %8815, %8814
  store i32 %8816, ptr %1439, align 4
  %8817 = load i32, ptr %1439, align 4
  %8818 = load i32, ptr %1437, align 4
  %8819 = icmp ult i32 %8817, %8818
  %8820 = zext i1 %8819 to i32
  %8821 = load i32, ptr %1436, align 4
  %8822 = add i32 %8821, %8820
  store i32 %8822, ptr %1436, align 4
  %8823 = load i32, ptr %1439, align 4
  %8824 = load ptr, ptr %1431, align 8
  store i32 %8823, ptr %8824, align 4
  %8825 = load i32, ptr %1436, align 4
  %8826 = load ptr, ptr %1430, align 8
  store i32 %8825, ptr %8826, align 4
  %8827 = load i32, ptr %1466, align 4
  %8828 = load i32, ptr %1467, align 4
  %8829 = load i32, ptr %1464, align 4
  store i32 %8827, ptr %1440, align 4
  store i32 %8828, ptr %1441, align 4
  store i32 0, ptr %1442, align 4
  store i32 %8829, ptr %1443, align 4
  store ptr %1466, ptr %1444, align 8
  store ptr %1464, ptr %1445, align 8
  %8830 = load i32, ptr %1441, align 4
  %8831 = load i32, ptr %1443, align 4
  %8832 = add i32 %8830, %8831
  store i32 %8832, ptr %1446, align 4
  %8833 = load i32, ptr %1446, align 4
  %8834 = load ptr, ptr %1445, align 8
  store i32 %8833, ptr %8834, align 4
  %8835 = load i32, ptr %1440, align 4
  %8836 = load i32, ptr %1442, align 4
  %8837 = add i32 %8835, %8836
  %8838 = load i32, ptr %1446, align 4
  %8839 = load i32, ptr %1441, align 4
  %8840 = icmp ult i32 %8838, %8839
  %8841 = zext i1 %8840 to i32
  %8842 = add i32 %8837, %8841
  %8843 = load ptr, ptr %1444, align 8
  store i32 %8842, ptr %8843, align 4
  %8844 = load i32, ptr %1462, align 4
  %8845 = load i32, ptr %1463, align 4
  %8846 = load i32, ptr %1466, align 4
  store i32 %8844, ptr %1447, align 4
  store i32 %8845, ptr %1448, align 4
  store i32 0, ptr %1449, align 4
  store i32 %8846, ptr %1450, align 4
  store ptr %1462, ptr %1451, align 8
  store ptr %1463, ptr %1452, align 8
  %8847 = load i32, ptr %1448, align 4
  %8848 = load i32, ptr %1450, align 4
  %8849 = add i32 %8847, %8848
  store i32 %8849, ptr %1453, align 4
  %8850 = load i32, ptr %1453, align 4
  %8851 = load ptr, ptr %1452, align 8
  store i32 %8850, ptr %8851, align 4
  %8852 = load i32, ptr %1447, align 4
  %8853 = load i32, ptr %1449, align 4
  %8854 = add i32 %8852, %8853
  %8855 = load i32, ptr %1453, align 4
  %8856 = load i32, ptr %1448, align 4
  %8857 = icmp ult i32 %8855, %8856
  %8858 = zext i1 %8857 to i32
  %8859 = add i32 %8854, %8858
  %8860 = load ptr, ptr %1451, align 8
  store i32 %8859, ptr %8860, align 4
  %8861 = load i32, ptr %1465, align 4
  %8862 = load ptr, ptr %1461, align 8
  store i32 %8861, ptr %8862, align 4
  %8863 = load i32, ptr %1464, align 4
  %8864 = load ptr, ptr %1460, align 8
  store i32 %8863, ptr %8864, align 4
  %8865 = load i32, ptr %1463, align 4
  %8866 = load ptr, ptr %1459, align 8
  store i32 %8865, ptr %8866, align 4
  %8867 = load i32, ptr %1462, align 4
  %8868 = load ptr, ptr %1458, align 8
  store i32 %8867, ptr %8868, align 4
  %8869 = load i32, ptr %1552, align 4
  %8870 = load i32, ptr %1553, align 4
  %8871 = load i32, ptr %1548, align 4
  %8872 = load i32, ptr %1549, align 4
  store i32 %8869, ptr %1468, align 4
  store i32 %8870, ptr %1469, align 4
  store i32 %8871, ptr %1470, align 4
  store i32 %8872, ptr %1471, align 4
  store ptr %1552, ptr %1472, align 8
  store ptr %1553, ptr %1473, align 8
  %8873 = load i32, ptr %1469, align 4
  %8874 = load i32, ptr %1471, align 4
  %8875 = add i32 %8873, %8874
  store i32 %8875, ptr %1474, align 4
  %8876 = load i32, ptr %1474, align 4
  %8877 = load ptr, ptr %1473, align 8
  store i32 %8876, ptr %8877, align 4
  %8878 = load i32, ptr %1468, align 4
  %8879 = load i32, ptr %1470, align 4
  %8880 = add i32 %8878, %8879
  %8881 = load i32, ptr %1474, align 4
  %8882 = load i32, ptr %1469, align 4
  %8883 = icmp ult i32 %8881, %8882
  %8884 = zext i1 %8883 to i32
  %8885 = add i32 %8880, %8884
  %8886 = load ptr, ptr %1472, align 8
  store i32 %8885, ptr %8886, align 4
  %8887 = load i32, ptr %1555, align 4
  %8888 = icmp ne i32 %8887, 0
  %8889 = zext i1 %8888 to i32
  %8890 = load i32, ptr %1554, align 4
  %8891 = or i32 %8890, %8889
  store i32 %8891, ptr %1554, align 4
  %8892 = load i32, ptr %1552, align 4
  %8893 = icmp ule i32 2097152, %8892
  br i1 %8893, label %8894, label %8971

8894:                                             ; preds = %shortShift64Left.exit
  %8895 = load i32, ptr %1552, align 4
  %8896 = load i32, ptr %1553, align 4
  %8897 = load i32, ptr %1554, align 4
  store i32 %8895, ptr %1475, align 4
  store i32 %8896, ptr %1476, align 4
  store i32 %8897, ptr %1477, align 4
  store i32 1, ptr %1478, align 4
  store ptr %1552, ptr %1479, align 8
  store ptr %1553, ptr %1480, align 8
  store ptr %1554, ptr %1481, align 8
  %8898 = load i32, ptr %1478, align 4
  %8899 = sub nsw i32 0, %8898
  %8900 = and i32 %8899, 31
  store i32 %8900, ptr %1485, align 4
  %8901 = load i32, ptr %1478, align 4
  %8902 = icmp eq i32 %8901, 0
  br i1 %8902, label %8903, label %8907

8903:                                             ; preds = %8894
  %8904 = load i32, ptr %1477, align 4
  store i32 %8904, ptr %1484, align 4
  %8905 = load i32, ptr %1476, align 4
  store i32 %8905, ptr %1483, align 4
  %8906 = load i32, ptr %1475, align 4
  store i32 %8906, ptr %1482, align 4
  br label %shift64ExtraRightJamming.exit2

8907:                                             ; preds = %8894
  %8908 = load i32, ptr %1478, align 4
  %8909 = icmp slt i32 %8908, 32
  br i1 %8909, label %8910, label %8924

8910:                                             ; preds = %8907
  %8911 = load i32, ptr %1476, align 4
  %8912 = load i32, ptr %1485, align 4
  %8913 = shl i32 %8911, %8912
  store i32 %8913, ptr %1484, align 4
  %8914 = load i32, ptr %1475, align 4
  %8915 = load i32, ptr %1485, align 4
  %8916 = shl i32 %8914, %8915
  %8917 = load i32, ptr %1476, align 4
  %8918 = load i32, ptr %1478, align 4
  %8919 = lshr i32 %8917, %8918
  %8920 = or i32 %8916, %8919
  store i32 %8920, ptr %1483, align 4
  %8921 = load i32, ptr %1475, align 4
  %8922 = load i32, ptr %1478, align 4
  %8923 = lshr i32 %8921, %8922
  store i32 %8923, ptr %1482, align 4
  br label %8957

8924:                                             ; preds = %8907
  %8925 = load i32, ptr %1478, align 4
  %8926 = icmp eq i32 %8925, 32
  br i1 %8926, label %8927, label %8930

8927:                                             ; preds = %8924
  %8928 = load i32, ptr %1476, align 4
  store i32 %8928, ptr %1484, align 4
  %8929 = load i32, ptr %1475, align 4
  store i32 %8929, ptr %1483, align 4
  br label %8956

8930:                                             ; preds = %8924
  %8931 = load i32, ptr %1476, align 4
  %8932 = load i32, ptr %1477, align 4
  %8933 = or i32 %8932, %8931
  store i32 %8933, ptr %1477, align 4
  %8934 = load i32, ptr %1478, align 4
  %8935 = icmp slt i32 %8934, 64
  br i1 %8935, label %8936, label %8944

8936:                                             ; preds = %8930
  %8937 = load i32, ptr %1475, align 4
  %8938 = load i32, ptr %1485, align 4
  %8939 = shl i32 %8937, %8938
  store i32 %8939, ptr %1484, align 4
  %8940 = load i32, ptr %1475, align 4
  %8941 = load i32, ptr %1478, align 4
  %8942 = and i32 %8941, 31
  %8943 = lshr i32 %8940, %8942
  store i32 %8943, ptr %1483, align 4
  br label %8955

8944:                                             ; preds = %8930
  %8945 = load i32, ptr %1478, align 4
  %8946 = icmp eq i32 %8945, 64
  br i1 %8946, label %8947, label %8949

8947:                                             ; preds = %8944
  %8948 = load i32, ptr %1475, align 4
  br label %8953

8949:                                             ; preds = %8944
  %8950 = load i32, ptr %1475, align 4
  %8951 = icmp ne i32 %8950, 0
  %8952 = zext i1 %8951 to i32
  br label %8953

8953:                                             ; preds = %8949, %8947
  %8954 = phi i32 [ %8948, %8947 ], [ %8952, %8949 ]
  store i32 %8954, ptr %1484, align 4
  store i32 0, ptr %1483, align 4
  br label %8955

8955:                                             ; preds = %8953, %8936
  br label %8956

8956:                                             ; preds = %8955, %8927
  store i32 0, ptr %1482, align 4
  br label %8957

8957:                                             ; preds = %8956, %8910
  %8958 = load i32, ptr %1477, align 4
  %8959 = icmp ne i32 %8958, 0
  %8960 = zext i1 %8959 to i32
  %8961 = load i32, ptr %1484, align 4
  %8962 = or i32 %8961, %8960
  store i32 %8962, ptr %1484, align 4
  br label %shift64ExtraRightJamming.exit2

shift64ExtraRightJamming.exit2:                   ; preds = %8903, %8957
  %8963 = load i32, ptr %1484, align 4
  %8964 = load ptr, ptr %1481, align 8
  store i32 %8963, ptr %8964, align 4
  %8965 = load i32, ptr %1483, align 4
  %8966 = load ptr, ptr %1480, align 8
  store i32 %8965, ptr %8966, align 4
  %8967 = load i32, ptr %1482, align 4
  %8968 = load ptr, ptr %1479, align 8
  store i32 %8967, ptr %8968, align 4
  %8969 = load i32, ptr %1547, align 4
  %8970 = add nsw i32 %8969, 1
  store i32 %8970, ptr %1547, align 4
  br label %8971

8971:                                             ; preds = %shift64ExtraRightJamming.exit2, %shortShift64Left.exit
  %8972 = load i32, ptr %1544, align 4
  %8973 = load i32, ptr %1547, align 4
  %8974 = load i32, ptr %1552, align 4
  %8975 = load i32, ptr %1553, align 4
  %8976 = load i32, ptr %1554, align 4
  store i32 %8972, ptr %1530, align 4
  store i32 %8973, ptr %1531, align 4
  store i32 %8974, ptr %1532, align 4
  store i32 %8975, ptr %1533, align 4
  store i32 %8976, ptr %1534, align 4
  %8977 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %8977, ptr %1535, align 4
  %8978 = load i32, ptr %1535, align 4
  %8979 = icmp eq i32 %8978, 0
  %8980 = zext i1 %8979 to i32
  store i32 %8980, ptr %1536, align 4
  %8981 = load i32, ptr %1534, align 4
  %8982 = icmp slt i32 %8981, 0
  %8983 = zext i1 %8982 to i32
  store i32 %8983, ptr %1537, align 4
  %8984 = load i32, ptr %1536, align 4
  %8985 = icmp ne i32 %8984, 0
  br i1 %8985, label %9013, label %8986

8986:                                             ; preds = %8971
  %8987 = load i32, ptr %1535, align 4
  %8988 = icmp eq i32 %8987, 1
  br i1 %8988, label %8989, label %8990

8989:                                             ; preds = %8986
  store i32 0, ptr %1537, align 4
  br label %9012

8990:                                             ; preds = %8986
  %8991 = load i32, ptr %1530, align 4
  %8992 = icmp ne i32 %8991, 0
  br i1 %8992, label %8993, label %9002

8993:                                             ; preds = %8990
  %8994 = load i32, ptr %1535, align 4
  %8995 = icmp eq i32 %8994, 2
  br i1 %8995, label %8996, label %8999

8996:                                             ; preds = %8993
  %8997 = load i32, ptr %1534, align 4
  %8998 = icmp ne i32 %8997, 0
  br label %8999

8999:                                             ; preds = %8996, %8993
  %9000 = phi i1 [ false, %8993 ], [ %8998, %8996 ]
  %9001 = zext i1 %9000 to i32
  store i32 %9001, ptr %1537, align 4
  br label %9011

9002:                                             ; preds = %8990
  %9003 = load i32, ptr %1535, align 4
  %9004 = icmp eq i32 %9003, 3
  br i1 %9004, label %9005, label %9008

9005:                                             ; preds = %9002
  %9006 = load i32, ptr %1534, align 4
  %9007 = icmp ne i32 %9006, 0
  br label %9008

9008:                                             ; preds = %9005, %9002
  %9009 = phi i1 [ false, %9002 ], [ %9007, %9005 ]
  %9010 = zext i1 %9009 to i32
  store i32 %9010, ptr %1537, align 4
  br label %9011

9011:                                             ; preds = %9008, %8999
  br label %9012

9012:                                             ; preds = %9011, %8989
  br label %9013

9013:                                             ; preds = %9012, %8971
  %9014 = load i32, ptr %1531, align 4
  %9015 = trunc i32 %9014 to i16
  %9016 = zext i16 %9015 to i32
  %9017 = icmp sle i32 2045, %9016
  br i1 %9017, label %9018, label %9232

9018:                                             ; preds = %9013
  %9019 = load i32, ptr %1531, align 4
  %9020 = icmp slt i32 2045, %9019
  br i1 %9020, label %9040, label %9021

9021:                                             ; preds = %9018
  %9022 = load i32, ptr %1531, align 4
  %9023 = icmp eq i32 %9022, 2045
  br i1 %9023, label %9024, label %9082

9024:                                             ; preds = %9021
  %9025 = load i32, ptr %1532, align 4
  %9026 = load i32, ptr %1533, align 4
  store i32 2097151, ptr %1486, align 4
  store i32 -1, ptr %1487, align 4
  store i32 %9025, ptr %1488, align 4
  store i32 %9026, ptr %1489, align 4
  %9027 = load i32, ptr %1486, align 4
  %9028 = load i32, ptr %1488, align 4
  %9029 = icmp eq i32 %9027, %9028
  br i1 %9029, label %9030, label %eq64.exit

9030:                                             ; preds = %9024
  %9031 = load i32, ptr %1487, align 4
  %9032 = load i32, ptr %1489, align 4
  %9033 = icmp eq i32 %9031, %9032
  br label %eq64.exit

eq64.exit:                                        ; preds = %9024, %9030
  %9034 = phi i1 [ false, %9024 ], [ %9033, %9030 ]
  %9035 = zext i1 %9034 to i32
  %9036 = icmp ne i32 %9035, 0
  br i1 %9036, label %9037, label %9082

9037:                                             ; preds = %eq64.exit
  %9038 = load i32, ptr %1537, align 4
  %9039 = icmp ne i32 %9038, 0
  br i1 %9039, label %9040, label %9082

9040:                                             ; preds = %9037, %9018
  store i32 5, ptr %1490, align 4
  %9041 = load i32, ptr %1490, align 4
  %9042 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9043 = or i32 %9042, %9041
  store i32 %9043, ptr @movlite_inline_float_exception_flags, align 4
  %9044 = load i32, ptr %1535, align 4
  %9045 = icmp eq i32 %9044, 1
  br i1 %9045, label %9058, label %9046

9046:                                             ; preds = %9040
  %9047 = load i32, ptr %1530, align 4
  %9048 = icmp ne i32 %9047, 0
  br i1 %9048, label %9049, label %9052

9049:                                             ; preds = %9046
  %9050 = load i32, ptr %1535, align 4
  %9051 = icmp eq i32 %9050, 3
  br i1 %9051, label %9058, label %9052

9052:                                             ; preds = %9049, %9046
  %9053 = load i32, ptr %1530, align 4
  %9054 = icmp ne i32 %9053, 0
  br i1 %9054, label %9070, label %9055

9055:                                             ; preds = %9052
  %9056 = load i32, ptr %1535, align 4
  %9057 = icmp eq i32 %9056, 2
  br i1 %9057, label %9058, label %9070

9058:                                             ; preds = %9055, %9049, %9040
  %9059 = load i32, ptr %1530, align 4
  store i32 %9059, ptr %1492, align 4
  store i32 2046, ptr %1493, align 4
  store i32 1048575, ptr %1494, align 4
  store i32 -1, ptr %1495, align 4
  %9060 = load i32, ptr %1495, align 4
  %9061 = getelementptr inbounds nuw %struct.float64, ptr %1491, i32 0, i32 1
  store i32 %9060, ptr %9061, align 4
  %9062 = load i32, ptr %1492, align 4
  %9063 = shl i32 %9062, 31
  %9064 = load i32, ptr %1493, align 4
  %9065 = shl i32 %9064, 20
  %9066 = add i32 %9063, %9065
  %9067 = load i32, ptr %1494, align 4
  %9068 = add i32 %9066, %9067
  store i32 %9068, ptr %1491, align 4
  %9069 = load i64, ptr %1491, align 4
  store i64 %9069, ptr %1529, align 4
  br label %roundAndPackFloat64.exit

9070:                                             ; preds = %9055, %9052
  %9071 = load i32, ptr %1530, align 4
  store i32 %9071, ptr %1497, align 4
  store i32 2047, ptr %1498, align 4
  store i32 0, ptr %1499, align 4
  store i32 0, ptr %1500, align 4
  %9072 = load i32, ptr %1500, align 4
  %9073 = getelementptr inbounds nuw %struct.float64, ptr %1496, i32 0, i32 1
  store i32 %9072, ptr %9073, align 4
  %9074 = load i32, ptr %1497, align 4
  %9075 = shl i32 %9074, 31
  %9076 = load i32, ptr %1498, align 4
  %9077 = shl i32 %9076, 20
  %9078 = add i32 %9075, %9077
  %9079 = load i32, ptr %1499, align 4
  %9080 = add i32 %9078, %9079
  store i32 %9080, ptr %1496, align 4
  %9081 = load i64, ptr %1496, align 4
  store i64 %9081, ptr %1529, align 4
  br label %roundAndPackFloat64.exit

9082:                                             ; preds = %9037, %eq64.exit, %9021
  %9083 = load i32, ptr %1531, align 4
  %9084 = icmp slt i32 %9083, 0
  br i1 %9084, label %9085, label %9231

9085:                                             ; preds = %9082
  %9086 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %9087 = icmp eq i32 %9086, 1
  br i1 %9087, label %9113, label %9088

9088:                                             ; preds = %9085
  %9089 = load i32, ptr %1531, align 4
  %9090 = icmp slt i32 %9089, -1
  br i1 %9090, label %9113, label %9091

9091:                                             ; preds = %9088
  %9092 = load i32, ptr %1537, align 4
  %9093 = icmp ne i32 %9092, 0
  br i1 %9093, label %9094, label %9113

9094:                                             ; preds = %9091
  %9095 = load i32, ptr %1532, align 4
  %9096 = load i32, ptr %1533, align 4
  store i32 %9095, ptr %1501, align 4
  store i32 %9096, ptr %1502, align 4
  store i32 2097151, ptr %1503, align 4
  store i32 -1, ptr %1504, align 4
  %9097 = load i32, ptr %1501, align 4
  %9098 = load i32, ptr %1503, align 4
  %9099 = icmp ult i32 %9097, %9098
  br i1 %9099, label %lt64.exit, label %9100

9100:                                             ; preds = %9094
  %9101 = load i32, ptr %1501, align 4
  %9102 = load i32, ptr %1503, align 4
  %9103 = icmp eq i32 %9101, %9102
  br i1 %9103, label %9104, label %9108

9104:                                             ; preds = %9100
  %9105 = load i32, ptr %1502, align 4
  %9106 = load i32, ptr %1504, align 4
  %9107 = icmp ult i32 %9105, %9106
  br label %9108

9108:                                             ; preds = %9104, %9100
  %9109 = phi i1 [ false, %9100 ], [ %9107, %9104 ]
  br label %lt64.exit

lt64.exit:                                        ; preds = %9094, %9108
  %9110 = phi i1 [ true, %9094 ], [ %9109, %9108 ]
  %9111 = zext i1 %9110 to i32
  %9112 = icmp ne i32 %9111, 0
  br label %9113

9113:                                             ; preds = %lt64.exit, %9091, %9088, %9085
  %9114 = phi i1 [ true, %9091 ], [ true, %9088 ], [ true, %9085 ], [ %9112, %lt64.exit ]
  %9115 = zext i1 %9114 to i32
  store i32 %9115, ptr %1538, align 4
  %9116 = load i32, ptr %1532, align 4
  %9117 = load i32, ptr %1533, align 4
  %9118 = load i32, ptr %1534, align 4
  %9119 = load i32, ptr %1531, align 4
  %9120 = sub nsw i32 0, %9119
  store i32 %9116, ptr %1505, align 4
  store i32 %9117, ptr %1506, align 4
  store i32 %9118, ptr %1507, align 4
  store i32 %9120, ptr %1508, align 4
  store ptr %1532, ptr %1509, align 8
  store ptr %1533, ptr %1510, align 8
  store ptr %1534, ptr %1511, align 8
  %9121 = load i32, ptr %1508, align 4
  %9122 = sub nsw i32 0, %9121
  %9123 = and i32 %9122, 31
  store i32 %9123, ptr %1515, align 4
  %9124 = load i32, ptr %1508, align 4
  %9125 = icmp eq i32 %9124, 0
  br i1 %9125, label %9126, label %9130

9126:                                             ; preds = %9113
  %9127 = load i32, ptr %1507, align 4
  store i32 %9127, ptr %1514, align 4
  %9128 = load i32, ptr %1506, align 4
  store i32 %9128, ptr %1513, align 4
  %9129 = load i32, ptr %1505, align 4
  store i32 %9129, ptr %1512, align 4
  br label %shift64ExtraRightJamming.exit

9130:                                             ; preds = %9113
  %9131 = load i32, ptr %1508, align 4
  %9132 = icmp slt i32 %9131, 32
  br i1 %9132, label %9133, label %9147

9133:                                             ; preds = %9130
  %9134 = load i32, ptr %1506, align 4
  %9135 = load i32, ptr %1515, align 4
  %9136 = shl i32 %9134, %9135
  store i32 %9136, ptr %1514, align 4
  %9137 = load i32, ptr %1505, align 4
  %9138 = load i32, ptr %1515, align 4
  %9139 = shl i32 %9137, %9138
  %9140 = load i32, ptr %1506, align 4
  %9141 = load i32, ptr %1508, align 4
  %9142 = lshr i32 %9140, %9141
  %9143 = or i32 %9139, %9142
  store i32 %9143, ptr %1513, align 4
  %9144 = load i32, ptr %1505, align 4
  %9145 = load i32, ptr %1508, align 4
  %9146 = lshr i32 %9144, %9145
  store i32 %9146, ptr %1512, align 4
  br label %9180

9147:                                             ; preds = %9130
  %9148 = load i32, ptr %1508, align 4
  %9149 = icmp eq i32 %9148, 32
  br i1 %9149, label %9150, label %9153

9150:                                             ; preds = %9147
  %9151 = load i32, ptr %1506, align 4
  store i32 %9151, ptr %1514, align 4
  %9152 = load i32, ptr %1505, align 4
  store i32 %9152, ptr %1513, align 4
  br label %9179

9153:                                             ; preds = %9147
  %9154 = load i32, ptr %1506, align 4
  %9155 = load i32, ptr %1507, align 4
  %9156 = or i32 %9155, %9154
  store i32 %9156, ptr %1507, align 4
  %9157 = load i32, ptr %1508, align 4
  %9158 = icmp slt i32 %9157, 64
  br i1 %9158, label %9159, label %9167

9159:                                             ; preds = %9153
  %9160 = load i32, ptr %1505, align 4
  %9161 = load i32, ptr %1515, align 4
  %9162 = shl i32 %9160, %9161
  store i32 %9162, ptr %1514, align 4
  %9163 = load i32, ptr %1505, align 4
  %9164 = load i32, ptr %1508, align 4
  %9165 = and i32 %9164, 31
  %9166 = lshr i32 %9163, %9165
  store i32 %9166, ptr %1513, align 4
  br label %9178

9167:                                             ; preds = %9153
  %9168 = load i32, ptr %1508, align 4
  %9169 = icmp eq i32 %9168, 64
  br i1 %9169, label %9170, label %9172

9170:                                             ; preds = %9167
  %9171 = load i32, ptr %1505, align 4
  br label %9176

9172:                                             ; preds = %9167
  %9173 = load i32, ptr %1505, align 4
  %9174 = icmp ne i32 %9173, 0
  %9175 = zext i1 %9174 to i32
  br label %9176

9176:                                             ; preds = %9172, %9170
  %9177 = phi i32 [ %9171, %9170 ], [ %9175, %9172 ]
  store i32 %9177, ptr %1514, align 4
  store i32 0, ptr %1513, align 4
  br label %9178

9178:                                             ; preds = %9176, %9159
  br label %9179

9179:                                             ; preds = %9178, %9150
  store i32 0, ptr %1512, align 4
  br label %9180

9180:                                             ; preds = %9179, %9133
  %9181 = load i32, ptr %1507, align 4
  %9182 = icmp ne i32 %9181, 0
  %9183 = zext i1 %9182 to i32
  %9184 = load i32, ptr %1514, align 4
  %9185 = or i32 %9184, %9183
  store i32 %9185, ptr %1514, align 4
  br label %shift64ExtraRightJamming.exit

shift64ExtraRightJamming.exit:                    ; preds = %9126, %9180
  %9186 = load i32, ptr %1514, align 4
  %9187 = load ptr, ptr %1511, align 8
  store i32 %9186, ptr %9187, align 4
  %9188 = load i32, ptr %1513, align 4
  %9189 = load ptr, ptr %1510, align 8
  store i32 %9188, ptr %9189, align 4
  %9190 = load i32, ptr %1512, align 4
  %9191 = load ptr, ptr %1509, align 8
  store i32 %9190, ptr %9191, align 4
  store i32 0, ptr %1531, align 4
  %9192 = load i32, ptr %1538, align 4
  %9193 = icmp ne i32 %9192, 0
  br i1 %9193, label %9194, label %9201

9194:                                             ; preds = %shift64ExtraRightJamming.exit
  %9195 = load i32, ptr %1534, align 4
  %9196 = icmp ne i32 %9195, 0
  br i1 %9196, label %9197, label %9201

9197:                                             ; preds = %9194
  store i32 2, ptr %1516, align 4
  %9198 = load i32, ptr %1516, align 4
  %9199 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9200 = or i32 %9199, %9198
  store i32 %9200, ptr @movlite_inline_float_exception_flags, align 4
  br label %9201

9201:                                             ; preds = %9197, %9194, %shift64ExtraRightJamming.exit
  %9202 = load i32, ptr %1536, align 4
  %9203 = icmp ne i32 %9202, 0
  br i1 %9203, label %9204, label %9208

9204:                                             ; preds = %9201
  %9205 = load i32, ptr %1534, align 4
  %9206 = icmp slt i32 %9205, 0
  %9207 = zext i1 %9206 to i32
  store i32 %9207, ptr %1537, align 4
  br label %9230

9208:                                             ; preds = %9201
  %9209 = load i32, ptr %1530, align 4
  %9210 = icmp ne i32 %9209, 0
  br i1 %9210, label %9211, label %9220

9211:                                             ; preds = %9208
  %9212 = load i32, ptr %1535, align 4
  %9213 = icmp eq i32 %9212, 2
  br i1 %9213, label %9214, label %9217

9214:                                             ; preds = %9211
  %9215 = load i32, ptr %1534, align 4
  %9216 = icmp ne i32 %9215, 0
  br label %9217

9217:                                             ; preds = %9214, %9211
  %9218 = phi i1 [ false, %9211 ], [ %9216, %9214 ]
  %9219 = zext i1 %9218 to i32
  store i32 %9219, ptr %1537, align 4
  br label %9229

9220:                                             ; preds = %9208
  %9221 = load i32, ptr %1535, align 4
  %9222 = icmp eq i32 %9221, 3
  br i1 %9222, label %9223, label %9226

9223:                                             ; preds = %9220
  %9224 = load i32, ptr %1534, align 4
  %9225 = icmp ne i32 %9224, 0
  br label %9226

9226:                                             ; preds = %9223, %9220
  %9227 = phi i1 [ false, %9220 ], [ %9225, %9223 ]
  %9228 = zext i1 %9227 to i32
  store i32 %9228, ptr %1537, align 4
  br label %9229

9229:                                             ; preds = %9226, %9217
  br label %9230

9230:                                             ; preds = %9229, %9204
  br label %9231

9231:                                             ; preds = %9230, %9082
  br label %9232

9232:                                             ; preds = %9231, %9013
  %9233 = load i32, ptr %1534, align 4
  %9234 = icmp ne i32 %9233, 0
  br i1 %9234, label %9235, label %9238

9235:                                             ; preds = %9232
  %9236 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9237 = or i32 %9236, 1
  store i32 %9237, ptr @movlite_inline_float_exception_flags, align 4
  br label %9238

9238:                                             ; preds = %9235, %9232
  %9239 = load i32, ptr %1537, align 4
  %9240 = icmp ne i32 %9239, 0
  br i1 %9240, label %9241, label %9268

9241:                                             ; preds = %9238
  %9242 = load i32, ptr %1532, align 4
  %9243 = load i32, ptr %1533, align 4
  store i32 %9242, ptr %1517, align 4
  store i32 %9243, ptr %1518, align 4
  store i32 0, ptr %1519, align 4
  store i32 1, ptr %1520, align 4
  store ptr %1532, ptr %1521, align 8
  store ptr %1533, ptr %1522, align 8
  %9244 = load i32, ptr %1518, align 4
  %9245 = load i32, ptr %1520, align 4
  %9246 = add i32 %9244, %9245
  store i32 %9246, ptr %1523, align 4
  %9247 = load i32, ptr %1523, align 4
  %9248 = load ptr, ptr %1522, align 8
  store i32 %9247, ptr %9248, align 4
  %9249 = load i32, ptr %1517, align 4
  %9250 = load i32, ptr %1519, align 4
  %9251 = add i32 %9249, %9250
  %9252 = load i32, ptr %1523, align 4
  %9253 = load i32, ptr %1518, align 4
  %9254 = icmp ult i32 %9252, %9253
  %9255 = zext i1 %9254 to i32
  %9256 = add i32 %9251, %9255
  %9257 = load ptr, ptr %1521, align 8
  store i32 %9256, ptr %9257, align 4
  %9258 = load i32, ptr %1534, align 4
  %9259 = load i32, ptr %1534, align 4
  %9260 = add i32 %9258, %9259
  %9261 = icmp eq i32 %9260, 0
  %9262 = zext i1 %9261 to i32
  %9263 = load i32, ptr %1536, align 4
  %9264 = and i32 %9262, %9263
  %9265 = xor i32 %9264, -1
  %9266 = load i32, ptr %1533, align 4
  %9267 = and i32 %9266, %9265
  store i32 %9267, ptr %1533, align 4
  br label %9275

9268:                                             ; preds = %9238
  %9269 = load i32, ptr %1532, align 4
  %9270 = load i32, ptr %1533, align 4
  %9271 = or i32 %9269, %9270
  %9272 = icmp eq i32 %9271, 0
  br i1 %9272, label %9273, label %9274

9273:                                             ; preds = %9268
  store i32 0, ptr %1531, align 4
  br label %9274

9274:                                             ; preds = %9273, %9268
  br label %9275

9275:                                             ; preds = %9274, %9241
  %9276 = load i32, ptr %1530, align 4
  %9277 = load i32, ptr %1531, align 4
  %9278 = load i32, ptr %1532, align 4
  %9279 = load i32, ptr %1533, align 4
  store i32 %9276, ptr %1525, align 4
  store i32 %9277, ptr %1526, align 4
  store i32 %9278, ptr %1527, align 4
  store i32 %9279, ptr %1528, align 4
  %9280 = load i32, ptr %1528, align 4
  %9281 = getelementptr inbounds nuw %struct.float64, ptr %1524, i32 0, i32 1
  store i32 %9280, ptr %9281, align 4
  %9282 = load i32, ptr %1525, align 4
  %9283 = shl i32 %9282, 31
  %9284 = load i32, ptr %1526, align 4
  %9285 = shl i32 %9284, 20
  %9286 = add i32 %9283, %9285
  %9287 = load i32, ptr %1527, align 4
  %9288 = add i32 %9286, %9287
  store i32 %9288, ptr %1524, align 4
  %9289 = load i64, ptr %1524, align 4
  store i64 %9289, ptr %1529, align 4
  br label %roundAndPackFloat64.exit

roundAndPackFloat64.exit:                         ; preds = %9058, %9070, %9275
  %9290 = load i64, ptr %1529, align 4
  store i64 %9290, ptr %1539, align 4
  br label %float64_mul.exit

float64_mul.exit:                                 ; preds = %propagateFloat64NaN.exit14, %8049, %propagateFloat64NaN.exit, %8245, %8250, %8270, %8399, %roundAndPackFloat64.exit
  %9291 = load i64, ptr %1539, align 4
  %9292 = shl i64 %9291, 32
  %9293 = lshr i64 %9291, 32
  %9294 = or i64 %9292, %9293
  %9295 = bitcast i64 %9294 to double
  store double %9295, ptr %1573, align 8
  %9296 = load double, ptr %1572, align 8
  %9297 = load double, ptr %1573, align 8
  %9298 = bitcast double %9296 to i64
  %9299 = shl i64 %9298, 32
  %9300 = lshr i64 %9298, 32
  %9301 = or i64 %9299, %9300
  %9302 = bitcast double %9297 to i64
  %9303 = shl i64 %9302, 32
  %9304 = lshr i64 %9302, 32
  %9305 = or i64 %9303, %9304
  store i64 %9301, ptr %1567, align 4
  store i64 %9305, ptr %1568, align 4
  %9306 = load i64, ptr %1567, align 4
  store i64 %9306, ptr %1557, align 4
  %9307 = load i32, ptr %1557, align 4
  %9308 = lshr i32 %9307, 20
  %9309 = and i32 %9308, 2047
  %9310 = icmp eq i32 %9309, 2047
  br i1 %9310, label %9311, label %9320

9311:                                             ; preds = %float64_mul.exit
  %9312 = load i64, ptr %1567, align 4
  store i64 %9312, ptr %1558, align 4
  %9313 = load i32, ptr %1558, align 4
  %9314 = and i32 %9313, 1048575
  %9315 = load i64, ptr %1567, align 4
  store i64 %9315, ptr %1559, align 4
  %9316 = getelementptr inbounds nuw %struct.float64, ptr %1559, i32 0, i32 1
  %9317 = load i32, ptr %9316, align 4
  %9318 = or i32 %9314, %9317
  %9319 = icmp ne i32 %9318, 0
  br i1 %9319, label %9335, label %9320

9320:                                             ; preds = %9311, %float64_mul.exit
  %9321 = load i64, ptr %1568, align 4
  store i64 %9321, ptr %1560, align 4
  %9322 = load i32, ptr %1560, align 4
  %9323 = lshr i32 %9322, 20
  %9324 = and i32 %9323, 2047
  %9325 = icmp eq i32 %9324, 2047
  br i1 %9325, label %9326, label %9378

9326:                                             ; preds = %9320
  %9327 = load i64, ptr %1568, align 4
  store i64 %9327, ptr %1561, align 4
  %9328 = load i32, ptr %1561, align 4
  %9329 = and i32 %9328, 1048575
  %9330 = load i64, ptr %1568, align 4
  store i64 %9330, ptr %1562, align 4
  %9331 = getelementptr inbounds nuw %struct.float64, ptr %1562, i32 0, i32 1
  %9332 = load i32, ptr %9331, align 4
  %9333 = or i32 %9329, %9332
  %9334 = icmp ne i32 %9333, 0
  br i1 %9334, label %9335, label %9378

9335:                                             ; preds = %9326, %9311
  %9336 = load i64, ptr %1567, align 4
  store i64 %9336, ptr %1563, align 4
  %9337 = load i32, ptr %1563, align 4
  %9338 = lshr i32 %9337, 19
  %9339 = and i32 %9338, 4095
  %9340 = icmp eq i32 %9339, 4094
  br i1 %9340, label %9341, label %float64_is_signaling_nan.exit1

9341:                                             ; preds = %9335
  %9342 = getelementptr inbounds nuw %struct.float64, ptr %1563, i32 0, i32 1
  %9343 = load i32, ptr %9342, align 4
  %9344 = icmp ne i32 %9343, 0
  br i1 %9344, label %9349, label %9345

9345:                                             ; preds = %9341
  %9346 = load i32, ptr %1563, align 4
  %9347 = and i32 %9346, 524287
  %9348 = icmp ne i32 %9347, 0
  br label %9349

9349:                                             ; preds = %9345, %9341
  %9350 = phi i1 [ true, %9341 ], [ %9348, %9345 ]
  br label %float64_is_signaling_nan.exit1

float64_is_signaling_nan.exit1:                   ; preds = %9335, %9349
  %9351 = phi i1 [ false, %9335 ], [ %9350, %9349 ]
  %9352 = zext i1 %9351 to i32
  %9353 = icmp ne i32 %9352, 0
  br i1 %9353, label %9373, label %9354

9354:                                             ; preds = %float64_is_signaling_nan.exit1
  %9355 = load i64, ptr %1568, align 4
  store i64 %9355, ptr %1564, align 4
  %9356 = load i32, ptr %1564, align 4
  %9357 = lshr i32 %9356, 19
  %9358 = and i32 %9357, 4095
  %9359 = icmp eq i32 %9358, 4094
  br i1 %9359, label %9360, label %float64_is_signaling_nan.exit

9360:                                             ; preds = %9354
  %9361 = getelementptr inbounds nuw %struct.float64, ptr %1564, i32 0, i32 1
  %9362 = load i32, ptr %9361, align 4
  %9363 = icmp ne i32 %9362, 0
  br i1 %9363, label %9368, label %9364

9364:                                             ; preds = %9360
  %9365 = load i32, ptr %1564, align 4
  %9366 = and i32 %9365, 524287
  %9367 = icmp ne i32 %9366, 0
  br label %9368

9368:                                             ; preds = %9364, %9360
  %9369 = phi i1 [ true, %9360 ], [ %9367, %9364 ]
  br label %float64_is_signaling_nan.exit

float64_is_signaling_nan.exit:                    ; preds = %9354, %9368
  %9370 = phi i1 [ false, %9354 ], [ %9369, %9368 ]
  %9371 = zext i1 %9370 to i32
  %9372 = icmp ne i32 %9371, 0
  br i1 %9372, label %9373, label %9377

9373:                                             ; preds = %float64_is_signaling_nan.exit, %float64_is_signaling_nan.exit1
  store i32 16, ptr %1565, align 4
  %9374 = load i32, ptr %1565, align 4
  %9375 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9376 = or i32 %9375, %9374
  store i32 %9376, ptr @movlite_inline_float_exception_flags, align 4
  br label %9377

9377:                                             ; preds = %9373, %float64_is_signaling_nan.exit
  store i32 0, ptr %1566, align 4
  br label %float64_eq.exit

9378:                                             ; preds = %9326, %9320
  %9379 = getelementptr inbounds nuw %struct.float64, ptr %1567, i32 0, i32 1
  %9380 = load i32, ptr %9379, align 4
  %9381 = getelementptr inbounds nuw %struct.float64, ptr %1568, i32 0, i32 1
  %9382 = load i32, ptr %9381, align 4
  %9383 = icmp eq i32 %9380, %9382
  br i1 %9383, label %9384, label %9402

9384:                                             ; preds = %9378
  %9385 = load i32, ptr %1567, align 4
  %9386 = load i32, ptr %1568, align 4
  %9387 = icmp eq i32 %9385, %9386
  br i1 %9387, label %9400, label %9388

9388:                                             ; preds = %9384
  %9389 = getelementptr inbounds nuw %struct.float64, ptr %1567, i32 0, i32 1
  %9390 = load i32, ptr %9389, align 4
  %9391 = icmp eq i32 %9390, 0
  br i1 %9391, label %9392, label %9398

9392:                                             ; preds = %9388
  %9393 = load i32, ptr %1567, align 4
  %9394 = load i32, ptr %1568, align 4
  %9395 = or i32 %9393, %9394
  %9396 = shl i32 %9395, 1
  %9397 = icmp eq i32 %9396, 0
  br label %9398

9398:                                             ; preds = %9392, %9388
  %9399 = phi i1 [ false, %9388 ], [ %9397, %9392 ]
  br label %9400

9400:                                             ; preds = %9398, %9384
  %9401 = phi i1 [ true, %9384 ], [ %9399, %9398 ]
  br label %9402

9402:                                             ; preds = %9400, %9378
  %9403 = phi i1 [ false, %9378 ], [ %9401, %9400 ]
  %9404 = zext i1 %9403 to i32
  store i32 %9404, ptr %1566, align 4
  br label %float64_eq.exit

float64_eq.exit:                                  ; preds = %9377, %9402
  %9405 = load i32, ptr %1566, align 4
  %9406 = icmp ne i32 %9405, 0
  %9407 = xor i1 %9406, true
  %9408 = zext i1 %9407 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %9408, i32 2, i32 1) #3
  br i1 %9407, label %9409, label %9414

9409:                                             ; preds = %float64_eq.exit
  %9410 = load double, ptr %1572, align 8
  %9411 = load double, ptr %1573, align 8
  %9412 = call i32 (ptr, ...) @printf(ptr noundef @.str, double noundef %9410, double noundef %9411)
  %9413 = call i32 (ptr, ...) @printf(ptr noundef @.str.1)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #3
  br label %9419

9414:                                             ; preds = %float64_eq.exit
  %9415 = load double, ptr %1572, align 8
  %9416 = load double, ptr %1573, align 8
  %9417 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, double noundef %9415, double noundef %9416)
  %9418 = call i32 (ptr, ...) @printf(ptr noundef @.str.3)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #3
  br label %9419

9419:                                             ; preds = %9414, %9409
  ret i32 0
}

declare i32 @printf(ptr noundef, ...) #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5, !5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"clang version 21.1.8 (https://github.com/llvm/llvm-project.git 2078da43e25a4623cab2d0d60decddf709aaea28)"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
