; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/float/float.ll'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/float.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [16 x i8] c"%08x %08x %08x\0A\00", align 1
@.str.1 = private unnamed_addr constant [9 x i8] c"%d %08x\0A\00", align 1
@arm_lite_block_table_main = private global [1 x ptr] [ptr @main]
@movlite_inline_float_detect_tininess = private global i32 0, align 4
@movlite_inline_float_exception_flags = private global i32 0, align 4
@movlite_inline_float_rounding_mode = private global i32 0, align 4
@movlite_inline_countLeadingZeros32.countLeadingZerosHigh = private constant <{ [128 x i32], [128 x i32] }> <{ [128 x i32] [i32 8, i32 7, i32 6, i32 6, i32 5, i32 5, i32 5, i32 5, i32 4, i32 4, i32 4, i32 4, i32 4, i32 4, i32 4, i32 4, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1], [128 x i32] zeroinitializer }>, align 4
@movlite_inline_estimateSqrt32.sqrtOddAdjustments = private constant [16 x i16] [i16 4, i16 34, i16 93, i16 177, i16 285, i16 415, i16 566, i16 736, i16 924, i16 1128, i16 1349, i16 1585, i16 1835, i16 2098, i16 2374, i16 2663], align 2
@movlite_inline_estimateSqrt32.sqrtEvenAdjustments = private constant [16 x i16] [i16 2605, i16 2223, i16 1882, i16 1577, i16 1306, i16 1065, i16 854, i16 670, i16 512, i16 377, i16 265, i16 175, i16 104, i16 52, i16 18, i16 2], align 2

; Function Attrs: noinline nounwind optnone ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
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
  %20 = alloca i32, align 4
  %21 = alloca ptr, align 8
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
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
  %40 = alloca ptr, align 8
  %41 = alloca i32, align 4
  %42 = alloca i32, align 4
  %43 = alloca i32, align 4
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca i32, align 4
  %48 = alloca i32, align 4
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i32, align 4
  %55 = alloca i32, align 4
  %56 = alloca i32, align 4
  %57 = alloca i32, align 4
  %58 = alloca i32, align 4
  %59 = alloca i32, align 4
  %60 = alloca i32, align 4
  %61 = alloca i32, align 4
  %62 = alloca i32, align 4
  %63 = alloca ptr, align 8
  %64 = alloca i32, align 4
  %65 = alloca i32, align 4
  %66 = alloca i32, align 4
  %67 = alloca i32, align 4
  %68 = alloca i32, align 4
  %69 = alloca i32, align 4
  %70 = alloca i32, align 4
  %71 = alloca i32, align 4
  %72 = alloca i32, align 4
  %73 = alloca i32, align 4
  %74 = alloca i32, align 4
  %75 = alloca i32, align 4
  %76 = alloca i32, align 4
  %77 = alloca i32, align 4
  %78 = alloca i32, align 4
  %79 = alloca i32, align 4
  %80 = alloca i32, align 4
  %81 = alloca i32, align 4
  %82 = alloca i32, align 4
  %83 = alloca i32, align 4
  %84 = alloca i32, align 4
  %85 = alloca i32, align 4
  %86 = alloca i32, align 4
  %87 = alloca i32, align 4
  %88 = alloca i32, align 4
  %89 = alloca i32, align 4
  %90 = alloca i32, align 4
  %91 = alloca i32, align 4
  %92 = alloca i32, align 4
  %93 = alloca i32, align 4
  %94 = alloca i32, align 4
  %95 = alloca i32, align 4
  %96 = alloca i32, align 4
  %97 = alloca i32, align 4
  %98 = alloca i32, align 4
  %99 = alloca i32, align 4
  %100 = alloca i32, align 4
  %101 = alloca i32, align 4
  %102 = alloca i32, align 4
  %103 = alloca i32, align 4
  %104 = alloca i32, align 4
  %105 = alloca i32, align 4
  %106 = alloca i32, align 4
  %107 = alloca i32, align 4
  %108 = alloca i32, align 4
  %109 = alloca i32, align 4
  %110 = alloca i32, align 4
  %111 = alloca i32, align 4
  %112 = alloca i32, align 4
  %113 = alloca i32, align 4
  %114 = alloca i32, align 4
  %115 = alloca i32, align 4
  %116 = alloca i32, align 4
  %117 = alloca i32, align 4
  %118 = alloca i32, align 4
  %119 = alloca i32, align 4
  %120 = alloca i32, align 4
  %121 = alloca i32, align 4
  %122 = alloca i32, align 4
  %123 = alloca i32, align 4
  %124 = alloca i32, align 4
  %125 = alloca i32, align 4
  %126 = alloca ptr, align 8
  %127 = alloca i32, align 4
  %128 = alloca i32, align 4
  %129 = alloca i32, align 4
  %130 = alloca i32, align 4
  %131 = alloca i32, align 4
  %132 = alloca i32, align 4
  %133 = alloca i32, align 4
  %134 = alloca i32, align 4
  %135 = alloca i32, align 4
  %136 = alloca i32, align 4
  %137 = alloca i32, align 4
  %138 = alloca i32, align 4
  %139 = alloca i32, align 4
  %140 = alloca i32, align 4
  %141 = alloca i32, align 4
  %142 = alloca ptr, align 8
  %143 = alloca i32, align 4
  %144 = alloca i32, align 4
  %145 = alloca i32, align 4
  %146 = alloca i32, align 4
  %147 = alloca i32, align 4
  %148 = alloca i32, align 4
  %149 = alloca i32, align 4
  %150 = alloca i32, align 4
  %151 = alloca i32, align 4
  %152 = alloca ptr, align 8
  %153 = alloca i32, align 4
  %154 = alloca i32, align 4
  %155 = alloca i32, align 4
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
  %167 = alloca i32, align 4
  %168 = alloca i32, align 4
  %169 = alloca i32, align 4
  %170 = alloca i32, align 4
  %171 = alloca i32, align 4
  %172 = alloca i32, align 4
  %173 = alloca i32, align 4
  %174 = alloca i32, align 4
  %175 = alloca i32, align 4
  %176 = alloca i32, align 4
  %177 = alloca i32, align 4
  %178 = alloca i32, align 4
  %179 = alloca i32, align 4
  %180 = alloca i32, align 4
  %181 = alloca i32, align 4
  %182 = alloca i32, align 4
  %183 = alloca i32, align 4
  %184 = alloca i32, align 4
  %185 = alloca i32, align 4
  %186 = alloca i32, align 4
  %187 = alloca i32, align 4
  %188 = alloca i32, align 4
  %189 = alloca i32, align 4
  %190 = alloca i32, align 4
  %191 = alloca i32, align 4
  %192 = alloca i32, align 4
  %193 = alloca i32, align 4
  %194 = alloca i32, align 4
  %195 = alloca i32, align 4
  %196 = alloca i32, align 4
  %197 = alloca i32, align 4
  %198 = alloca i32, align 4
  %199 = alloca i32, align 4
  %200 = alloca i32, align 4
  %201 = alloca i32, align 4
  %202 = alloca i32, align 4
  %203 = alloca i32, align 4
  %204 = alloca i32, align 4
  %205 = alloca i32, align 4
  %206 = alloca i32, align 4
  %207 = alloca i32, align 4
  %208 = alloca i32, align 4
  %209 = alloca i32, align 4
  %210 = alloca i32, align 4
  %211 = alloca i32, align 4
  %212 = alloca i32, align 4
  %213 = alloca i32, align 4
  %214 = alloca i32, align 4
  %215 = alloca i32, align 4
  %216 = alloca i32, align 4
  %217 = alloca i32, align 4
  %218 = alloca i32, align 4
  %219 = alloca i32, align 4
  %220 = alloca i32, align 4
  %221 = alloca i32, align 4
  %222 = alloca i32, align 4
  %223 = alloca i32, align 4
  %224 = alloca i32, align 4
  %225 = alloca i32, align 4
  %226 = alloca ptr, align 8
  %227 = alloca i32, align 4
  %228 = alloca i32, align 4
  %229 = alloca i32, align 4
  %230 = alloca i32, align 4
  %231 = alloca i32, align 4
  %232 = alloca i32, align 4
  %233 = alloca i32, align 4
  %234 = alloca i32, align 4
  %235 = alloca i32, align 4
  %236 = alloca i32, align 4
  %237 = alloca i32, align 4
  %238 = alloca i32, align 4
  %239 = alloca i32, align 4
  %240 = alloca i32, align 4
  %241 = alloca i32, align 4
  %242 = alloca ptr, align 8
  %243 = alloca i32, align 4
  %244 = alloca i32, align 4
  %245 = alloca i32, align 4
  %246 = alloca i32, align 4
  %247 = alloca i32, align 4
  %248 = alloca i32, align 4
  %249 = alloca i32, align 4
  %250 = alloca i32, align 4
  %251 = alloca i32, align 4
  %252 = alloca ptr, align 8
  %253 = alloca i32, align 4
  %254 = alloca i32, align 4
  %255 = alloca i32, align 4
  %256 = alloca i32, align 4
  %257 = alloca i32, align 4
  %258 = alloca i32, align 4
  %259 = alloca i32, align 4
  %260 = alloca i32, align 4
  %261 = alloca i32, align 4
  %262 = alloca i32, align 4
  %263 = alloca i32, align 4
  %264 = alloca i32, align 4
  %265 = alloca i32, align 4
  %266 = alloca i32, align 4
  %267 = alloca i32, align 4
  %268 = alloca i32, align 4
  %269 = alloca i32, align 4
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
  %280 = alloca i32, align 4
  %281 = alloca i32, align 4
  %282 = alloca i32, align 4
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
  %294 = alloca i32, align 4
  %295 = alloca i32, align 4
  %296 = alloca i32, align 4
  %297 = alloca i32, align 4
  %298 = alloca i32, align 4
  %299 = alloca i32, align 4
  %300 = alloca ptr, align 8
  %301 = alloca i32, align 4
  %302 = alloca i32, align 4
  %303 = alloca i32, align 4
  %304 = alloca i32, align 4
  %305 = alloca i32, align 4
  %306 = alloca i32, align 4
  %307 = alloca i32, align 4
  %308 = alloca i32, align 4
  %309 = alloca i32, align 4
  %310 = alloca i32, align 4
  %311 = alloca i32, align 4
  %312 = alloca i32, align 4
  %313 = alloca i32, align 4
  %314 = alloca i32, align 4
  %315 = alloca i32, align 4
  %316 = alloca i32, align 4
  %317 = alloca i32, align 4
  %318 = alloca i32, align 4
  %319 = alloca ptr, align 8
  %320 = alloca i32, align 4
  %321 = alloca i32, align 4
  %322 = alloca i32, align 4
  %323 = alloca i32, align 4
  %324 = alloca i32, align 4
  %325 = alloca i32, align 4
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
  %340 = alloca i32, align 4
  %341 = alloca i32, align 4
  %342 = alloca ptr, align 8
  %343 = alloca i32, align 4
  %344 = alloca i32, align 4
  %345 = alloca i32, align 4
  %346 = alloca i32, align 4
  %347 = alloca i32, align 4
  %348 = alloca i32, align 4
  %349 = alloca i32, align 4
  %350 = alloca i32, align 4
  %351 = alloca i32, align 4
  %352 = alloca i32, align 4
  %353 = alloca i32, align 4
  %354 = alloca i32, align 4
  %355 = alloca i32, align 4
  %356 = alloca i32, align 4
  %357 = alloca i32, align 4
  %358 = alloca i32, align 4
  %359 = alloca i32, align 4
  %360 = alloca i32, align 4
  %361 = alloca i32, align 4
  %362 = alloca i32, align 4
  %363 = alloca i32, align 4
  %364 = alloca i32, align 4
  %365 = alloca i32, align 4
  %366 = alloca i32, align 4
  %367 = alloca i32, align 4
  %368 = alloca i32, align 4
  %369 = alloca i32, align 4
  %370 = alloca i32, align 4
  %371 = alloca i32, align 4
  %372 = alloca i32, align 4
  %373 = alloca i32, align 4
  %374 = alloca i32, align 4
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
  %385 = alloca i32, align 4
  %386 = alloca i32, align 4
  %387 = alloca i32, align 4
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
  %399 = alloca i32, align 4
  %400 = alloca i32, align 4
  %401 = alloca i32, align 4
  %402 = alloca i32, align 4
  %403 = alloca i32, align 4
  %404 = alloca i32, align 4
  %405 = alloca i32, align 4
  %406 = alloca i32, align 4
  %407 = alloca i32, align 4
  %408 = alloca i32, align 4
  %409 = alloca i32, align 4
  %410 = alloca i32, align 4
  %411 = alloca i32, align 4
  %412 = alloca i32, align 4
  %413 = alloca i32, align 4
  %414 = alloca i32, align 4
  %415 = alloca i32, align 4
  %416 = alloca i32, align 4
  %417 = alloca ptr, align 8
  %418 = alloca ptr, align 8
  %419 = alloca i32, align 4
  %420 = alloca i32, align 4
  %421 = alloca i32, align 4
  %422 = alloca i32, align 4
  %423 = alloca i32, align 4
  %424 = alloca i32, align 4
  %425 = alloca i32, align 4
  %426 = alloca ptr, align 8
  %427 = alloca ptr, align 8
  %428 = alloca i32, align 4
  %429 = alloca i32, align 4
  %430 = alloca i32, align 4
  %431 = alloca ptr, align 8
  %432 = alloca ptr, align 8
  %433 = alloca i16, align 2
  %434 = alloca i16, align 2
  %435 = alloca i16, align 2
  %436 = alloca i16, align 2
  %437 = alloca i32, align 4
  %438 = alloca i32, align 4
  %439 = alloca i32, align 4
  %440 = alloca i32, align 4
  %441 = alloca i32, align 4
  %442 = alloca i32, align 4
  %443 = alloca i32, align 4
  %444 = alloca i32, align 4
  %445 = alloca i32, align 4
  %446 = alloca i32, align 4
  %447 = alloca ptr, align 8
  %448 = alloca i32, align 4
  %449 = alloca i32, align 4
  %450 = alloca i32, align 4
  %451 = alloca i32, align 4
  %452 = alloca i32, align 4
  %453 = alloca i32, align 4
  %454 = alloca i32, align 4
  %455 = alloca i32, align 4
  %456 = alloca i32, align 4
  %457 = alloca i32, align 4
  %458 = alloca i32, align 4
  %459 = alloca i32, align 4
  %460 = alloca i32, align 4
  %461 = alloca i32, align 4
  %462 = alloca i32, align 4
  %463 = alloca i32, align 4
  %464 = alloca i32, align 4
  %465 = alloca i32, align 4
  %466 = alloca i32, align 4
  %467 = alloca i32, align 4
  %468 = alloca i32, align 4
  %469 = alloca i32, align 4
  %470 = alloca i32, align 4
  %471 = alloca i32, align 4
  %472 = alloca i32, align 4
  %473 = alloca i32, align 4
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
  %495 = alloca i32, align 4
  %496 = alloca i32, align 4
  %497 = alloca i32, align 4
  %498 = alloca i32, align 4
  %499 = alloca i32, align 4
  %500 = alloca i32, align 4
  %501 = alloca i32, align 4
  %502 = alloca i32, align 4
  %503 = alloca i32, align 4
  %504 = alloca i32, align 4
  %505 = alloca i32, align 4
  %506 = alloca i32, align 4
  %507 = alloca i32, align 4
  %508 = alloca i32, align 4
  %509 = alloca i32, align 4
  %510 = alloca i32, align 4
  %511 = alloca i32, align 4
  %512 = alloca i32, align 4
  %513 = alloca i32, align 4
  %514 = alloca i32, align 4
  %515 = alloca i32, align 4
  %516 = alloca i32, align 4
  %517 = alloca i32, align 4
  %518 = alloca i32, align 4
  %519 = alloca i32, align 4
  %520 = alloca i32, align 4
  %521 = alloca i32, align 4
  %522 = alloca i32, align 4
  %523 = alloca i32, align 4
  %524 = alloca i32, align 4
  %525 = alloca i32, align 4
  %526 = alloca i32, align 4
  %527 = alloca i32, align 4
  %528 = alloca i32, align 4
  %529 = alloca i32, align 4
  %530 = alloca i32, align 4
  %531 = alloca i32, align 4
  %532 = alloca ptr, align 8
  %533 = alloca ptr, align 8
  %534 = alloca i32, align 4
  %535 = alloca i32, align 4
  %536 = alloca i32, align 4
  %537 = alloca i32, align 4
  %538 = alloca i32, align 4
  %539 = alloca i32, align 4
  %540 = alloca i32, align 4
  %541 = alloca ptr, align 8
  %542 = alloca ptr, align 8
  %543 = alloca i32, align 4
  %544 = alloca i32, align 4
  %545 = alloca i32, align 4
  %546 = alloca ptr, align 8
  %547 = alloca ptr, align 8
  %548 = alloca i16, align 2
  %549 = alloca i16, align 2
  %550 = alloca i16, align 2
  %551 = alloca i16, align 2
  %552 = alloca i32, align 4
  %553 = alloca i32, align 4
  %554 = alloca i32, align 4
  %555 = alloca i32, align 4
  %556 = alloca i32, align 4
  %557 = alloca i32, align 4
  %558 = alloca i32, align 4
  %559 = alloca i32, align 4
  %560 = alloca ptr, align 8
  %561 = alloca ptr, align 8
  %562 = alloca i32, align 4
  %563 = alloca i32, align 4
  %564 = alloca i32, align 4
  %565 = alloca i32, align 4
  %566 = alloca ptr, align 8
  %567 = alloca ptr, align 8
  %568 = alloca i32, align 4
  %569 = alloca i32, align 4
  %570 = alloca i32, align 4
  %571 = alloca i32, align 4
  %572 = alloca i32, align 4
  %573 = alloca i32, align 4
  %574 = alloca i32, align 4
  %575 = alloca i32, align 4
  %576 = alloca i32, align 4
  %577 = alloca i32, align 4
  %578 = alloca i32, align 4
  %579 = alloca i32, align 4
  %580 = alloca i32, align 4
  %581 = alloca i32, align 4
  %582 = alloca ptr, align 8
  %583 = alloca ptr, align 8
  %584 = alloca i16, align 2
  %585 = alloca i16, align 2
  %586 = alloca i16, align 2
  %587 = alloca i16, align 2
  %588 = alloca i32, align 4
  %589 = alloca i32, align 4
  %590 = alloca i32, align 4
  %591 = alloca i32, align 4
  %592 = alloca i32, align 4
  %593 = alloca i32, align 4
  %594 = alloca i32, align 4
  %595 = alloca i32, align 4
  %596 = alloca ptr, align 8
  %597 = alloca ptr, align 8
  %598 = alloca i32, align 4
  %599 = alloca i32, align 4
  %600 = alloca i32, align 4
  %601 = alloca i32, align 4
  %602 = alloca ptr, align 8
  %603 = alloca ptr, align 8
  %604 = alloca i32, align 4
  %605 = alloca i32, align 4
  %606 = alloca i32, align 4
  %607 = alloca i32, align 4
  %608 = alloca i32, align 4
  %609 = alloca i32, align 4
  %610 = alloca i32, align 4
  %611 = alloca ptr, align 8
  %612 = alloca i32, align 4
  %613 = alloca i32, align 4
  %614 = alloca i32, align 4
  %615 = alloca i32, align 4
  %616 = alloca i32, align 4
  %617 = alloca i32, align 4
  %618 = alloca i32, align 4
  %619 = alloca i32, align 4
  %620 = alloca i32, align 4
  %621 = alloca i32, align 4
  %622 = alloca i32, align 4
  %623 = alloca i32, align 4
  %624 = alloca i32, align 4
  %625 = alloca i32, align 4
  %626 = alloca i32, align 4
  %627 = alloca i32, align 4
  %628 = alloca i32, align 4
  %629 = alloca i32, align 4
  %630 = alloca i32, align 4
  %631 = alloca i32, align 4
  %632 = alloca i32, align 4
  %633 = alloca i32, align 4
  %634 = alloca i32, align 4
  %635 = alloca i32, align 4
  %636 = alloca i32, align 4
  %637 = alloca i32, align 4
  %638 = alloca i32, align 4
  %639 = alloca i32, align 4
  %640 = alloca i32, align 4
  %641 = alloca i32, align 4
  %642 = alloca i32, align 4
  %643 = alloca i32, align 4
  %644 = alloca i32, align 4
  %645 = alloca i32, align 4
  %646 = alloca i32, align 4
  %647 = alloca i32, align 4
  %648 = alloca i32, align 4
  %649 = alloca i32, align 4
  %650 = alloca i32, align 4
  %651 = alloca i32, align 4
  %652 = alloca i32, align 4
  %653 = alloca i32, align 4
  %654 = alloca i32, align 4
  %655 = alloca i32, align 4
  %656 = alloca i32, align 4
  %657 = alloca i32, align 4
  %658 = alloca i32, align 4
  %659 = alloca i32, align 4
  %660 = alloca i32, align 4
  %661 = alloca i32, align 4
  %662 = alloca i32, align 4
  %663 = alloca i32, align 4
  %664 = alloca ptr, align 8
  %665 = alloca i32, align 4
  %666 = alloca i32, align 4
  %667 = alloca i32, align 4
  %668 = alloca i32, align 4
  %669 = alloca i32, align 4
  %670 = alloca i32, align 4
  %671 = alloca i32, align 4
  %672 = alloca i32, align 4
  %673 = alloca i32, align 4
  %674 = alloca i32, align 4
  %675 = alloca i32, align 4
  %676 = alloca i32, align 4
  %677 = alloca i32, align 4
  %678 = alloca i32, align 4
  %679 = alloca i32, align 4
  %680 = alloca i32, align 4
  %681 = alloca i32, align 4
  %682 = alloca i32, align 4
  %683 = alloca i32, align 4
  %684 = alloca i32, align 4
  %685 = alloca i32, align 4
  %686 = alloca i32, align 4
  %687 = alloca float, align 4
  %688 = alloca float, align 4
  %689 = alloca float, align 4
  %690 = alloca i32, align 4
  store i32 0, ptr %686, align 4
  store float 1.000000e+01, ptr %687, align 4
  store float 3.000000e+00, ptr %688, align 4
  %691 = load float, ptr %687, align 4
  %692 = load float, ptr %688, align 4
  %693 = bitcast float %691 to i32
  %694 = bitcast float %692 to i32
  store i32 %693, ptr %183, align 4
  store i32 %694, ptr %184, align 4
  %695 = load i32, ptr %183, align 4
  store i32 %695, ptr %1, align 4
  %696 = load i32, ptr %1, align 4
  %697 = lshr i32 %696, 31
  store i32 %697, ptr %185, align 4
  %698 = load i32, ptr %184, align 4
  store i32 %698, ptr %2, align 4
  %699 = load i32, ptr %2, align 4
  %700 = lshr i32 %699, 31
  store i32 %700, ptr %186, align 4
  %701 = load i32, ptr %185, align 4
  %702 = load i32, ptr %186, align 4
  %703 = icmp eq i32 %701, %702
  br i1 %703, label %704, label %1362

704:                                              ; preds = %0
  %705 = load i32, ptr %183, align 4
  %706 = load i32, ptr %184, align 4
  %707 = load i32, ptr %185, align 4
  store i32 %705, ptr %79, align 4
  store i32 %706, ptr %80, align 4
  store i32 %707, ptr %81, align 4
  %708 = load i32, ptr %79, align 4
  store i32 %708, ptr %3, align 4
  %709 = load i32, ptr %3, align 4
  %710 = and i32 %709, 8388607
  store i32 %710, ptr %85, align 4
  %711 = load i32, ptr %79, align 4
  store i32 %711, ptr %4, align 4
  %712 = load i32, ptr %4, align 4
  %713 = lshr i32 %712, 23
  %714 = and i32 %713, 255
  store i32 %714, ptr %82, align 4
  %715 = load i32, ptr %80, align 4
  store i32 %715, ptr %5, align 4
  %716 = load i32, ptr %5, align 4
  %717 = and i32 %716, 8388607
  store i32 %717, ptr %86, align 4
  %718 = load i32, ptr %80, align 4
  store i32 %718, ptr %6, align 4
  %719 = load i32, ptr %6, align 4
  %720 = lshr i32 %719, 23
  %721 = and i32 %720, 255
  store i32 %721, ptr %83, align 4
  %722 = load i32, ptr %82, align 4
  %723 = load i32, ptr %83, align 4
  %724 = sub nsw i32 %722, %723
  store i32 %724, ptr %88, align 4
  %725 = load i32, ptr %85, align 4
  %726 = shl i32 %725, 6
  store i32 %726, ptr %85, align 4
  %727 = load i32, ptr %86, align 4
  %728 = shl i32 %727, 6
  store i32 %728, ptr %86, align 4
  %729 = load i32, ptr %88, align 4
  %730 = icmp slt i32 0, %729
  br i1 %730, label %731, label %884

731:                                              ; preds = %704
  %732 = load i32, ptr %82, align 4
  %733 = icmp eq i32 %732, 255
  br i1 %733, label %734, label %845

734:                                              ; preds = %731
  %735 = load i32, ptr %85, align 4
  %736 = icmp ne i32 %735, 0
  br i1 %736, label %737, label %843

737:                                              ; preds = %734
  %738 = load i32, ptr %79, align 4
  %739 = load i32, ptr %80, align 4
  store i32 %738, ptr %13, align 4
  store i32 %739, ptr %14, align 4
  %740 = load i32, ptr %13, align 4
  store i32 %740, ptr %7, align 4
  %741 = load i32, ptr %7, align 4
  %742 = shl i32 %741, 1
  %743 = icmp ult i32 -16777216, %742
  %744 = zext i1 %743 to i32
  store i32 %744, ptr %15, align 4
  %745 = load i32, ptr %13, align 4
  store i32 %745, ptr %8, align 4
  %746 = load i32, ptr %8, align 4
  %747 = lshr i32 %746, 22
  %748 = and i32 %747, 511
  %749 = icmp eq i32 %748, 510
  br i1 %749, label %750, label %float32_is_signaling_nan.exit77

750:                                              ; preds = %737
  %751 = load i32, ptr %8, align 4
  %752 = and i32 %751, 4194303
  %753 = icmp ne i32 %752, 0
  br label %float32_is_signaling_nan.exit77

float32_is_signaling_nan.exit77:                  ; preds = %737, %750
  %754 = phi i1 [ false, %737 ], [ %753, %750 ]
  %755 = zext i1 %754 to i32
  store i32 %755, ptr %16, align 4
  %756 = load i32, ptr %14, align 4
  store i32 %756, ptr %9, align 4
  %757 = load i32, ptr %9, align 4
  %758 = shl i32 %757, 1
  %759 = icmp ult i32 -16777216, %758
  %760 = zext i1 %759 to i32
  store i32 %760, ptr %17, align 4
  %761 = load i32, ptr %14, align 4
  store i32 %761, ptr %10, align 4
  %762 = load i32, ptr %10, align 4
  %763 = lshr i32 %762, 22
  %764 = and i32 %763, 511
  %765 = icmp eq i32 %764, 510
  br i1 %765, label %766, label %float32_is_signaling_nan.exit76

766:                                              ; preds = %float32_is_signaling_nan.exit77
  %767 = load i32, ptr %10, align 4
  %768 = and i32 %767, 4194303
  %769 = icmp ne i32 %768, 0
  br label %float32_is_signaling_nan.exit76

float32_is_signaling_nan.exit76:                  ; preds = %float32_is_signaling_nan.exit77, %766
  %770 = phi i1 [ false, %float32_is_signaling_nan.exit77 ], [ %769, %766 ]
  %771 = zext i1 %770 to i32
  store i32 %771, ptr %18, align 4
  %772 = load i32, ptr %13, align 4
  %773 = or i32 %772, 4194304
  store i32 %773, ptr %13, align 4
  %774 = load i32, ptr %14, align 4
  %775 = or i32 %774, 4194304
  store i32 %775, ptr %14, align 4
  %776 = load i32, ptr %16, align 4
  %777 = load i32, ptr %18, align 4
  %778 = or i32 %776, %777
  %779 = icmp ne i32 %778, 0
  br i1 %779, label %780, label %784

780:                                              ; preds = %float32_is_signaling_nan.exit76
  store i32 16, ptr %11, align 4
  %781 = load i32, ptr %11, align 4
  %782 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %783 = or i32 %782, %781
  store i32 %783, ptr @movlite_inline_float_exception_flags, align 4
  br label %784

784:                                              ; preds = %780, %float32_is_signaling_nan.exit76
  %785 = load i32, ptr %16, align 4
  %786 = icmp ne i32 %785, 0
  br i1 %786, label %787, label %800

787:                                              ; preds = %784
  %788 = load i32, ptr %18, align 4
  %789 = icmp ne i32 %788, 0
  br i1 %789, label %790, label %791

790:                                              ; preds = %787
  br label %814

791:                                              ; preds = %787
  %792 = load i32, ptr %17, align 4
  %793 = icmp ne i32 %792, 0
  br i1 %793, label %794, label %796

794:                                              ; preds = %791
  %795 = load i32, ptr %14, align 4
  br label %798

796:                                              ; preds = %791
  %797 = load i32, ptr %13, align 4
  br label %798

798:                                              ; preds = %796, %794
  %799 = phi i32 [ %795, %794 ], [ %797, %796 ]
  store i32 %799, ptr %12, align 4
  br label %propagateFloat32NaN.exit75

800:                                              ; preds = %784
  %801 = load i32, ptr %15, align 4
  %802 = icmp ne i32 %801, 0
  br i1 %802, label %803, label %840

803:                                              ; preds = %800
  %804 = load i32, ptr %18, align 4
  %805 = load i32, ptr %17, align 4
  %806 = icmp ne i32 %805, 0
  %807 = xor i1 %806, true
  %808 = zext i1 %807 to i32
  %809 = or i32 %804, %808
  %810 = icmp ne i32 %809, 0
  br i1 %810, label %811, label %813

811:                                              ; preds = %803
  %812 = load i32, ptr %13, align 4
  store i32 %812, ptr %12, align 4
  br label %propagateFloat32NaN.exit75

813:                                              ; preds = %803
  br label %814

814:                                              ; preds = %813, %790
  %815 = load i32, ptr %13, align 4
  %816 = shl i32 %815, 1
  %817 = load i32, ptr %14, align 4
  %818 = shl i32 %817, 1
  %819 = icmp ult i32 %816, %818
  br i1 %819, label %820, label %822

820:                                              ; preds = %814
  %821 = load i32, ptr %14, align 4
  store i32 %821, ptr %12, align 4
  br label %propagateFloat32NaN.exit75

822:                                              ; preds = %814
  %823 = load i32, ptr %14, align 4
  %824 = shl i32 %823, 1
  %825 = load i32, ptr %13, align 4
  %826 = shl i32 %825, 1
  %827 = icmp ult i32 %824, %826
  br i1 %827, label %828, label %830

828:                                              ; preds = %822
  %829 = load i32, ptr %13, align 4
  store i32 %829, ptr %12, align 4
  br label %propagateFloat32NaN.exit75

830:                                              ; preds = %822
  %831 = load i32, ptr %13, align 4
  %832 = load i32, ptr %14, align 4
  %833 = icmp ult i32 %831, %832
  br i1 %833, label %834, label %836

834:                                              ; preds = %830
  %835 = load i32, ptr %13, align 4
  br label %838

836:                                              ; preds = %830
  %837 = load i32, ptr %14, align 4
  br label %838

838:                                              ; preds = %836, %834
  %839 = phi i32 [ %835, %834 ], [ %837, %836 ]
  store i32 %839, ptr %12, align 4
  br label %propagateFloat32NaN.exit75

840:                                              ; preds = %800
  %841 = load i32, ptr %14, align 4
  store i32 %841, ptr %12, align 4
  br label %propagateFloat32NaN.exit75

propagateFloat32NaN.exit75:                       ; preds = %798, %811, %820, %828, %838, %840
  %842 = load i32, ptr %12, align 4
  store i32 %842, ptr %78, align 4
  br label %addFloat32Sigs.exit64

843:                                              ; preds = %734
  %844 = load i32, ptr %79, align 4
  store i32 %844, ptr %78, align 4
  br label %addFloat32Sigs.exit64

845:                                              ; preds = %731
  %846 = load i32, ptr %83, align 4
  %847 = icmp eq i32 %846, 0
  br i1 %847, label %848, label %851

848:                                              ; preds = %845
  %849 = load i32, ptr %88, align 4
  %850 = add nsw i32 %849, -1
  store i32 %850, ptr %88, align 4
  br label %854

851:                                              ; preds = %845
  %852 = load i32, ptr %86, align 4
  %853 = or i32 %852, 536870912
  store i32 %853, ptr %86, align 4
  br label %854

854:                                              ; preds = %851, %848
  %855 = load i32, ptr %86, align 4
  %856 = load i32, ptr %88, align 4
  store i32 %855, ptr %19, align 4
  store i32 %856, ptr %20, align 4
  store ptr %86, ptr %21, align 8
  %857 = load i32, ptr %20, align 4
  %858 = icmp eq i32 %857, 0
  br i1 %858, label %859, label %861

859:                                              ; preds = %854
  %860 = load i32, ptr %19, align 4
  store i32 %860, ptr %22, align 4
  br label %shift32RightJamming.exit74

861:                                              ; preds = %854
  %862 = load i32, ptr %20, align 4
  %863 = icmp slt i32 %862, 32
  br i1 %863, label %864, label %876

864:                                              ; preds = %861
  %865 = load i32, ptr %19, align 4
  %866 = load i32, ptr %20, align 4
  %867 = lshr i32 %865, %866
  %868 = load i32, ptr %19, align 4
  %869 = load i32, ptr %20, align 4
  %870 = sub nsw i32 0, %869
  %871 = and i32 %870, 31
  %872 = shl i32 %868, %871
  %873 = icmp ne i32 %872, 0
  %874 = zext i1 %873 to i32
  %875 = or i32 %867, %874
  store i32 %875, ptr %22, align 4
  br label %880

876:                                              ; preds = %861
  %877 = load i32, ptr %19, align 4
  %878 = icmp ne i32 %877, 0
  %879 = zext i1 %878 to i32
  store i32 %879, ptr %22, align 4
  br label %880

880:                                              ; preds = %876, %864
  br label %shift32RightJamming.exit74

shift32RightJamming.exit74:                       ; preds = %859, %880
  %881 = load i32, ptr %22, align 4
  %882 = load ptr, ptr %21, align 8
  store i32 %881, ptr %882, align 4
  %883 = load i32, ptr %82, align 4
  store i32 %883, ptr %84, align 4
  br label %1186

884:                                              ; preds = %704
  %885 = load i32, ptr %88, align 4
  %886 = icmp slt i32 %885, 0
  br i1 %886, label %887, label %1048

887:                                              ; preds = %884
  %888 = load i32, ptr %83, align 4
  %889 = icmp eq i32 %888, 255
  br i1 %889, label %890, label %1008

890:                                              ; preds = %887
  %891 = load i32, ptr %86, align 4
  %892 = icmp ne i32 %891, 0
  br i1 %892, label %893, label %999

893:                                              ; preds = %890
  %894 = load i32, ptr %79, align 4
  %895 = load i32, ptr %80, align 4
  store i32 %894, ptr %29, align 4
  store i32 %895, ptr %30, align 4
  %896 = load i32, ptr %29, align 4
  store i32 %896, ptr %23, align 4
  %897 = load i32, ptr %23, align 4
  %898 = shl i32 %897, 1
  %899 = icmp ult i32 -16777216, %898
  %900 = zext i1 %899 to i32
  store i32 %900, ptr %31, align 4
  %901 = load i32, ptr %29, align 4
  store i32 %901, ptr %24, align 4
  %902 = load i32, ptr %24, align 4
  %903 = lshr i32 %902, 22
  %904 = and i32 %903, 511
  %905 = icmp eq i32 %904, 510
  br i1 %905, label %906, label %float32_is_signaling_nan.exit73

906:                                              ; preds = %893
  %907 = load i32, ptr %24, align 4
  %908 = and i32 %907, 4194303
  %909 = icmp ne i32 %908, 0
  br label %float32_is_signaling_nan.exit73

float32_is_signaling_nan.exit73:                  ; preds = %893, %906
  %910 = phi i1 [ false, %893 ], [ %909, %906 ]
  %911 = zext i1 %910 to i32
  store i32 %911, ptr %32, align 4
  %912 = load i32, ptr %30, align 4
  store i32 %912, ptr %25, align 4
  %913 = load i32, ptr %25, align 4
  %914 = shl i32 %913, 1
  %915 = icmp ult i32 -16777216, %914
  %916 = zext i1 %915 to i32
  store i32 %916, ptr %33, align 4
  %917 = load i32, ptr %30, align 4
  store i32 %917, ptr %26, align 4
  %918 = load i32, ptr %26, align 4
  %919 = lshr i32 %918, 22
  %920 = and i32 %919, 511
  %921 = icmp eq i32 %920, 510
  br i1 %921, label %922, label %float32_is_signaling_nan.exit72

922:                                              ; preds = %float32_is_signaling_nan.exit73
  %923 = load i32, ptr %26, align 4
  %924 = and i32 %923, 4194303
  %925 = icmp ne i32 %924, 0
  br label %float32_is_signaling_nan.exit72

float32_is_signaling_nan.exit72:                  ; preds = %float32_is_signaling_nan.exit73, %922
  %926 = phi i1 [ false, %float32_is_signaling_nan.exit73 ], [ %925, %922 ]
  %927 = zext i1 %926 to i32
  store i32 %927, ptr %34, align 4
  %928 = load i32, ptr %29, align 4
  %929 = or i32 %928, 4194304
  store i32 %929, ptr %29, align 4
  %930 = load i32, ptr %30, align 4
  %931 = or i32 %930, 4194304
  store i32 %931, ptr %30, align 4
  %932 = load i32, ptr %32, align 4
  %933 = load i32, ptr %34, align 4
  %934 = or i32 %932, %933
  %935 = icmp ne i32 %934, 0
  br i1 %935, label %936, label %940

936:                                              ; preds = %float32_is_signaling_nan.exit72
  store i32 16, ptr %27, align 4
  %937 = load i32, ptr %27, align 4
  %938 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %939 = or i32 %938, %937
  store i32 %939, ptr @movlite_inline_float_exception_flags, align 4
  br label %940

940:                                              ; preds = %936, %float32_is_signaling_nan.exit72
  %941 = load i32, ptr %32, align 4
  %942 = icmp ne i32 %941, 0
  br i1 %942, label %943, label %956

943:                                              ; preds = %940
  %944 = load i32, ptr %34, align 4
  %945 = icmp ne i32 %944, 0
  br i1 %945, label %946, label %947

946:                                              ; preds = %943
  br label %970

947:                                              ; preds = %943
  %948 = load i32, ptr %33, align 4
  %949 = icmp ne i32 %948, 0
  br i1 %949, label %950, label %952

950:                                              ; preds = %947
  %951 = load i32, ptr %30, align 4
  br label %954

952:                                              ; preds = %947
  %953 = load i32, ptr %29, align 4
  br label %954

954:                                              ; preds = %952, %950
  %955 = phi i32 [ %951, %950 ], [ %953, %952 ]
  store i32 %955, ptr %28, align 4
  br label %propagateFloat32NaN.exit71

956:                                              ; preds = %940
  %957 = load i32, ptr %31, align 4
  %958 = icmp ne i32 %957, 0
  br i1 %958, label %959, label %996

959:                                              ; preds = %956
  %960 = load i32, ptr %34, align 4
  %961 = load i32, ptr %33, align 4
  %962 = icmp ne i32 %961, 0
  %963 = xor i1 %962, true
  %964 = zext i1 %963 to i32
  %965 = or i32 %960, %964
  %966 = icmp ne i32 %965, 0
  br i1 %966, label %967, label %969

967:                                              ; preds = %959
  %968 = load i32, ptr %29, align 4
  store i32 %968, ptr %28, align 4
  br label %propagateFloat32NaN.exit71

969:                                              ; preds = %959
  br label %970

970:                                              ; preds = %969, %946
  %971 = load i32, ptr %29, align 4
  %972 = shl i32 %971, 1
  %973 = load i32, ptr %30, align 4
  %974 = shl i32 %973, 1
  %975 = icmp ult i32 %972, %974
  br i1 %975, label %976, label %978

976:                                              ; preds = %970
  %977 = load i32, ptr %30, align 4
  store i32 %977, ptr %28, align 4
  br label %propagateFloat32NaN.exit71

978:                                              ; preds = %970
  %979 = load i32, ptr %30, align 4
  %980 = shl i32 %979, 1
  %981 = load i32, ptr %29, align 4
  %982 = shl i32 %981, 1
  %983 = icmp ult i32 %980, %982
  br i1 %983, label %984, label %986

984:                                              ; preds = %978
  %985 = load i32, ptr %29, align 4
  store i32 %985, ptr %28, align 4
  br label %propagateFloat32NaN.exit71

986:                                              ; preds = %978
  %987 = load i32, ptr %29, align 4
  %988 = load i32, ptr %30, align 4
  %989 = icmp ult i32 %987, %988
  br i1 %989, label %990, label %992

990:                                              ; preds = %986
  %991 = load i32, ptr %29, align 4
  br label %994

992:                                              ; preds = %986
  %993 = load i32, ptr %30, align 4
  br label %994

994:                                              ; preds = %992, %990
  %995 = phi i32 [ %991, %990 ], [ %993, %992 ]
  store i32 %995, ptr %28, align 4
  br label %propagateFloat32NaN.exit71

996:                                              ; preds = %956
  %997 = load i32, ptr %30, align 4
  store i32 %997, ptr %28, align 4
  br label %propagateFloat32NaN.exit71

propagateFloat32NaN.exit71:                       ; preds = %954, %967, %976, %984, %994, %996
  %998 = load i32, ptr %28, align 4
  store i32 %998, ptr %78, align 4
  br label %addFloat32Sigs.exit64

999:                                              ; preds = %890
  %1000 = load i32, ptr %81, align 4
  store i32 %1000, ptr %35, align 4
  store i32 255, ptr %36, align 4
  store i32 0, ptr %37, align 4
  %1001 = load i32, ptr %35, align 4
  %1002 = shl i32 %1001, 31
  %1003 = load i32, ptr %36, align 4
  %1004 = shl i32 %1003, 23
  %1005 = add i32 %1002, %1004
  %1006 = load i32, ptr %37, align 4
  %1007 = add i32 %1005, %1006
  store i32 %1007, ptr %78, align 4
  br label %addFloat32Sigs.exit64

1008:                                             ; preds = %887
  %1009 = load i32, ptr %82, align 4
  %1010 = icmp eq i32 %1009, 0
  br i1 %1010, label %1011, label %1014

1011:                                             ; preds = %1008
  %1012 = load i32, ptr %88, align 4
  %1013 = add nsw i32 %1012, 1
  store i32 %1013, ptr %88, align 4
  br label %1017

1014:                                             ; preds = %1008
  %1015 = load i32, ptr %85, align 4
  %1016 = or i32 %1015, 536870912
  store i32 %1016, ptr %85, align 4
  br label %1017

1017:                                             ; preds = %1014, %1011
  %1018 = load i32, ptr %85, align 4
  %1019 = load i32, ptr %88, align 4
  %1020 = sub nsw i32 0, %1019
  store i32 %1018, ptr %38, align 4
  store i32 %1020, ptr %39, align 4
  store ptr %85, ptr %40, align 8
  %1021 = load i32, ptr %39, align 4
  %1022 = icmp eq i32 %1021, 0
  br i1 %1022, label %1023, label %1025

1023:                                             ; preds = %1017
  %1024 = load i32, ptr %38, align 4
  store i32 %1024, ptr %41, align 4
  br label %shift32RightJamming.exit70

1025:                                             ; preds = %1017
  %1026 = load i32, ptr %39, align 4
  %1027 = icmp slt i32 %1026, 32
  br i1 %1027, label %1028, label %1040

1028:                                             ; preds = %1025
  %1029 = load i32, ptr %38, align 4
  %1030 = load i32, ptr %39, align 4
  %1031 = lshr i32 %1029, %1030
  %1032 = load i32, ptr %38, align 4
  %1033 = load i32, ptr %39, align 4
  %1034 = sub nsw i32 0, %1033
  %1035 = and i32 %1034, 31
  %1036 = shl i32 %1032, %1035
  %1037 = icmp ne i32 %1036, 0
  %1038 = zext i1 %1037 to i32
  %1039 = or i32 %1031, %1038
  store i32 %1039, ptr %41, align 4
  br label %1044

1040:                                             ; preds = %1025
  %1041 = load i32, ptr %38, align 4
  %1042 = icmp ne i32 %1041, 0
  %1043 = zext i1 %1042 to i32
  store i32 %1043, ptr %41, align 4
  br label %1044

1044:                                             ; preds = %1040, %1028
  br label %shift32RightJamming.exit70

shift32RightJamming.exit70:                       ; preds = %1023, %1044
  %1045 = load i32, ptr %41, align 4
  %1046 = load ptr, ptr %40, align 8
  store i32 %1045, ptr %1046, align 4
  %1047 = load i32, ptr %83, align 4
  store i32 %1047, ptr %84, align 4
  br label %1186

1048:                                             ; preds = %884
  %1049 = load i32, ptr %82, align 4
  %1050 = icmp eq i32 %1049, 255
  br i1 %1050, label %1051, label %1164

1051:                                             ; preds = %1048
  %1052 = load i32, ptr %85, align 4
  %1053 = load i32, ptr %86, align 4
  %1054 = or i32 %1052, %1053
  %1055 = icmp ne i32 %1054, 0
  br i1 %1055, label %1056, label %1162

1056:                                             ; preds = %1051
  %1057 = load i32, ptr %79, align 4
  %1058 = load i32, ptr %80, align 4
  store i32 %1057, ptr %48, align 4
  store i32 %1058, ptr %49, align 4
  %1059 = load i32, ptr %48, align 4
  store i32 %1059, ptr %42, align 4
  %1060 = load i32, ptr %42, align 4
  %1061 = shl i32 %1060, 1
  %1062 = icmp ult i32 -16777216, %1061
  %1063 = zext i1 %1062 to i32
  store i32 %1063, ptr %50, align 4
  %1064 = load i32, ptr %48, align 4
  store i32 %1064, ptr %43, align 4
  %1065 = load i32, ptr %43, align 4
  %1066 = lshr i32 %1065, 22
  %1067 = and i32 %1066, 511
  %1068 = icmp eq i32 %1067, 510
  br i1 %1068, label %1069, label %float32_is_signaling_nan.exit69

1069:                                             ; preds = %1056
  %1070 = load i32, ptr %43, align 4
  %1071 = and i32 %1070, 4194303
  %1072 = icmp ne i32 %1071, 0
  br label %float32_is_signaling_nan.exit69

float32_is_signaling_nan.exit69:                  ; preds = %1056, %1069
  %1073 = phi i1 [ false, %1056 ], [ %1072, %1069 ]
  %1074 = zext i1 %1073 to i32
  store i32 %1074, ptr %51, align 4
  %1075 = load i32, ptr %49, align 4
  store i32 %1075, ptr %44, align 4
  %1076 = load i32, ptr %44, align 4
  %1077 = shl i32 %1076, 1
  %1078 = icmp ult i32 -16777216, %1077
  %1079 = zext i1 %1078 to i32
  store i32 %1079, ptr %52, align 4
  %1080 = load i32, ptr %49, align 4
  store i32 %1080, ptr %45, align 4
  %1081 = load i32, ptr %45, align 4
  %1082 = lshr i32 %1081, 22
  %1083 = and i32 %1082, 511
  %1084 = icmp eq i32 %1083, 510
  br i1 %1084, label %1085, label %float32_is_signaling_nan.exit68

1085:                                             ; preds = %float32_is_signaling_nan.exit69
  %1086 = load i32, ptr %45, align 4
  %1087 = and i32 %1086, 4194303
  %1088 = icmp ne i32 %1087, 0
  br label %float32_is_signaling_nan.exit68

float32_is_signaling_nan.exit68:                  ; preds = %float32_is_signaling_nan.exit69, %1085
  %1089 = phi i1 [ false, %float32_is_signaling_nan.exit69 ], [ %1088, %1085 ]
  %1090 = zext i1 %1089 to i32
  store i32 %1090, ptr %53, align 4
  %1091 = load i32, ptr %48, align 4
  %1092 = or i32 %1091, 4194304
  store i32 %1092, ptr %48, align 4
  %1093 = load i32, ptr %49, align 4
  %1094 = or i32 %1093, 4194304
  store i32 %1094, ptr %49, align 4
  %1095 = load i32, ptr %51, align 4
  %1096 = load i32, ptr %53, align 4
  %1097 = or i32 %1095, %1096
  %1098 = icmp ne i32 %1097, 0
  br i1 %1098, label %1099, label %1103

1099:                                             ; preds = %float32_is_signaling_nan.exit68
  store i32 16, ptr %46, align 4
  %1100 = load i32, ptr %46, align 4
  %1101 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1102 = or i32 %1101, %1100
  store i32 %1102, ptr @movlite_inline_float_exception_flags, align 4
  br label %1103

1103:                                             ; preds = %1099, %float32_is_signaling_nan.exit68
  %1104 = load i32, ptr %51, align 4
  %1105 = icmp ne i32 %1104, 0
  br i1 %1105, label %1106, label %1119

1106:                                             ; preds = %1103
  %1107 = load i32, ptr %53, align 4
  %1108 = icmp ne i32 %1107, 0
  br i1 %1108, label %1109, label %1110

1109:                                             ; preds = %1106
  br label %1133

1110:                                             ; preds = %1106
  %1111 = load i32, ptr %52, align 4
  %1112 = icmp ne i32 %1111, 0
  br i1 %1112, label %1113, label %1115

1113:                                             ; preds = %1110
  %1114 = load i32, ptr %49, align 4
  br label %1117

1115:                                             ; preds = %1110
  %1116 = load i32, ptr %48, align 4
  br label %1117

1117:                                             ; preds = %1115, %1113
  %1118 = phi i32 [ %1114, %1113 ], [ %1116, %1115 ]
  store i32 %1118, ptr %47, align 4
  br label %propagateFloat32NaN.exit67

1119:                                             ; preds = %1103
  %1120 = load i32, ptr %50, align 4
  %1121 = icmp ne i32 %1120, 0
  br i1 %1121, label %1122, label %1159

1122:                                             ; preds = %1119
  %1123 = load i32, ptr %53, align 4
  %1124 = load i32, ptr %52, align 4
  %1125 = icmp ne i32 %1124, 0
  %1126 = xor i1 %1125, true
  %1127 = zext i1 %1126 to i32
  %1128 = or i32 %1123, %1127
  %1129 = icmp ne i32 %1128, 0
  br i1 %1129, label %1130, label %1132

1130:                                             ; preds = %1122
  %1131 = load i32, ptr %48, align 4
  store i32 %1131, ptr %47, align 4
  br label %propagateFloat32NaN.exit67

1132:                                             ; preds = %1122
  br label %1133

1133:                                             ; preds = %1132, %1109
  %1134 = load i32, ptr %48, align 4
  %1135 = shl i32 %1134, 1
  %1136 = load i32, ptr %49, align 4
  %1137 = shl i32 %1136, 1
  %1138 = icmp ult i32 %1135, %1137
  br i1 %1138, label %1139, label %1141

1139:                                             ; preds = %1133
  %1140 = load i32, ptr %49, align 4
  store i32 %1140, ptr %47, align 4
  br label %propagateFloat32NaN.exit67

1141:                                             ; preds = %1133
  %1142 = load i32, ptr %49, align 4
  %1143 = shl i32 %1142, 1
  %1144 = load i32, ptr %48, align 4
  %1145 = shl i32 %1144, 1
  %1146 = icmp ult i32 %1143, %1145
  br i1 %1146, label %1147, label %1149

1147:                                             ; preds = %1141
  %1148 = load i32, ptr %48, align 4
  store i32 %1148, ptr %47, align 4
  br label %propagateFloat32NaN.exit67

1149:                                             ; preds = %1141
  %1150 = load i32, ptr %48, align 4
  %1151 = load i32, ptr %49, align 4
  %1152 = icmp ult i32 %1150, %1151
  br i1 %1152, label %1153, label %1155

1153:                                             ; preds = %1149
  %1154 = load i32, ptr %48, align 4
  br label %1157

1155:                                             ; preds = %1149
  %1156 = load i32, ptr %49, align 4
  br label %1157

1157:                                             ; preds = %1155, %1153
  %1158 = phi i32 [ %1154, %1153 ], [ %1156, %1155 ]
  store i32 %1158, ptr %47, align 4
  br label %propagateFloat32NaN.exit67

1159:                                             ; preds = %1119
  %1160 = load i32, ptr %49, align 4
  store i32 %1160, ptr %47, align 4
  br label %propagateFloat32NaN.exit67

propagateFloat32NaN.exit67:                       ; preds = %1117, %1130, %1139, %1147, %1157, %1159
  %1161 = load i32, ptr %47, align 4
  store i32 %1161, ptr %78, align 4
  br label %addFloat32Sigs.exit64

1162:                                             ; preds = %1051
  %1163 = load i32, ptr %79, align 4
  store i32 %1163, ptr %78, align 4
  br label %addFloat32Sigs.exit64

1164:                                             ; preds = %1048
  %1165 = load i32, ptr %82, align 4
  %1166 = icmp eq i32 %1165, 0
  br i1 %1166, label %1167, label %1180

1167:                                             ; preds = %1164
  %1168 = load i32, ptr %81, align 4
  %1169 = load i32, ptr %85, align 4
  %1170 = load i32, ptr %86, align 4
  %1171 = add i32 %1169, %1170
  %1172 = lshr i32 %1171, 6
  store i32 %1168, ptr %54, align 4
  store i32 0, ptr %55, align 4
  store i32 %1172, ptr %56, align 4
  %1173 = load i32, ptr %54, align 4
  %1174 = shl i32 %1173, 31
  %1175 = load i32, ptr %55, align 4
  %1176 = shl i32 %1175, 23
  %1177 = add i32 %1174, %1176
  %1178 = load i32, ptr %56, align 4
  %1179 = add i32 %1177, %1178
  store i32 %1179, ptr %78, align 4
  br label %addFloat32Sigs.exit64

1180:                                             ; preds = %1164
  %1181 = load i32, ptr %85, align 4
  %1182 = add i32 1073741824, %1181
  %1183 = load i32, ptr %86, align 4
  %1184 = add i32 %1182, %1183
  store i32 %1184, ptr %87, align 4
  %1185 = load i32, ptr %82, align 4
  store i32 %1185, ptr %84, align 4
  br label %1204

1186:                                             ; preds = %shift32RightJamming.exit70, %shift32RightJamming.exit74
  %1187 = load i32, ptr %85, align 4
  %1188 = or i32 %1187, 536870912
  store i32 %1188, ptr %85, align 4
  %1189 = load i32, ptr %85, align 4
  %1190 = load i32, ptr %86, align 4
  %1191 = add i32 %1189, %1190
  %1192 = shl i32 %1191, 1
  store i32 %1192, ptr %87, align 4
  %1193 = load i32, ptr %84, align 4
  %1194 = add nsw i32 %1193, -1
  store i32 %1194, ptr %84, align 4
  %1195 = load i32, ptr %87, align 4
  %1196 = icmp slt i32 %1195, 0
  br i1 %1196, label %1197, label %1203

1197:                                             ; preds = %1186
  %1198 = load i32, ptr %85, align 4
  %1199 = load i32, ptr %86, align 4
  %1200 = add i32 %1198, %1199
  store i32 %1200, ptr %87, align 4
  %1201 = load i32, ptr %84, align 4
  %1202 = add nsw i32 %1201, 1
  store i32 %1202, ptr %84, align 4
  br label %1203

1203:                                             ; preds = %1197, %1186
  br label %1204

1204:                                             ; preds = %1203, %1180
  %1205 = load i32, ptr %81, align 4
  %1206 = load i32, ptr %84, align 4
  %1207 = load i32, ptr %87, align 4
  store i32 %1205, ptr %70, align 4
  store i32 %1206, ptr %71, align 4
  store i32 %1207, ptr %72, align 4
  %1208 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %1208, ptr %73, align 4
  %1209 = load i32, ptr %73, align 4
  %1210 = icmp eq i32 %1209, 0
  %1211 = zext i1 %1210 to i32
  store i32 %1211, ptr %74, align 4
  store i32 64, ptr %75, align 4
  %1212 = load i32, ptr %74, align 4
  %1213 = icmp ne i32 %1212, 0
  br i1 %1213, label %1233, label %1214

1214:                                             ; preds = %1204
  %1215 = load i32, ptr %73, align 4
  %1216 = icmp eq i32 %1215, 1
  br i1 %1216, label %1217, label %1218

1217:                                             ; preds = %1214
  store i32 0, ptr %75, align 4
  br label %1232

1218:                                             ; preds = %1214
  store i32 127, ptr %75, align 4
  %1219 = load i32, ptr %70, align 4
  %1220 = icmp ne i32 %1219, 0
  br i1 %1220, label %1221, label %1226

1221:                                             ; preds = %1218
  %1222 = load i32, ptr %73, align 4
  %1223 = icmp eq i32 %1222, 3
  br i1 %1223, label %1224, label %1225

1224:                                             ; preds = %1221
  store i32 0, ptr %75, align 4
  br label %1225

1225:                                             ; preds = %1224, %1221
  br label %1231

1226:                                             ; preds = %1218
  %1227 = load i32, ptr %73, align 4
  %1228 = icmp eq i32 %1227, 2
  br i1 %1228, label %1229, label %1230

1229:                                             ; preds = %1226
  store i32 0, ptr %75, align 4
  br label %1230

1230:                                             ; preds = %1229, %1226
  br label %1231

1231:                                             ; preds = %1230, %1225
  br label %1232

1232:                                             ; preds = %1231, %1217
  br label %1233

1233:                                             ; preds = %1232, %1204
  %1234 = load i32, ptr %72, align 4
  %1235 = and i32 %1234, 127
  store i32 %1235, ptr %76, align 4
  %1236 = load i32, ptr %71, align 4
  %1237 = trunc i32 %1236 to i16
  %1238 = zext i16 %1237 to i32
  %1239 = icmp sle i32 253, %1238
  br i1 %1239, label %1240, label %1326

1240:                                             ; preds = %1233
  %1241 = load i32, ptr %71, align 4
  %1242 = icmp slt i32 253, %1241
  br i1 %1242, label %1251, label %1243

1243:                                             ; preds = %1240
  %1244 = load i32, ptr %71, align 4
  %1245 = icmp eq i32 %1244, 253
  br i1 %1245, label %1246, label %1267

1246:                                             ; preds = %1243
  %1247 = load i32, ptr %72, align 4
  %1248 = load i32, ptr %75, align 4
  %1249 = add i32 %1247, %1248
  %1250 = icmp slt i32 %1249, 0
  br i1 %1250, label %1251, label %1267

1251:                                             ; preds = %1246, %1240
  store i32 5, ptr %57, align 4
  %1252 = load i32, ptr %57, align 4
  %1253 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1254 = or i32 %1253, %1252
  store i32 %1254, ptr @movlite_inline_float_exception_flags, align 4
  %1255 = load i32, ptr %70, align 4
  store i32 %1255, ptr %58, align 4
  store i32 255, ptr %59, align 4
  store i32 0, ptr %60, align 4
  %1256 = load i32, ptr %58, align 4
  %1257 = shl i32 %1256, 31
  %1258 = load i32, ptr %59, align 4
  %1259 = shl i32 %1258, 23
  %1260 = add i32 %1257, %1259
  %1261 = load i32, ptr %60, align 4
  %1262 = add i32 %1260, %1261
  %1263 = load i32, ptr %75, align 4
  %1264 = icmp eq i32 %1263, 0
  %1265 = zext i1 %1264 to i32
  %1266 = sub i32 %1262, %1265
  store i32 %1266, ptr %69, align 4
  br label %roundAndPackFloat32.exit65

1267:                                             ; preds = %1246, %1243
  %1268 = load i32, ptr %71, align 4
  %1269 = icmp slt i32 %1268, 0
  br i1 %1269, label %1270, label %1325

1270:                                             ; preds = %1267
  %1271 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %1272 = icmp eq i32 %1271, 1
  br i1 %1272, label %1281, label %1273

1273:                                             ; preds = %1270
  %1274 = load i32, ptr %71, align 4
  %1275 = icmp slt i32 %1274, -1
  br i1 %1275, label %1281, label %1276

1276:                                             ; preds = %1273
  %1277 = load i32, ptr %72, align 4
  %1278 = load i32, ptr %75, align 4
  %1279 = add i32 %1277, %1278
  %1280 = icmp ult i32 %1279, -2147483648
  br label %1281

1281:                                             ; preds = %1276, %1273, %1270
  %1282 = phi i1 [ true, %1273 ], [ true, %1270 ], [ %1280, %1276 ]
  %1283 = zext i1 %1282 to i32
  store i32 %1283, ptr %77, align 4
  %1284 = load i32, ptr %72, align 4
  %1285 = load i32, ptr %71, align 4
  %1286 = sub nsw i32 0, %1285
  store i32 %1284, ptr %61, align 4
  store i32 %1286, ptr %62, align 4
  store ptr %72, ptr %63, align 8
  %1287 = load i32, ptr %62, align 4
  %1288 = icmp eq i32 %1287, 0
  br i1 %1288, label %1289, label %1291

1289:                                             ; preds = %1281
  %1290 = load i32, ptr %61, align 4
  store i32 %1290, ptr %64, align 4
  br label %shift32RightJamming.exit66

1291:                                             ; preds = %1281
  %1292 = load i32, ptr %62, align 4
  %1293 = icmp slt i32 %1292, 32
  br i1 %1293, label %1294, label %1306

1294:                                             ; preds = %1291
  %1295 = load i32, ptr %61, align 4
  %1296 = load i32, ptr %62, align 4
  %1297 = lshr i32 %1295, %1296
  %1298 = load i32, ptr %61, align 4
  %1299 = load i32, ptr %62, align 4
  %1300 = sub nsw i32 0, %1299
  %1301 = and i32 %1300, 31
  %1302 = shl i32 %1298, %1301
  %1303 = icmp ne i32 %1302, 0
  %1304 = zext i1 %1303 to i32
  %1305 = or i32 %1297, %1304
  store i32 %1305, ptr %64, align 4
  br label %1310

1306:                                             ; preds = %1291
  %1307 = load i32, ptr %61, align 4
  %1308 = icmp ne i32 %1307, 0
  %1309 = zext i1 %1308 to i32
  store i32 %1309, ptr %64, align 4
  br label %1310

1310:                                             ; preds = %1306, %1294
  br label %shift32RightJamming.exit66

shift32RightJamming.exit66:                       ; preds = %1289, %1310
  %1311 = load i32, ptr %64, align 4
  %1312 = load ptr, ptr %63, align 8
  store i32 %1311, ptr %1312, align 4
  store i32 0, ptr %71, align 4
  %1313 = load i32, ptr %72, align 4
  %1314 = and i32 %1313, 127
  store i32 %1314, ptr %76, align 4
  %1315 = load i32, ptr %77, align 4
  %1316 = icmp ne i32 %1315, 0
  br i1 %1316, label %1317, label %1324

1317:                                             ; preds = %shift32RightJamming.exit66
  %1318 = load i32, ptr %76, align 4
  %1319 = icmp ne i32 %1318, 0
  br i1 %1319, label %1320, label %1324

1320:                                             ; preds = %1317
  store i32 2, ptr %65, align 4
  %1321 = load i32, ptr %65, align 4
  %1322 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1323 = or i32 %1322, %1321
  store i32 %1323, ptr @movlite_inline_float_exception_flags, align 4
  br label %1324

1324:                                             ; preds = %1320, %1317, %shift32RightJamming.exit66
  br label %1325

1325:                                             ; preds = %1324, %1267
  br label %1326

1326:                                             ; preds = %1325, %1233
  %1327 = load i32, ptr %76, align 4
  %1328 = icmp ne i32 %1327, 0
  br i1 %1328, label %1329, label %1332

1329:                                             ; preds = %1326
  %1330 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1331 = or i32 %1330, 1
  store i32 %1331, ptr @movlite_inline_float_exception_flags, align 4
  br label %1332

1332:                                             ; preds = %1329, %1326
  %1333 = load i32, ptr %72, align 4
  %1334 = load i32, ptr %75, align 4
  %1335 = add i32 %1333, %1334
  %1336 = lshr i32 %1335, 7
  store i32 %1336, ptr %72, align 4
  %1337 = load i32, ptr %76, align 4
  %1338 = xor i32 %1337, 64
  %1339 = icmp eq i32 %1338, 0
  %1340 = zext i1 %1339 to i32
  %1341 = load i32, ptr %74, align 4
  %1342 = and i32 %1340, %1341
  %1343 = xor i32 %1342, -1
  %1344 = load i32, ptr %72, align 4
  %1345 = and i32 %1344, %1343
  store i32 %1345, ptr %72, align 4
  %1346 = load i32, ptr %72, align 4
  %1347 = icmp eq i32 %1346, 0
  br i1 %1347, label %1348, label %1349

1348:                                             ; preds = %1332
  store i32 0, ptr %71, align 4
  br label %1349

1349:                                             ; preds = %1348, %1332
  %1350 = load i32, ptr %70, align 4
  %1351 = load i32, ptr %71, align 4
  %1352 = load i32, ptr %72, align 4
  store i32 %1350, ptr %66, align 4
  store i32 %1351, ptr %67, align 4
  store i32 %1352, ptr %68, align 4
  %1353 = load i32, ptr %66, align 4
  %1354 = shl i32 %1353, 31
  %1355 = load i32, ptr %67, align 4
  %1356 = shl i32 %1355, 23
  %1357 = add i32 %1354, %1356
  %1358 = load i32, ptr %68, align 4
  %1359 = add i32 %1357, %1358
  store i32 %1359, ptr %69, align 4
  br label %roundAndPackFloat32.exit65

roundAndPackFloat32.exit65:                       ; preds = %1251, %1349
  %1360 = load i32, ptr %69, align 4
  store i32 %1360, ptr %78, align 4
  br label %addFloat32Sigs.exit64

addFloat32Sigs.exit64:                            ; preds = %propagateFloat32NaN.exit75, %843, %propagateFloat32NaN.exit71, %999, %propagateFloat32NaN.exit67, %1162, %1167, %roundAndPackFloat32.exit65
  %1361 = load i32, ptr %78, align 4
  store i32 %1361, ptr %182, align 4
  br label %float32_add.exit

1362:                                             ; preds = %0
  %1363 = load i32, ptr %183, align 4
  %1364 = load i32, ptr %184, align 4
  %1365 = load i32, ptr %185, align 4
  store i32 %1363, ptr %172, align 4
  store i32 %1364, ptr %173, align 4
  store i32 %1365, ptr %174, align 4
  %1366 = load i32, ptr %172, align 4
  store i32 %1366, ptr %89, align 4
  %1367 = load i32, ptr %89, align 4
  %1368 = and i32 %1367, 8388607
  store i32 %1368, ptr %178, align 4
  %1369 = load i32, ptr %172, align 4
  store i32 %1369, ptr %90, align 4
  %1370 = load i32, ptr %90, align 4
  %1371 = lshr i32 %1370, 23
  %1372 = and i32 %1371, 255
  store i32 %1372, ptr %175, align 4
  %1373 = load i32, ptr %173, align 4
  store i32 %1373, ptr %91, align 4
  %1374 = load i32, ptr %91, align 4
  %1375 = and i32 %1374, 8388607
  store i32 %1375, ptr %179, align 4
  %1376 = load i32, ptr %173, align 4
  store i32 %1376, ptr %92, align 4
  %1377 = load i32, ptr %92, align 4
  %1378 = lshr i32 %1377, 23
  %1379 = and i32 %1378, 255
  store i32 %1379, ptr %176, align 4
  %1380 = load i32, ptr %175, align 4
  %1381 = load i32, ptr %176, align 4
  %1382 = sub nsw i32 %1380, %1381
  store i32 %1382, ptr %181, align 4
  %1383 = load i32, ptr %178, align 4
  %1384 = shl i32 %1383, 7
  store i32 %1384, ptr %178, align 4
  %1385 = load i32, ptr %179, align 4
  %1386 = shl i32 %1385, 7
  store i32 %1386, ptr %179, align 4
  %1387 = load i32, ptr %181, align 4
  %1388 = icmp slt i32 0, %1387
  br i1 %1388, label %1389, label %1392

1389:                                             ; preds = %1362
  %1390 = load i32, ptr %175, align 4
  %1391 = icmp eq i32 %1390, 255
  br i1 %1391, label %1708, label %1819

1392:                                             ; preds = %1362
  %1393 = load i32, ptr %181, align 4
  %1394 = icmp slt i32 %1393, 0
  br i1 %1394, label %1395, label %1398

1395:                                             ; preds = %1392
  %1396 = load i32, ptr %176, align 4
  %1397 = icmp eq i32 %1396, 255
  br i1 %1397, label %1541, label %1660

1398:                                             ; preds = %1392
  %1399 = load i32, ptr %175, align 4
  %1400 = icmp eq i32 %1399, 255
  br i1 %1400, label %1401, label %1516

1401:                                             ; preds = %1398
  %1402 = load i32, ptr %178, align 4
  %1403 = load i32, ptr %179, align 4
  %1404 = or i32 %1402, %1403
  %1405 = icmp ne i32 %1404, 0
  br i1 %1405, label %1406, label %1512

1406:                                             ; preds = %1401
  %1407 = load i32, ptr %172, align 4
  %1408 = load i32, ptr %173, align 4
  store i32 %1407, ptr %99, align 4
  store i32 %1408, ptr %100, align 4
  %1409 = load i32, ptr %99, align 4
  store i32 %1409, ptr %93, align 4
  %1410 = load i32, ptr %93, align 4
  %1411 = shl i32 %1410, 1
  %1412 = icmp ult i32 -16777216, %1411
  %1413 = zext i1 %1412 to i32
  store i32 %1413, ptr %101, align 4
  %1414 = load i32, ptr %99, align 4
  store i32 %1414, ptr %94, align 4
  %1415 = load i32, ptr %94, align 4
  %1416 = lshr i32 %1415, 22
  %1417 = and i32 %1416, 511
  %1418 = icmp eq i32 %1417, 510
  br i1 %1418, label %1419, label %float32_is_signaling_nan.exit63

1419:                                             ; preds = %1406
  %1420 = load i32, ptr %94, align 4
  %1421 = and i32 %1420, 4194303
  %1422 = icmp ne i32 %1421, 0
  br label %float32_is_signaling_nan.exit63

float32_is_signaling_nan.exit63:                  ; preds = %1406, %1419
  %1423 = phi i1 [ false, %1406 ], [ %1422, %1419 ]
  %1424 = zext i1 %1423 to i32
  store i32 %1424, ptr %102, align 4
  %1425 = load i32, ptr %100, align 4
  store i32 %1425, ptr %95, align 4
  %1426 = load i32, ptr %95, align 4
  %1427 = shl i32 %1426, 1
  %1428 = icmp ult i32 -16777216, %1427
  %1429 = zext i1 %1428 to i32
  store i32 %1429, ptr %103, align 4
  %1430 = load i32, ptr %100, align 4
  store i32 %1430, ptr %96, align 4
  %1431 = load i32, ptr %96, align 4
  %1432 = lshr i32 %1431, 22
  %1433 = and i32 %1432, 511
  %1434 = icmp eq i32 %1433, 510
  br i1 %1434, label %1435, label %float32_is_signaling_nan.exit62

1435:                                             ; preds = %float32_is_signaling_nan.exit63
  %1436 = load i32, ptr %96, align 4
  %1437 = and i32 %1436, 4194303
  %1438 = icmp ne i32 %1437, 0
  br label %float32_is_signaling_nan.exit62

float32_is_signaling_nan.exit62:                  ; preds = %float32_is_signaling_nan.exit63, %1435
  %1439 = phi i1 [ false, %float32_is_signaling_nan.exit63 ], [ %1438, %1435 ]
  %1440 = zext i1 %1439 to i32
  store i32 %1440, ptr %104, align 4
  %1441 = load i32, ptr %99, align 4
  %1442 = or i32 %1441, 4194304
  store i32 %1442, ptr %99, align 4
  %1443 = load i32, ptr %100, align 4
  %1444 = or i32 %1443, 4194304
  store i32 %1444, ptr %100, align 4
  %1445 = load i32, ptr %102, align 4
  %1446 = load i32, ptr %104, align 4
  %1447 = or i32 %1445, %1446
  %1448 = icmp ne i32 %1447, 0
  br i1 %1448, label %1449, label %1453

1449:                                             ; preds = %float32_is_signaling_nan.exit62
  store i32 16, ptr %97, align 4
  %1450 = load i32, ptr %97, align 4
  %1451 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1452 = or i32 %1451, %1450
  store i32 %1452, ptr @movlite_inline_float_exception_flags, align 4
  br label %1453

1453:                                             ; preds = %1449, %float32_is_signaling_nan.exit62
  %1454 = load i32, ptr %102, align 4
  %1455 = icmp ne i32 %1454, 0
  br i1 %1455, label %1456, label %1469

1456:                                             ; preds = %1453
  %1457 = load i32, ptr %104, align 4
  %1458 = icmp ne i32 %1457, 0
  br i1 %1458, label %1459, label %1460

1459:                                             ; preds = %1456
  br label %1483

1460:                                             ; preds = %1456
  %1461 = load i32, ptr %103, align 4
  %1462 = icmp ne i32 %1461, 0
  br i1 %1462, label %1463, label %1465

1463:                                             ; preds = %1460
  %1464 = load i32, ptr %100, align 4
  br label %1467

1465:                                             ; preds = %1460
  %1466 = load i32, ptr %99, align 4
  br label %1467

1467:                                             ; preds = %1465, %1463
  %1468 = phi i32 [ %1464, %1463 ], [ %1466, %1465 ]
  store i32 %1468, ptr %98, align 4
  br label %propagateFloat32NaN.exit61

1469:                                             ; preds = %1453
  %1470 = load i32, ptr %101, align 4
  %1471 = icmp ne i32 %1470, 0
  br i1 %1471, label %1472, label %1509

1472:                                             ; preds = %1469
  %1473 = load i32, ptr %104, align 4
  %1474 = load i32, ptr %103, align 4
  %1475 = icmp ne i32 %1474, 0
  %1476 = xor i1 %1475, true
  %1477 = zext i1 %1476 to i32
  %1478 = or i32 %1473, %1477
  %1479 = icmp ne i32 %1478, 0
  br i1 %1479, label %1480, label %1482

1480:                                             ; preds = %1472
  %1481 = load i32, ptr %99, align 4
  store i32 %1481, ptr %98, align 4
  br label %propagateFloat32NaN.exit61

1482:                                             ; preds = %1472
  br label %1483

1483:                                             ; preds = %1482, %1459
  %1484 = load i32, ptr %99, align 4
  %1485 = shl i32 %1484, 1
  %1486 = load i32, ptr %100, align 4
  %1487 = shl i32 %1486, 1
  %1488 = icmp ult i32 %1485, %1487
  br i1 %1488, label %1489, label %1491

1489:                                             ; preds = %1483
  %1490 = load i32, ptr %100, align 4
  store i32 %1490, ptr %98, align 4
  br label %propagateFloat32NaN.exit61

1491:                                             ; preds = %1483
  %1492 = load i32, ptr %100, align 4
  %1493 = shl i32 %1492, 1
  %1494 = load i32, ptr %99, align 4
  %1495 = shl i32 %1494, 1
  %1496 = icmp ult i32 %1493, %1495
  br i1 %1496, label %1497, label %1499

1497:                                             ; preds = %1491
  %1498 = load i32, ptr %99, align 4
  store i32 %1498, ptr %98, align 4
  br label %propagateFloat32NaN.exit61

1499:                                             ; preds = %1491
  %1500 = load i32, ptr %99, align 4
  %1501 = load i32, ptr %100, align 4
  %1502 = icmp ult i32 %1500, %1501
  br i1 %1502, label %1503, label %1505

1503:                                             ; preds = %1499
  %1504 = load i32, ptr %99, align 4
  br label %1507

1505:                                             ; preds = %1499
  %1506 = load i32, ptr %100, align 4
  br label %1507

1507:                                             ; preds = %1505, %1503
  %1508 = phi i32 [ %1504, %1503 ], [ %1506, %1505 ]
  store i32 %1508, ptr %98, align 4
  br label %propagateFloat32NaN.exit61

1509:                                             ; preds = %1469
  %1510 = load i32, ptr %100, align 4
  store i32 %1510, ptr %98, align 4
  br label %propagateFloat32NaN.exit61

propagateFloat32NaN.exit61:                       ; preds = %1467, %1480, %1489, %1497, %1507, %1509
  %1511 = load i32, ptr %98, align 4
  store i32 %1511, ptr %171, align 4
  br label %subFloat32Sigs.exit49

1512:                                             ; preds = %1401
  store i32 16, ptr %105, align 4
  %1513 = load i32, ptr %105, align 4
  %1514 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1515 = or i32 %1514, %1513
  store i32 %1515, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %171, align 4
  br label %subFloat32Sigs.exit49

1516:                                             ; preds = %1398
  %1517 = load i32, ptr %175, align 4
  %1518 = icmp eq i32 %1517, 0
  br i1 %1518, label %1519, label %1520

1519:                                             ; preds = %1516
  store i32 1, ptr %175, align 4
  store i32 1, ptr %176, align 4
  br label %1520

1520:                                             ; preds = %1519, %1516
  %1521 = load i32, ptr %179, align 4
  %1522 = load i32, ptr %178, align 4
  %1523 = icmp ult i32 %1521, %1522
  br i1 %1523, label %1524, label %1525

1524:                                             ; preds = %1520
  br label %1859

1525:                                             ; preds = %1520
  %1526 = load i32, ptr %178, align 4
  %1527 = load i32, ptr %179, align 4
  %1528 = icmp ult i32 %1526, %1527
  br i1 %1528, label %1529, label %1530

1529:                                             ; preds = %1525
  br label %1701

1530:                                             ; preds = %1525
  %1531 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  %1532 = icmp eq i32 %1531, 2
  %1533 = zext i1 %1532 to i32
  store i32 %1533, ptr %106, align 4
  store i32 0, ptr %107, align 4
  store i32 0, ptr %108, align 4
  %1534 = load i32, ptr %106, align 4
  %1535 = shl i32 %1534, 31
  %1536 = load i32, ptr %107, align 4
  %1537 = shl i32 %1536, 23
  %1538 = add i32 %1535, %1537
  %1539 = load i32, ptr %108, align 4
  %1540 = add i32 %1538, %1539
  store i32 %1540, ptr %171, align 4
  br label %subFloat32Sigs.exit49

1541:                                             ; preds = %1395
  %1542 = load i32, ptr %179, align 4
  %1543 = icmp ne i32 %1542, 0
  br i1 %1543, label %1544, label %1650

1544:                                             ; preds = %1541
  %1545 = load i32, ptr %172, align 4
  %1546 = load i32, ptr %173, align 4
  store i32 %1545, ptr %115, align 4
  store i32 %1546, ptr %116, align 4
  %1547 = load i32, ptr %115, align 4
  store i32 %1547, ptr %109, align 4
  %1548 = load i32, ptr %109, align 4
  %1549 = shl i32 %1548, 1
  %1550 = icmp ult i32 -16777216, %1549
  %1551 = zext i1 %1550 to i32
  store i32 %1551, ptr %117, align 4
  %1552 = load i32, ptr %115, align 4
  store i32 %1552, ptr %110, align 4
  %1553 = load i32, ptr %110, align 4
  %1554 = lshr i32 %1553, 22
  %1555 = and i32 %1554, 511
  %1556 = icmp eq i32 %1555, 510
  br i1 %1556, label %1557, label %float32_is_signaling_nan.exit60

1557:                                             ; preds = %1544
  %1558 = load i32, ptr %110, align 4
  %1559 = and i32 %1558, 4194303
  %1560 = icmp ne i32 %1559, 0
  br label %float32_is_signaling_nan.exit60

float32_is_signaling_nan.exit60:                  ; preds = %1544, %1557
  %1561 = phi i1 [ false, %1544 ], [ %1560, %1557 ]
  %1562 = zext i1 %1561 to i32
  store i32 %1562, ptr %118, align 4
  %1563 = load i32, ptr %116, align 4
  store i32 %1563, ptr %111, align 4
  %1564 = load i32, ptr %111, align 4
  %1565 = shl i32 %1564, 1
  %1566 = icmp ult i32 -16777216, %1565
  %1567 = zext i1 %1566 to i32
  store i32 %1567, ptr %119, align 4
  %1568 = load i32, ptr %116, align 4
  store i32 %1568, ptr %112, align 4
  %1569 = load i32, ptr %112, align 4
  %1570 = lshr i32 %1569, 22
  %1571 = and i32 %1570, 511
  %1572 = icmp eq i32 %1571, 510
  br i1 %1572, label %1573, label %float32_is_signaling_nan.exit59

1573:                                             ; preds = %float32_is_signaling_nan.exit60
  %1574 = load i32, ptr %112, align 4
  %1575 = and i32 %1574, 4194303
  %1576 = icmp ne i32 %1575, 0
  br label %float32_is_signaling_nan.exit59

float32_is_signaling_nan.exit59:                  ; preds = %float32_is_signaling_nan.exit60, %1573
  %1577 = phi i1 [ false, %float32_is_signaling_nan.exit60 ], [ %1576, %1573 ]
  %1578 = zext i1 %1577 to i32
  store i32 %1578, ptr %120, align 4
  %1579 = load i32, ptr %115, align 4
  %1580 = or i32 %1579, 4194304
  store i32 %1580, ptr %115, align 4
  %1581 = load i32, ptr %116, align 4
  %1582 = or i32 %1581, 4194304
  store i32 %1582, ptr %116, align 4
  %1583 = load i32, ptr %118, align 4
  %1584 = load i32, ptr %120, align 4
  %1585 = or i32 %1583, %1584
  %1586 = icmp ne i32 %1585, 0
  br i1 %1586, label %1587, label %1591

1587:                                             ; preds = %float32_is_signaling_nan.exit59
  store i32 16, ptr %113, align 4
  %1588 = load i32, ptr %113, align 4
  %1589 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1590 = or i32 %1589, %1588
  store i32 %1590, ptr @movlite_inline_float_exception_flags, align 4
  br label %1591

1591:                                             ; preds = %1587, %float32_is_signaling_nan.exit59
  %1592 = load i32, ptr %118, align 4
  %1593 = icmp ne i32 %1592, 0
  br i1 %1593, label %1594, label %1607

1594:                                             ; preds = %1591
  %1595 = load i32, ptr %120, align 4
  %1596 = icmp ne i32 %1595, 0
  br i1 %1596, label %1597, label %1598

1597:                                             ; preds = %1594
  br label %1621

1598:                                             ; preds = %1594
  %1599 = load i32, ptr %119, align 4
  %1600 = icmp ne i32 %1599, 0
  br i1 %1600, label %1601, label %1603

1601:                                             ; preds = %1598
  %1602 = load i32, ptr %116, align 4
  br label %1605

1603:                                             ; preds = %1598
  %1604 = load i32, ptr %115, align 4
  br label %1605

1605:                                             ; preds = %1603, %1601
  %1606 = phi i32 [ %1602, %1601 ], [ %1604, %1603 ]
  store i32 %1606, ptr %114, align 4
  br label %propagateFloat32NaN.exit58

1607:                                             ; preds = %1591
  %1608 = load i32, ptr %117, align 4
  %1609 = icmp ne i32 %1608, 0
  br i1 %1609, label %1610, label %1647

1610:                                             ; preds = %1607
  %1611 = load i32, ptr %120, align 4
  %1612 = load i32, ptr %119, align 4
  %1613 = icmp ne i32 %1612, 0
  %1614 = xor i1 %1613, true
  %1615 = zext i1 %1614 to i32
  %1616 = or i32 %1611, %1615
  %1617 = icmp ne i32 %1616, 0
  br i1 %1617, label %1618, label %1620

1618:                                             ; preds = %1610
  %1619 = load i32, ptr %115, align 4
  store i32 %1619, ptr %114, align 4
  br label %propagateFloat32NaN.exit58

1620:                                             ; preds = %1610
  br label %1621

1621:                                             ; preds = %1620, %1597
  %1622 = load i32, ptr %115, align 4
  %1623 = shl i32 %1622, 1
  %1624 = load i32, ptr %116, align 4
  %1625 = shl i32 %1624, 1
  %1626 = icmp ult i32 %1623, %1625
  br i1 %1626, label %1627, label %1629

1627:                                             ; preds = %1621
  %1628 = load i32, ptr %116, align 4
  store i32 %1628, ptr %114, align 4
  br label %propagateFloat32NaN.exit58

1629:                                             ; preds = %1621
  %1630 = load i32, ptr %116, align 4
  %1631 = shl i32 %1630, 1
  %1632 = load i32, ptr %115, align 4
  %1633 = shl i32 %1632, 1
  %1634 = icmp ult i32 %1631, %1633
  br i1 %1634, label %1635, label %1637

1635:                                             ; preds = %1629
  %1636 = load i32, ptr %115, align 4
  store i32 %1636, ptr %114, align 4
  br label %propagateFloat32NaN.exit58

1637:                                             ; preds = %1629
  %1638 = load i32, ptr %115, align 4
  %1639 = load i32, ptr %116, align 4
  %1640 = icmp ult i32 %1638, %1639
  br i1 %1640, label %1641, label %1643

1641:                                             ; preds = %1637
  %1642 = load i32, ptr %115, align 4
  br label %1645

1643:                                             ; preds = %1637
  %1644 = load i32, ptr %116, align 4
  br label %1645

1645:                                             ; preds = %1643, %1641
  %1646 = phi i32 [ %1642, %1641 ], [ %1644, %1643 ]
  store i32 %1646, ptr %114, align 4
  br label %propagateFloat32NaN.exit58

1647:                                             ; preds = %1607
  %1648 = load i32, ptr %116, align 4
  store i32 %1648, ptr %114, align 4
  br label %propagateFloat32NaN.exit58

propagateFloat32NaN.exit58:                       ; preds = %1605, %1618, %1627, %1635, %1645, %1647
  %1649 = load i32, ptr %114, align 4
  store i32 %1649, ptr %171, align 4
  br label %subFloat32Sigs.exit49

1650:                                             ; preds = %1541
  %1651 = load i32, ptr %174, align 4
  %1652 = xor i32 %1651, 1
  store i32 %1652, ptr %121, align 4
  store i32 255, ptr %122, align 4
  store i32 0, ptr %123, align 4
  %1653 = load i32, ptr %121, align 4
  %1654 = shl i32 %1653, 31
  %1655 = load i32, ptr %122, align 4
  %1656 = shl i32 %1655, 23
  %1657 = add i32 %1654, %1656
  %1658 = load i32, ptr %123, align 4
  %1659 = add i32 %1657, %1658
  store i32 %1659, ptr %171, align 4
  br label %subFloat32Sigs.exit49

1660:                                             ; preds = %1395
  %1661 = load i32, ptr %175, align 4
  %1662 = icmp eq i32 %1661, 0
  br i1 %1662, label %1663, label %1666

1663:                                             ; preds = %1660
  %1664 = load i32, ptr %181, align 4
  %1665 = add nsw i32 %1664, 1
  store i32 %1665, ptr %181, align 4
  br label %1669

1666:                                             ; preds = %1660
  %1667 = load i32, ptr %178, align 4
  %1668 = or i32 %1667, 1073741824
  store i32 %1668, ptr %178, align 4
  br label %1669

1669:                                             ; preds = %1666, %1663
  %1670 = load i32, ptr %178, align 4
  %1671 = load i32, ptr %181, align 4
  %1672 = sub nsw i32 0, %1671
  store i32 %1670, ptr %124, align 4
  store i32 %1672, ptr %125, align 4
  store ptr %178, ptr %126, align 8
  %1673 = load i32, ptr %125, align 4
  %1674 = icmp eq i32 %1673, 0
  br i1 %1674, label %1675, label %1677

1675:                                             ; preds = %1669
  %1676 = load i32, ptr %124, align 4
  store i32 %1676, ptr %127, align 4
  br label %shift32RightJamming.exit57

1677:                                             ; preds = %1669
  %1678 = load i32, ptr %125, align 4
  %1679 = icmp slt i32 %1678, 32
  br i1 %1679, label %1680, label %1692

1680:                                             ; preds = %1677
  %1681 = load i32, ptr %124, align 4
  %1682 = load i32, ptr %125, align 4
  %1683 = lshr i32 %1681, %1682
  %1684 = load i32, ptr %124, align 4
  %1685 = load i32, ptr %125, align 4
  %1686 = sub nsw i32 0, %1685
  %1687 = and i32 %1686, 31
  %1688 = shl i32 %1684, %1687
  %1689 = icmp ne i32 %1688, 0
  %1690 = zext i1 %1689 to i32
  %1691 = or i32 %1683, %1690
  store i32 %1691, ptr %127, align 4
  br label %1696

1692:                                             ; preds = %1677
  %1693 = load i32, ptr %124, align 4
  %1694 = icmp ne i32 %1693, 0
  %1695 = zext i1 %1694 to i32
  store i32 %1695, ptr %127, align 4
  br label %1696

1696:                                             ; preds = %1692, %1680
  br label %shift32RightJamming.exit57

shift32RightJamming.exit57:                       ; preds = %1675, %1696
  %1697 = load i32, ptr %127, align 4
  %1698 = load ptr, ptr %126, align 8
  store i32 %1697, ptr %1698, align 4
  %1699 = load i32, ptr %179, align 4
  %1700 = or i32 %1699, 1073741824
  store i32 %1700, ptr %179, align 4
  br label %1701

1701:                                             ; preds = %shift32RightJamming.exit57, %1529
  %1702 = load i32, ptr %179, align 4
  %1703 = load i32, ptr %178, align 4
  %1704 = sub i32 %1702, %1703
  store i32 %1704, ptr %180, align 4
  %1705 = load i32, ptr %176, align 4
  store i32 %1705, ptr %177, align 4
  %1706 = load i32, ptr %174, align 4
  %1707 = xor i32 %1706, 1
  store i32 %1707, ptr %174, align 4
  br label %1864

1708:                                             ; preds = %1389
  %1709 = load i32, ptr %178, align 4
  %1710 = icmp ne i32 %1709, 0
  br i1 %1710, label %1711, label %1817

1711:                                             ; preds = %1708
  %1712 = load i32, ptr %172, align 4
  %1713 = load i32, ptr %173, align 4
  store i32 %1712, ptr %134, align 4
  store i32 %1713, ptr %135, align 4
  %1714 = load i32, ptr %134, align 4
  store i32 %1714, ptr %128, align 4
  %1715 = load i32, ptr %128, align 4
  %1716 = shl i32 %1715, 1
  %1717 = icmp ult i32 -16777216, %1716
  %1718 = zext i1 %1717 to i32
  store i32 %1718, ptr %136, align 4
  %1719 = load i32, ptr %134, align 4
  store i32 %1719, ptr %129, align 4
  %1720 = load i32, ptr %129, align 4
  %1721 = lshr i32 %1720, 22
  %1722 = and i32 %1721, 511
  %1723 = icmp eq i32 %1722, 510
  br i1 %1723, label %1724, label %float32_is_signaling_nan.exit56

1724:                                             ; preds = %1711
  %1725 = load i32, ptr %129, align 4
  %1726 = and i32 %1725, 4194303
  %1727 = icmp ne i32 %1726, 0
  br label %float32_is_signaling_nan.exit56

float32_is_signaling_nan.exit56:                  ; preds = %1711, %1724
  %1728 = phi i1 [ false, %1711 ], [ %1727, %1724 ]
  %1729 = zext i1 %1728 to i32
  store i32 %1729, ptr %137, align 4
  %1730 = load i32, ptr %135, align 4
  store i32 %1730, ptr %130, align 4
  %1731 = load i32, ptr %130, align 4
  %1732 = shl i32 %1731, 1
  %1733 = icmp ult i32 -16777216, %1732
  %1734 = zext i1 %1733 to i32
  store i32 %1734, ptr %138, align 4
  %1735 = load i32, ptr %135, align 4
  store i32 %1735, ptr %131, align 4
  %1736 = load i32, ptr %131, align 4
  %1737 = lshr i32 %1736, 22
  %1738 = and i32 %1737, 511
  %1739 = icmp eq i32 %1738, 510
  br i1 %1739, label %1740, label %float32_is_signaling_nan.exit55

1740:                                             ; preds = %float32_is_signaling_nan.exit56
  %1741 = load i32, ptr %131, align 4
  %1742 = and i32 %1741, 4194303
  %1743 = icmp ne i32 %1742, 0
  br label %float32_is_signaling_nan.exit55

float32_is_signaling_nan.exit55:                  ; preds = %float32_is_signaling_nan.exit56, %1740
  %1744 = phi i1 [ false, %float32_is_signaling_nan.exit56 ], [ %1743, %1740 ]
  %1745 = zext i1 %1744 to i32
  store i32 %1745, ptr %139, align 4
  %1746 = load i32, ptr %134, align 4
  %1747 = or i32 %1746, 4194304
  store i32 %1747, ptr %134, align 4
  %1748 = load i32, ptr %135, align 4
  %1749 = or i32 %1748, 4194304
  store i32 %1749, ptr %135, align 4
  %1750 = load i32, ptr %137, align 4
  %1751 = load i32, ptr %139, align 4
  %1752 = or i32 %1750, %1751
  %1753 = icmp ne i32 %1752, 0
  br i1 %1753, label %1754, label %1758

1754:                                             ; preds = %float32_is_signaling_nan.exit55
  store i32 16, ptr %132, align 4
  %1755 = load i32, ptr %132, align 4
  %1756 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1757 = or i32 %1756, %1755
  store i32 %1757, ptr @movlite_inline_float_exception_flags, align 4
  br label %1758

1758:                                             ; preds = %1754, %float32_is_signaling_nan.exit55
  %1759 = load i32, ptr %137, align 4
  %1760 = icmp ne i32 %1759, 0
  br i1 %1760, label %1761, label %1774

1761:                                             ; preds = %1758
  %1762 = load i32, ptr %139, align 4
  %1763 = icmp ne i32 %1762, 0
  br i1 %1763, label %1764, label %1765

1764:                                             ; preds = %1761
  br label %1788

1765:                                             ; preds = %1761
  %1766 = load i32, ptr %138, align 4
  %1767 = icmp ne i32 %1766, 0
  br i1 %1767, label %1768, label %1770

1768:                                             ; preds = %1765
  %1769 = load i32, ptr %135, align 4
  br label %1772

1770:                                             ; preds = %1765
  %1771 = load i32, ptr %134, align 4
  br label %1772

1772:                                             ; preds = %1770, %1768
  %1773 = phi i32 [ %1769, %1768 ], [ %1771, %1770 ]
  store i32 %1773, ptr %133, align 4
  br label %propagateFloat32NaN.exit54

1774:                                             ; preds = %1758
  %1775 = load i32, ptr %136, align 4
  %1776 = icmp ne i32 %1775, 0
  br i1 %1776, label %1777, label %1814

1777:                                             ; preds = %1774
  %1778 = load i32, ptr %139, align 4
  %1779 = load i32, ptr %138, align 4
  %1780 = icmp ne i32 %1779, 0
  %1781 = xor i1 %1780, true
  %1782 = zext i1 %1781 to i32
  %1783 = or i32 %1778, %1782
  %1784 = icmp ne i32 %1783, 0
  br i1 %1784, label %1785, label %1787

1785:                                             ; preds = %1777
  %1786 = load i32, ptr %134, align 4
  store i32 %1786, ptr %133, align 4
  br label %propagateFloat32NaN.exit54

1787:                                             ; preds = %1777
  br label %1788

1788:                                             ; preds = %1787, %1764
  %1789 = load i32, ptr %134, align 4
  %1790 = shl i32 %1789, 1
  %1791 = load i32, ptr %135, align 4
  %1792 = shl i32 %1791, 1
  %1793 = icmp ult i32 %1790, %1792
  br i1 %1793, label %1794, label %1796

1794:                                             ; preds = %1788
  %1795 = load i32, ptr %135, align 4
  store i32 %1795, ptr %133, align 4
  br label %propagateFloat32NaN.exit54

1796:                                             ; preds = %1788
  %1797 = load i32, ptr %135, align 4
  %1798 = shl i32 %1797, 1
  %1799 = load i32, ptr %134, align 4
  %1800 = shl i32 %1799, 1
  %1801 = icmp ult i32 %1798, %1800
  br i1 %1801, label %1802, label %1804

1802:                                             ; preds = %1796
  %1803 = load i32, ptr %134, align 4
  store i32 %1803, ptr %133, align 4
  br label %propagateFloat32NaN.exit54

1804:                                             ; preds = %1796
  %1805 = load i32, ptr %134, align 4
  %1806 = load i32, ptr %135, align 4
  %1807 = icmp ult i32 %1805, %1806
  br i1 %1807, label %1808, label %1810

1808:                                             ; preds = %1804
  %1809 = load i32, ptr %134, align 4
  br label %1812

1810:                                             ; preds = %1804
  %1811 = load i32, ptr %135, align 4
  br label %1812

1812:                                             ; preds = %1810, %1808
  %1813 = phi i32 [ %1809, %1808 ], [ %1811, %1810 ]
  store i32 %1813, ptr %133, align 4
  br label %propagateFloat32NaN.exit54

1814:                                             ; preds = %1774
  %1815 = load i32, ptr %135, align 4
  store i32 %1815, ptr %133, align 4
  br label %propagateFloat32NaN.exit54

propagateFloat32NaN.exit54:                       ; preds = %1772, %1785, %1794, %1802, %1812, %1814
  %1816 = load i32, ptr %133, align 4
  store i32 %1816, ptr %171, align 4
  br label %subFloat32Sigs.exit49

1817:                                             ; preds = %1708
  %1818 = load i32, ptr %172, align 4
  store i32 %1818, ptr %171, align 4
  br label %subFloat32Sigs.exit49

1819:                                             ; preds = %1389
  %1820 = load i32, ptr %176, align 4
  %1821 = icmp eq i32 %1820, 0
  br i1 %1821, label %1822, label %1825

1822:                                             ; preds = %1819
  %1823 = load i32, ptr %181, align 4
  %1824 = add nsw i32 %1823, -1
  store i32 %1824, ptr %181, align 4
  br label %1828

1825:                                             ; preds = %1819
  %1826 = load i32, ptr %179, align 4
  %1827 = or i32 %1826, 1073741824
  store i32 %1827, ptr %179, align 4
  br label %1828

1828:                                             ; preds = %1825, %1822
  %1829 = load i32, ptr %179, align 4
  %1830 = load i32, ptr %181, align 4
  store i32 %1829, ptr %140, align 4
  store i32 %1830, ptr %141, align 4
  store ptr %179, ptr %142, align 8
  %1831 = load i32, ptr %141, align 4
  %1832 = icmp eq i32 %1831, 0
  br i1 %1832, label %1833, label %1835

1833:                                             ; preds = %1828
  %1834 = load i32, ptr %140, align 4
  store i32 %1834, ptr %143, align 4
  br label %shift32RightJamming.exit53

1835:                                             ; preds = %1828
  %1836 = load i32, ptr %141, align 4
  %1837 = icmp slt i32 %1836, 32
  br i1 %1837, label %1838, label %1850

1838:                                             ; preds = %1835
  %1839 = load i32, ptr %140, align 4
  %1840 = load i32, ptr %141, align 4
  %1841 = lshr i32 %1839, %1840
  %1842 = load i32, ptr %140, align 4
  %1843 = load i32, ptr %141, align 4
  %1844 = sub nsw i32 0, %1843
  %1845 = and i32 %1844, 31
  %1846 = shl i32 %1842, %1845
  %1847 = icmp ne i32 %1846, 0
  %1848 = zext i1 %1847 to i32
  %1849 = or i32 %1841, %1848
  store i32 %1849, ptr %143, align 4
  br label %1854

1850:                                             ; preds = %1835
  %1851 = load i32, ptr %140, align 4
  %1852 = icmp ne i32 %1851, 0
  %1853 = zext i1 %1852 to i32
  store i32 %1853, ptr %143, align 4
  br label %1854

1854:                                             ; preds = %1850, %1838
  br label %shift32RightJamming.exit53

shift32RightJamming.exit53:                       ; preds = %1833, %1854
  %1855 = load i32, ptr %143, align 4
  %1856 = load ptr, ptr %142, align 8
  store i32 %1855, ptr %1856, align 4
  %1857 = load i32, ptr %178, align 4
  %1858 = or i32 %1857, 1073741824
  store i32 %1858, ptr %178, align 4
  br label %1859

1859:                                             ; preds = %shift32RightJamming.exit53, %1524
  %1860 = load i32, ptr %178, align 4
  %1861 = load i32, ptr %179, align 4
  %1862 = sub i32 %1860, %1861
  store i32 %1862, ptr %180, align 4
  %1863 = load i32, ptr %175, align 4
  store i32 %1863, ptr %177, align 4
  br label %1864

1864:                                             ; preds = %1859, %1701
  %1865 = load i32, ptr %177, align 4
  %1866 = add nsw i32 %1865, -1
  store i32 %1866, ptr %177, align 4
  %1867 = load i32, ptr %174, align 4
  %1868 = load i32, ptr %177, align 4
  %1869 = load i32, ptr %180, align 4
  store i32 %1867, ptr %167, align 4
  store i32 %1868, ptr %168, align 4
  store i32 %1869, ptr %169, align 4
  %1870 = load i32, ptr %169, align 4
  store i32 %1870, ptr %144, align 4
  store i32 0, ptr %145, align 4
  %1871 = load i32, ptr %144, align 4
  %1872 = icmp ult i32 %1871, 65536
  br i1 %1872, label %1873, label %1878

1873:                                             ; preds = %1864
  %1874 = load i32, ptr %145, align 4
  %1875 = add nsw i32 %1874, 16
  store i32 %1875, ptr %145, align 4
  %1876 = load i32, ptr %144, align 4
  %1877 = shl i32 %1876, 16
  store i32 %1877, ptr %144, align 4
  br label %1878

1878:                                             ; preds = %1873, %1864
  %1879 = load i32, ptr %144, align 4
  %1880 = icmp ult i32 %1879, 16777216
  br i1 %1880, label %1881, label %countLeadingZeros32.exit52

1881:                                             ; preds = %1878
  %1882 = load i32, ptr %145, align 4
  %1883 = add nsw i32 %1882, 8
  store i32 %1883, ptr %145, align 4
  %1884 = load i32, ptr %144, align 4
  %1885 = shl i32 %1884, 8
  store i32 %1885, ptr %144, align 4
  br label %countLeadingZeros32.exit52

countLeadingZeros32.exit52:                       ; preds = %1878, %1881
  %1886 = load i32, ptr %144, align 4
  %1887 = lshr i32 %1886, 24
  %1888 = zext i32 %1887 to i64
  %1889 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %1888
  %1890 = load i32, ptr %1889, align 4
  %1891 = load i32, ptr %145, align 4
  %1892 = add nsw i32 %1891, %1890
  store i32 %1892, ptr %145, align 4
  %1893 = load i32, ptr %145, align 4
  %1894 = sub nsw i32 %1893, 1
  store i32 %1894, ptr %170, align 4
  %1895 = load i32, ptr %167, align 4
  %1896 = load i32, ptr %168, align 4
  %1897 = load i32, ptr %170, align 4
  %1898 = sub nsw i32 %1896, %1897
  %1899 = load i32, ptr %169, align 4
  %1900 = load i32, ptr %170, align 4
  %1901 = shl i32 %1899, %1900
  store i32 %1895, ptr %159, align 4
  store i32 %1898, ptr %160, align 4
  store i32 %1901, ptr %161, align 4
  %1902 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %1902, ptr %162, align 4
  %1903 = load i32, ptr %162, align 4
  %1904 = icmp eq i32 %1903, 0
  %1905 = zext i1 %1904 to i32
  store i32 %1905, ptr %163, align 4
  store i32 64, ptr %164, align 4
  %1906 = load i32, ptr %163, align 4
  %1907 = icmp ne i32 %1906, 0
  br i1 %1907, label %1927, label %1908

1908:                                             ; preds = %countLeadingZeros32.exit52
  %1909 = load i32, ptr %162, align 4
  %1910 = icmp eq i32 %1909, 1
  br i1 %1910, label %1911, label %1912

1911:                                             ; preds = %1908
  store i32 0, ptr %164, align 4
  br label %1926

1912:                                             ; preds = %1908
  store i32 127, ptr %164, align 4
  %1913 = load i32, ptr %159, align 4
  %1914 = icmp ne i32 %1913, 0
  br i1 %1914, label %1915, label %1920

1915:                                             ; preds = %1912
  %1916 = load i32, ptr %162, align 4
  %1917 = icmp eq i32 %1916, 3
  br i1 %1917, label %1918, label %1919

1918:                                             ; preds = %1915
  store i32 0, ptr %164, align 4
  br label %1919

1919:                                             ; preds = %1918, %1915
  br label %1925

1920:                                             ; preds = %1912
  %1921 = load i32, ptr %162, align 4
  %1922 = icmp eq i32 %1921, 2
  br i1 %1922, label %1923, label %1924

1923:                                             ; preds = %1920
  store i32 0, ptr %164, align 4
  br label %1924

1924:                                             ; preds = %1923, %1920
  br label %1925

1925:                                             ; preds = %1924, %1919
  br label %1926

1926:                                             ; preds = %1925, %1911
  br label %1927

1927:                                             ; preds = %1926, %countLeadingZeros32.exit52
  %1928 = load i32, ptr %161, align 4
  %1929 = and i32 %1928, 127
  store i32 %1929, ptr %165, align 4
  %1930 = load i32, ptr %160, align 4
  %1931 = trunc i32 %1930 to i16
  %1932 = zext i16 %1931 to i32
  %1933 = icmp sle i32 253, %1932
  br i1 %1933, label %1934, label %2020

1934:                                             ; preds = %1927
  %1935 = load i32, ptr %160, align 4
  %1936 = icmp slt i32 253, %1935
  br i1 %1936, label %1945, label %1937

1937:                                             ; preds = %1934
  %1938 = load i32, ptr %160, align 4
  %1939 = icmp eq i32 %1938, 253
  br i1 %1939, label %1940, label %1961

1940:                                             ; preds = %1937
  %1941 = load i32, ptr %161, align 4
  %1942 = load i32, ptr %164, align 4
  %1943 = add i32 %1941, %1942
  %1944 = icmp slt i32 %1943, 0
  br i1 %1944, label %1945, label %1961

1945:                                             ; preds = %1940, %1934
  store i32 5, ptr %146, align 4
  %1946 = load i32, ptr %146, align 4
  %1947 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %1948 = or i32 %1947, %1946
  store i32 %1948, ptr @movlite_inline_float_exception_flags, align 4
  %1949 = load i32, ptr %159, align 4
  store i32 %1949, ptr %147, align 4
  store i32 255, ptr %148, align 4
  store i32 0, ptr %149, align 4
  %1950 = load i32, ptr %147, align 4
  %1951 = shl i32 %1950, 31
  %1952 = load i32, ptr %148, align 4
  %1953 = shl i32 %1952, 23
  %1954 = add i32 %1951, %1953
  %1955 = load i32, ptr %149, align 4
  %1956 = add i32 %1954, %1955
  %1957 = load i32, ptr %164, align 4
  %1958 = icmp eq i32 %1957, 0
  %1959 = zext i1 %1958 to i32
  %1960 = sub i32 %1956, %1959
  store i32 %1960, ptr %158, align 4
  br label %roundAndPackFloat32.exit50

1961:                                             ; preds = %1940, %1937
  %1962 = load i32, ptr %160, align 4
  %1963 = icmp slt i32 %1962, 0
  br i1 %1963, label %1964, label %2019

1964:                                             ; preds = %1961
  %1965 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %1966 = icmp eq i32 %1965, 1
  br i1 %1966, label %1975, label %1967

1967:                                             ; preds = %1964
  %1968 = load i32, ptr %160, align 4
  %1969 = icmp slt i32 %1968, -1
  br i1 %1969, label %1975, label %1970

1970:                                             ; preds = %1967
  %1971 = load i32, ptr %161, align 4
  %1972 = load i32, ptr %164, align 4
  %1973 = add i32 %1971, %1972
  %1974 = icmp ult i32 %1973, -2147483648
  br label %1975

1975:                                             ; preds = %1970, %1967, %1964
  %1976 = phi i1 [ true, %1967 ], [ true, %1964 ], [ %1974, %1970 ]
  %1977 = zext i1 %1976 to i32
  store i32 %1977, ptr %166, align 4
  %1978 = load i32, ptr %161, align 4
  %1979 = load i32, ptr %160, align 4
  %1980 = sub nsw i32 0, %1979
  store i32 %1978, ptr %150, align 4
  store i32 %1980, ptr %151, align 4
  store ptr %161, ptr %152, align 8
  %1981 = load i32, ptr %151, align 4
  %1982 = icmp eq i32 %1981, 0
  br i1 %1982, label %1983, label %1985

1983:                                             ; preds = %1975
  %1984 = load i32, ptr %150, align 4
  store i32 %1984, ptr %153, align 4
  br label %shift32RightJamming.exit51

1985:                                             ; preds = %1975
  %1986 = load i32, ptr %151, align 4
  %1987 = icmp slt i32 %1986, 32
  br i1 %1987, label %1988, label %2000

1988:                                             ; preds = %1985
  %1989 = load i32, ptr %150, align 4
  %1990 = load i32, ptr %151, align 4
  %1991 = lshr i32 %1989, %1990
  %1992 = load i32, ptr %150, align 4
  %1993 = load i32, ptr %151, align 4
  %1994 = sub nsw i32 0, %1993
  %1995 = and i32 %1994, 31
  %1996 = shl i32 %1992, %1995
  %1997 = icmp ne i32 %1996, 0
  %1998 = zext i1 %1997 to i32
  %1999 = or i32 %1991, %1998
  store i32 %1999, ptr %153, align 4
  br label %2004

2000:                                             ; preds = %1985
  %2001 = load i32, ptr %150, align 4
  %2002 = icmp ne i32 %2001, 0
  %2003 = zext i1 %2002 to i32
  store i32 %2003, ptr %153, align 4
  br label %2004

2004:                                             ; preds = %2000, %1988
  br label %shift32RightJamming.exit51

shift32RightJamming.exit51:                       ; preds = %1983, %2004
  %2005 = load i32, ptr %153, align 4
  %2006 = load ptr, ptr %152, align 8
  store i32 %2005, ptr %2006, align 4
  store i32 0, ptr %160, align 4
  %2007 = load i32, ptr %161, align 4
  %2008 = and i32 %2007, 127
  store i32 %2008, ptr %165, align 4
  %2009 = load i32, ptr %166, align 4
  %2010 = icmp ne i32 %2009, 0
  br i1 %2010, label %2011, label %2018

2011:                                             ; preds = %shift32RightJamming.exit51
  %2012 = load i32, ptr %165, align 4
  %2013 = icmp ne i32 %2012, 0
  br i1 %2013, label %2014, label %2018

2014:                                             ; preds = %2011
  store i32 2, ptr %154, align 4
  %2015 = load i32, ptr %154, align 4
  %2016 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2017 = or i32 %2016, %2015
  store i32 %2017, ptr @movlite_inline_float_exception_flags, align 4
  br label %2018

2018:                                             ; preds = %2014, %2011, %shift32RightJamming.exit51
  br label %2019

2019:                                             ; preds = %2018, %1961
  br label %2020

2020:                                             ; preds = %2019, %1927
  %2021 = load i32, ptr %165, align 4
  %2022 = icmp ne i32 %2021, 0
  br i1 %2022, label %2023, label %2026

2023:                                             ; preds = %2020
  %2024 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2025 = or i32 %2024, 1
  store i32 %2025, ptr @movlite_inline_float_exception_flags, align 4
  br label %2026

2026:                                             ; preds = %2023, %2020
  %2027 = load i32, ptr %161, align 4
  %2028 = load i32, ptr %164, align 4
  %2029 = add i32 %2027, %2028
  %2030 = lshr i32 %2029, 7
  store i32 %2030, ptr %161, align 4
  %2031 = load i32, ptr %165, align 4
  %2032 = xor i32 %2031, 64
  %2033 = icmp eq i32 %2032, 0
  %2034 = zext i1 %2033 to i32
  %2035 = load i32, ptr %163, align 4
  %2036 = and i32 %2034, %2035
  %2037 = xor i32 %2036, -1
  %2038 = load i32, ptr %161, align 4
  %2039 = and i32 %2038, %2037
  store i32 %2039, ptr %161, align 4
  %2040 = load i32, ptr %161, align 4
  %2041 = icmp eq i32 %2040, 0
  br i1 %2041, label %2042, label %2043

2042:                                             ; preds = %2026
  store i32 0, ptr %160, align 4
  br label %2043

2043:                                             ; preds = %2042, %2026
  %2044 = load i32, ptr %159, align 4
  %2045 = load i32, ptr %160, align 4
  %2046 = load i32, ptr %161, align 4
  store i32 %2044, ptr %155, align 4
  store i32 %2045, ptr %156, align 4
  store i32 %2046, ptr %157, align 4
  %2047 = load i32, ptr %155, align 4
  %2048 = shl i32 %2047, 31
  %2049 = load i32, ptr %156, align 4
  %2050 = shl i32 %2049, 23
  %2051 = add i32 %2048, %2050
  %2052 = load i32, ptr %157, align 4
  %2053 = add i32 %2051, %2052
  store i32 %2053, ptr %158, align 4
  br label %roundAndPackFloat32.exit50

roundAndPackFloat32.exit50:                       ; preds = %1945, %2043
  %2054 = load i32, ptr %158, align 4
  store i32 %2054, ptr %171, align 4
  br label %subFloat32Sigs.exit49

subFloat32Sigs.exit49:                            ; preds = %propagateFloat32NaN.exit61, %1512, %1530, %propagateFloat32NaN.exit58, %1650, %propagateFloat32NaN.exit54, %1817, %roundAndPackFloat32.exit50
  %2055 = load i32, ptr %171, align 4
  store i32 %2055, ptr %182, align 4
  br label %float32_add.exit

float32_add.exit:                                 ; preds = %addFloat32Sigs.exit64, %subFloat32Sigs.exit49
  %2056 = load i32, ptr %182, align 4
  %2057 = bitcast i32 %2056 to float
  store float %2057, ptr %689, align 4
  %2058 = load i32, ptr %687, align 4
  %2059 = load i32, ptr %688, align 4
  %2060 = load i32, ptr %689, align 4
  %2061 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %2058, i32 noundef %2059, i32 noundef %2060)
  %2062 = load float, ptr %687, align 4
  %2063 = load float, ptr %688, align 4
  %2064 = bitcast float %2062 to i32
  %2065 = bitcast float %2063 to i32
  store i32 %2064, ptr %369, align 4
  store i32 %2065, ptr %370, align 4
  %2066 = load i32, ptr %369, align 4
  store i32 %2066, ptr %187, align 4
  %2067 = load i32, ptr %187, align 4
  %2068 = lshr i32 %2067, 31
  store i32 %2068, ptr %371, align 4
  %2069 = load i32, ptr %370, align 4
  store i32 %2069, ptr %188, align 4
  %2070 = load i32, ptr %188, align 4
  %2071 = lshr i32 %2070, 31
  store i32 %2071, ptr %372, align 4
  %2072 = load i32, ptr %371, align 4
  %2073 = load i32, ptr %372, align 4
  %2074 = icmp eq i32 %2072, %2073
  br i1 %2074, label %2075, label %2769

2075:                                             ; preds = %float32_add.exit
  %2076 = load i32, ptr %369, align 4
  %2077 = load i32, ptr %370, align 4
  %2078 = load i32, ptr %371, align 4
  store i32 %2076, ptr %272, align 4
  store i32 %2077, ptr %273, align 4
  store i32 %2078, ptr %274, align 4
  %2079 = load i32, ptr %272, align 4
  store i32 %2079, ptr %189, align 4
  %2080 = load i32, ptr %189, align 4
  %2081 = and i32 %2080, 8388607
  store i32 %2081, ptr %278, align 4
  %2082 = load i32, ptr %272, align 4
  store i32 %2082, ptr %190, align 4
  %2083 = load i32, ptr %190, align 4
  %2084 = lshr i32 %2083, 23
  %2085 = and i32 %2084, 255
  store i32 %2085, ptr %275, align 4
  %2086 = load i32, ptr %273, align 4
  store i32 %2086, ptr %191, align 4
  %2087 = load i32, ptr %191, align 4
  %2088 = and i32 %2087, 8388607
  store i32 %2088, ptr %279, align 4
  %2089 = load i32, ptr %273, align 4
  store i32 %2089, ptr %192, align 4
  %2090 = load i32, ptr %192, align 4
  %2091 = lshr i32 %2090, 23
  %2092 = and i32 %2091, 255
  store i32 %2092, ptr %276, align 4
  %2093 = load i32, ptr %275, align 4
  %2094 = load i32, ptr %276, align 4
  %2095 = sub nsw i32 %2093, %2094
  store i32 %2095, ptr %281, align 4
  %2096 = load i32, ptr %278, align 4
  %2097 = shl i32 %2096, 7
  store i32 %2097, ptr %278, align 4
  %2098 = load i32, ptr %279, align 4
  %2099 = shl i32 %2098, 7
  store i32 %2099, ptr %279, align 4
  %2100 = load i32, ptr %281, align 4
  %2101 = icmp slt i32 0, %2100
  br i1 %2101, label %2102, label %2105

2102:                                             ; preds = %2075
  %2103 = load i32, ptr %275, align 4
  %2104 = icmp eq i32 %2103, 255
  br i1 %2104, label %2421, label %2532

2105:                                             ; preds = %2075
  %2106 = load i32, ptr %281, align 4
  %2107 = icmp slt i32 %2106, 0
  br i1 %2107, label %2108, label %2111

2108:                                             ; preds = %2105
  %2109 = load i32, ptr %276, align 4
  %2110 = icmp eq i32 %2109, 255
  br i1 %2110, label %2254, label %2373

2111:                                             ; preds = %2105
  %2112 = load i32, ptr %275, align 4
  %2113 = icmp eq i32 %2112, 255
  br i1 %2113, label %2114, label %2229

2114:                                             ; preds = %2111
  %2115 = load i32, ptr %278, align 4
  %2116 = load i32, ptr %279, align 4
  %2117 = or i32 %2115, %2116
  %2118 = icmp ne i32 %2117, 0
  br i1 %2118, label %2119, label %2225

2119:                                             ; preds = %2114
  %2120 = load i32, ptr %272, align 4
  %2121 = load i32, ptr %273, align 4
  store i32 %2120, ptr %199, align 4
  store i32 %2121, ptr %200, align 4
  %2122 = load i32, ptr %199, align 4
  store i32 %2122, ptr %193, align 4
  %2123 = load i32, ptr %193, align 4
  %2124 = shl i32 %2123, 1
  %2125 = icmp ult i32 -16777216, %2124
  %2126 = zext i1 %2125 to i32
  store i32 %2126, ptr %201, align 4
  %2127 = load i32, ptr %199, align 4
  store i32 %2127, ptr %194, align 4
  %2128 = load i32, ptr %194, align 4
  %2129 = lshr i32 %2128, 22
  %2130 = and i32 %2129, 511
  %2131 = icmp eq i32 %2130, 510
  br i1 %2131, label %2132, label %float32_is_signaling_nan.exit48

2132:                                             ; preds = %2119
  %2133 = load i32, ptr %194, align 4
  %2134 = and i32 %2133, 4194303
  %2135 = icmp ne i32 %2134, 0
  br label %float32_is_signaling_nan.exit48

float32_is_signaling_nan.exit48:                  ; preds = %2119, %2132
  %2136 = phi i1 [ false, %2119 ], [ %2135, %2132 ]
  %2137 = zext i1 %2136 to i32
  store i32 %2137, ptr %202, align 4
  %2138 = load i32, ptr %200, align 4
  store i32 %2138, ptr %195, align 4
  %2139 = load i32, ptr %195, align 4
  %2140 = shl i32 %2139, 1
  %2141 = icmp ult i32 -16777216, %2140
  %2142 = zext i1 %2141 to i32
  store i32 %2142, ptr %203, align 4
  %2143 = load i32, ptr %200, align 4
  store i32 %2143, ptr %196, align 4
  %2144 = load i32, ptr %196, align 4
  %2145 = lshr i32 %2144, 22
  %2146 = and i32 %2145, 511
  %2147 = icmp eq i32 %2146, 510
  br i1 %2147, label %2148, label %float32_is_signaling_nan.exit47

2148:                                             ; preds = %float32_is_signaling_nan.exit48
  %2149 = load i32, ptr %196, align 4
  %2150 = and i32 %2149, 4194303
  %2151 = icmp ne i32 %2150, 0
  br label %float32_is_signaling_nan.exit47

float32_is_signaling_nan.exit47:                  ; preds = %float32_is_signaling_nan.exit48, %2148
  %2152 = phi i1 [ false, %float32_is_signaling_nan.exit48 ], [ %2151, %2148 ]
  %2153 = zext i1 %2152 to i32
  store i32 %2153, ptr %204, align 4
  %2154 = load i32, ptr %199, align 4
  %2155 = or i32 %2154, 4194304
  store i32 %2155, ptr %199, align 4
  %2156 = load i32, ptr %200, align 4
  %2157 = or i32 %2156, 4194304
  store i32 %2157, ptr %200, align 4
  %2158 = load i32, ptr %202, align 4
  %2159 = load i32, ptr %204, align 4
  %2160 = or i32 %2158, %2159
  %2161 = icmp ne i32 %2160, 0
  br i1 %2161, label %2162, label %2166

2162:                                             ; preds = %float32_is_signaling_nan.exit47
  store i32 16, ptr %197, align 4
  %2163 = load i32, ptr %197, align 4
  %2164 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2165 = or i32 %2164, %2163
  store i32 %2165, ptr @movlite_inline_float_exception_flags, align 4
  br label %2166

2166:                                             ; preds = %2162, %float32_is_signaling_nan.exit47
  %2167 = load i32, ptr %202, align 4
  %2168 = icmp ne i32 %2167, 0
  br i1 %2168, label %2169, label %2182

2169:                                             ; preds = %2166
  %2170 = load i32, ptr %204, align 4
  %2171 = icmp ne i32 %2170, 0
  br i1 %2171, label %2172, label %2173

2172:                                             ; preds = %2169
  br label %2196

2173:                                             ; preds = %2169
  %2174 = load i32, ptr %203, align 4
  %2175 = icmp ne i32 %2174, 0
  br i1 %2175, label %2176, label %2178

2176:                                             ; preds = %2173
  %2177 = load i32, ptr %200, align 4
  br label %2180

2178:                                             ; preds = %2173
  %2179 = load i32, ptr %199, align 4
  br label %2180

2180:                                             ; preds = %2178, %2176
  %2181 = phi i32 [ %2177, %2176 ], [ %2179, %2178 ]
  store i32 %2181, ptr %198, align 4
  br label %propagateFloat32NaN.exit46

2182:                                             ; preds = %2166
  %2183 = load i32, ptr %201, align 4
  %2184 = icmp ne i32 %2183, 0
  br i1 %2184, label %2185, label %2222

2185:                                             ; preds = %2182
  %2186 = load i32, ptr %204, align 4
  %2187 = load i32, ptr %203, align 4
  %2188 = icmp ne i32 %2187, 0
  %2189 = xor i1 %2188, true
  %2190 = zext i1 %2189 to i32
  %2191 = or i32 %2186, %2190
  %2192 = icmp ne i32 %2191, 0
  br i1 %2192, label %2193, label %2195

2193:                                             ; preds = %2185
  %2194 = load i32, ptr %199, align 4
  store i32 %2194, ptr %198, align 4
  br label %propagateFloat32NaN.exit46

2195:                                             ; preds = %2185
  br label %2196

2196:                                             ; preds = %2195, %2172
  %2197 = load i32, ptr %199, align 4
  %2198 = shl i32 %2197, 1
  %2199 = load i32, ptr %200, align 4
  %2200 = shl i32 %2199, 1
  %2201 = icmp ult i32 %2198, %2200
  br i1 %2201, label %2202, label %2204

2202:                                             ; preds = %2196
  %2203 = load i32, ptr %200, align 4
  store i32 %2203, ptr %198, align 4
  br label %propagateFloat32NaN.exit46

2204:                                             ; preds = %2196
  %2205 = load i32, ptr %200, align 4
  %2206 = shl i32 %2205, 1
  %2207 = load i32, ptr %199, align 4
  %2208 = shl i32 %2207, 1
  %2209 = icmp ult i32 %2206, %2208
  br i1 %2209, label %2210, label %2212

2210:                                             ; preds = %2204
  %2211 = load i32, ptr %199, align 4
  store i32 %2211, ptr %198, align 4
  br label %propagateFloat32NaN.exit46

2212:                                             ; preds = %2204
  %2213 = load i32, ptr %199, align 4
  %2214 = load i32, ptr %200, align 4
  %2215 = icmp ult i32 %2213, %2214
  br i1 %2215, label %2216, label %2218

2216:                                             ; preds = %2212
  %2217 = load i32, ptr %199, align 4
  br label %2220

2218:                                             ; preds = %2212
  %2219 = load i32, ptr %200, align 4
  br label %2220

2220:                                             ; preds = %2218, %2216
  %2221 = phi i32 [ %2217, %2216 ], [ %2219, %2218 ]
  store i32 %2221, ptr %198, align 4
  br label %propagateFloat32NaN.exit46

2222:                                             ; preds = %2182
  %2223 = load i32, ptr %200, align 4
  store i32 %2223, ptr %198, align 4
  br label %propagateFloat32NaN.exit46

propagateFloat32NaN.exit46:                       ; preds = %2180, %2193, %2202, %2210, %2220, %2222
  %2224 = load i32, ptr %198, align 4
  store i32 %2224, ptr %271, align 4
  br label %subFloat32Sigs.exit

2225:                                             ; preds = %2114
  store i32 16, ptr %205, align 4
  %2226 = load i32, ptr %205, align 4
  %2227 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2228 = or i32 %2227, %2226
  store i32 %2228, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %271, align 4
  br label %subFloat32Sigs.exit

2229:                                             ; preds = %2111
  %2230 = load i32, ptr %275, align 4
  %2231 = icmp eq i32 %2230, 0
  br i1 %2231, label %2232, label %2233

2232:                                             ; preds = %2229
  store i32 1, ptr %275, align 4
  store i32 1, ptr %276, align 4
  br label %2233

2233:                                             ; preds = %2232, %2229
  %2234 = load i32, ptr %279, align 4
  %2235 = load i32, ptr %278, align 4
  %2236 = icmp ult i32 %2234, %2235
  br i1 %2236, label %2237, label %2238

2237:                                             ; preds = %2233
  br label %2572

2238:                                             ; preds = %2233
  %2239 = load i32, ptr %278, align 4
  %2240 = load i32, ptr %279, align 4
  %2241 = icmp ult i32 %2239, %2240
  br i1 %2241, label %2242, label %2243

2242:                                             ; preds = %2238
  br label %2414

2243:                                             ; preds = %2238
  %2244 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  %2245 = icmp eq i32 %2244, 2
  %2246 = zext i1 %2245 to i32
  store i32 %2246, ptr %206, align 4
  store i32 0, ptr %207, align 4
  store i32 0, ptr %208, align 4
  %2247 = load i32, ptr %206, align 4
  %2248 = shl i32 %2247, 31
  %2249 = load i32, ptr %207, align 4
  %2250 = shl i32 %2249, 23
  %2251 = add i32 %2248, %2250
  %2252 = load i32, ptr %208, align 4
  %2253 = add i32 %2251, %2252
  store i32 %2253, ptr %271, align 4
  br label %subFloat32Sigs.exit

2254:                                             ; preds = %2108
  %2255 = load i32, ptr %279, align 4
  %2256 = icmp ne i32 %2255, 0
  br i1 %2256, label %2257, label %2363

2257:                                             ; preds = %2254
  %2258 = load i32, ptr %272, align 4
  %2259 = load i32, ptr %273, align 4
  store i32 %2258, ptr %215, align 4
  store i32 %2259, ptr %216, align 4
  %2260 = load i32, ptr %215, align 4
  store i32 %2260, ptr %209, align 4
  %2261 = load i32, ptr %209, align 4
  %2262 = shl i32 %2261, 1
  %2263 = icmp ult i32 -16777216, %2262
  %2264 = zext i1 %2263 to i32
  store i32 %2264, ptr %217, align 4
  %2265 = load i32, ptr %215, align 4
  store i32 %2265, ptr %210, align 4
  %2266 = load i32, ptr %210, align 4
  %2267 = lshr i32 %2266, 22
  %2268 = and i32 %2267, 511
  %2269 = icmp eq i32 %2268, 510
  br i1 %2269, label %2270, label %float32_is_signaling_nan.exit45

2270:                                             ; preds = %2257
  %2271 = load i32, ptr %210, align 4
  %2272 = and i32 %2271, 4194303
  %2273 = icmp ne i32 %2272, 0
  br label %float32_is_signaling_nan.exit45

float32_is_signaling_nan.exit45:                  ; preds = %2257, %2270
  %2274 = phi i1 [ false, %2257 ], [ %2273, %2270 ]
  %2275 = zext i1 %2274 to i32
  store i32 %2275, ptr %218, align 4
  %2276 = load i32, ptr %216, align 4
  store i32 %2276, ptr %211, align 4
  %2277 = load i32, ptr %211, align 4
  %2278 = shl i32 %2277, 1
  %2279 = icmp ult i32 -16777216, %2278
  %2280 = zext i1 %2279 to i32
  store i32 %2280, ptr %219, align 4
  %2281 = load i32, ptr %216, align 4
  store i32 %2281, ptr %212, align 4
  %2282 = load i32, ptr %212, align 4
  %2283 = lshr i32 %2282, 22
  %2284 = and i32 %2283, 511
  %2285 = icmp eq i32 %2284, 510
  br i1 %2285, label %2286, label %float32_is_signaling_nan.exit44

2286:                                             ; preds = %float32_is_signaling_nan.exit45
  %2287 = load i32, ptr %212, align 4
  %2288 = and i32 %2287, 4194303
  %2289 = icmp ne i32 %2288, 0
  br label %float32_is_signaling_nan.exit44

float32_is_signaling_nan.exit44:                  ; preds = %float32_is_signaling_nan.exit45, %2286
  %2290 = phi i1 [ false, %float32_is_signaling_nan.exit45 ], [ %2289, %2286 ]
  %2291 = zext i1 %2290 to i32
  store i32 %2291, ptr %220, align 4
  %2292 = load i32, ptr %215, align 4
  %2293 = or i32 %2292, 4194304
  store i32 %2293, ptr %215, align 4
  %2294 = load i32, ptr %216, align 4
  %2295 = or i32 %2294, 4194304
  store i32 %2295, ptr %216, align 4
  %2296 = load i32, ptr %218, align 4
  %2297 = load i32, ptr %220, align 4
  %2298 = or i32 %2296, %2297
  %2299 = icmp ne i32 %2298, 0
  br i1 %2299, label %2300, label %2304

2300:                                             ; preds = %float32_is_signaling_nan.exit44
  store i32 16, ptr %213, align 4
  %2301 = load i32, ptr %213, align 4
  %2302 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2303 = or i32 %2302, %2301
  store i32 %2303, ptr @movlite_inline_float_exception_flags, align 4
  br label %2304

2304:                                             ; preds = %2300, %float32_is_signaling_nan.exit44
  %2305 = load i32, ptr %218, align 4
  %2306 = icmp ne i32 %2305, 0
  br i1 %2306, label %2307, label %2320

2307:                                             ; preds = %2304
  %2308 = load i32, ptr %220, align 4
  %2309 = icmp ne i32 %2308, 0
  br i1 %2309, label %2310, label %2311

2310:                                             ; preds = %2307
  br label %2334

2311:                                             ; preds = %2307
  %2312 = load i32, ptr %219, align 4
  %2313 = icmp ne i32 %2312, 0
  br i1 %2313, label %2314, label %2316

2314:                                             ; preds = %2311
  %2315 = load i32, ptr %216, align 4
  br label %2318

2316:                                             ; preds = %2311
  %2317 = load i32, ptr %215, align 4
  br label %2318

2318:                                             ; preds = %2316, %2314
  %2319 = phi i32 [ %2315, %2314 ], [ %2317, %2316 ]
  store i32 %2319, ptr %214, align 4
  br label %propagateFloat32NaN.exit43

2320:                                             ; preds = %2304
  %2321 = load i32, ptr %217, align 4
  %2322 = icmp ne i32 %2321, 0
  br i1 %2322, label %2323, label %2360

2323:                                             ; preds = %2320
  %2324 = load i32, ptr %220, align 4
  %2325 = load i32, ptr %219, align 4
  %2326 = icmp ne i32 %2325, 0
  %2327 = xor i1 %2326, true
  %2328 = zext i1 %2327 to i32
  %2329 = or i32 %2324, %2328
  %2330 = icmp ne i32 %2329, 0
  br i1 %2330, label %2331, label %2333

2331:                                             ; preds = %2323
  %2332 = load i32, ptr %215, align 4
  store i32 %2332, ptr %214, align 4
  br label %propagateFloat32NaN.exit43

2333:                                             ; preds = %2323
  br label %2334

2334:                                             ; preds = %2333, %2310
  %2335 = load i32, ptr %215, align 4
  %2336 = shl i32 %2335, 1
  %2337 = load i32, ptr %216, align 4
  %2338 = shl i32 %2337, 1
  %2339 = icmp ult i32 %2336, %2338
  br i1 %2339, label %2340, label %2342

2340:                                             ; preds = %2334
  %2341 = load i32, ptr %216, align 4
  store i32 %2341, ptr %214, align 4
  br label %propagateFloat32NaN.exit43

2342:                                             ; preds = %2334
  %2343 = load i32, ptr %216, align 4
  %2344 = shl i32 %2343, 1
  %2345 = load i32, ptr %215, align 4
  %2346 = shl i32 %2345, 1
  %2347 = icmp ult i32 %2344, %2346
  br i1 %2347, label %2348, label %2350

2348:                                             ; preds = %2342
  %2349 = load i32, ptr %215, align 4
  store i32 %2349, ptr %214, align 4
  br label %propagateFloat32NaN.exit43

2350:                                             ; preds = %2342
  %2351 = load i32, ptr %215, align 4
  %2352 = load i32, ptr %216, align 4
  %2353 = icmp ult i32 %2351, %2352
  br i1 %2353, label %2354, label %2356

2354:                                             ; preds = %2350
  %2355 = load i32, ptr %215, align 4
  br label %2358

2356:                                             ; preds = %2350
  %2357 = load i32, ptr %216, align 4
  br label %2358

2358:                                             ; preds = %2356, %2354
  %2359 = phi i32 [ %2355, %2354 ], [ %2357, %2356 ]
  store i32 %2359, ptr %214, align 4
  br label %propagateFloat32NaN.exit43

2360:                                             ; preds = %2320
  %2361 = load i32, ptr %216, align 4
  store i32 %2361, ptr %214, align 4
  br label %propagateFloat32NaN.exit43

propagateFloat32NaN.exit43:                       ; preds = %2318, %2331, %2340, %2348, %2358, %2360
  %2362 = load i32, ptr %214, align 4
  store i32 %2362, ptr %271, align 4
  br label %subFloat32Sigs.exit

2363:                                             ; preds = %2254
  %2364 = load i32, ptr %274, align 4
  %2365 = xor i32 %2364, 1
  store i32 %2365, ptr %221, align 4
  store i32 255, ptr %222, align 4
  store i32 0, ptr %223, align 4
  %2366 = load i32, ptr %221, align 4
  %2367 = shl i32 %2366, 31
  %2368 = load i32, ptr %222, align 4
  %2369 = shl i32 %2368, 23
  %2370 = add i32 %2367, %2369
  %2371 = load i32, ptr %223, align 4
  %2372 = add i32 %2370, %2371
  store i32 %2372, ptr %271, align 4
  br label %subFloat32Sigs.exit

2373:                                             ; preds = %2108
  %2374 = load i32, ptr %275, align 4
  %2375 = icmp eq i32 %2374, 0
  br i1 %2375, label %2376, label %2379

2376:                                             ; preds = %2373
  %2377 = load i32, ptr %281, align 4
  %2378 = add nsw i32 %2377, 1
  store i32 %2378, ptr %281, align 4
  br label %2382

2379:                                             ; preds = %2373
  %2380 = load i32, ptr %278, align 4
  %2381 = or i32 %2380, 1073741824
  store i32 %2381, ptr %278, align 4
  br label %2382

2382:                                             ; preds = %2379, %2376
  %2383 = load i32, ptr %278, align 4
  %2384 = load i32, ptr %281, align 4
  %2385 = sub nsw i32 0, %2384
  store i32 %2383, ptr %224, align 4
  store i32 %2385, ptr %225, align 4
  store ptr %278, ptr %226, align 8
  %2386 = load i32, ptr %225, align 4
  %2387 = icmp eq i32 %2386, 0
  br i1 %2387, label %2388, label %2390

2388:                                             ; preds = %2382
  %2389 = load i32, ptr %224, align 4
  store i32 %2389, ptr %227, align 4
  br label %shift32RightJamming.exit42

2390:                                             ; preds = %2382
  %2391 = load i32, ptr %225, align 4
  %2392 = icmp slt i32 %2391, 32
  br i1 %2392, label %2393, label %2405

2393:                                             ; preds = %2390
  %2394 = load i32, ptr %224, align 4
  %2395 = load i32, ptr %225, align 4
  %2396 = lshr i32 %2394, %2395
  %2397 = load i32, ptr %224, align 4
  %2398 = load i32, ptr %225, align 4
  %2399 = sub nsw i32 0, %2398
  %2400 = and i32 %2399, 31
  %2401 = shl i32 %2397, %2400
  %2402 = icmp ne i32 %2401, 0
  %2403 = zext i1 %2402 to i32
  %2404 = or i32 %2396, %2403
  store i32 %2404, ptr %227, align 4
  br label %2409

2405:                                             ; preds = %2390
  %2406 = load i32, ptr %224, align 4
  %2407 = icmp ne i32 %2406, 0
  %2408 = zext i1 %2407 to i32
  store i32 %2408, ptr %227, align 4
  br label %2409

2409:                                             ; preds = %2405, %2393
  br label %shift32RightJamming.exit42

shift32RightJamming.exit42:                       ; preds = %2388, %2409
  %2410 = load i32, ptr %227, align 4
  %2411 = load ptr, ptr %226, align 8
  store i32 %2410, ptr %2411, align 4
  %2412 = load i32, ptr %279, align 4
  %2413 = or i32 %2412, 1073741824
  store i32 %2413, ptr %279, align 4
  br label %2414

2414:                                             ; preds = %shift32RightJamming.exit42, %2242
  %2415 = load i32, ptr %279, align 4
  %2416 = load i32, ptr %278, align 4
  %2417 = sub i32 %2415, %2416
  store i32 %2417, ptr %280, align 4
  %2418 = load i32, ptr %276, align 4
  store i32 %2418, ptr %277, align 4
  %2419 = load i32, ptr %274, align 4
  %2420 = xor i32 %2419, 1
  store i32 %2420, ptr %274, align 4
  br label %2577

2421:                                             ; preds = %2102
  %2422 = load i32, ptr %278, align 4
  %2423 = icmp ne i32 %2422, 0
  br i1 %2423, label %2424, label %2530

2424:                                             ; preds = %2421
  %2425 = load i32, ptr %272, align 4
  %2426 = load i32, ptr %273, align 4
  store i32 %2425, ptr %234, align 4
  store i32 %2426, ptr %235, align 4
  %2427 = load i32, ptr %234, align 4
  store i32 %2427, ptr %228, align 4
  %2428 = load i32, ptr %228, align 4
  %2429 = shl i32 %2428, 1
  %2430 = icmp ult i32 -16777216, %2429
  %2431 = zext i1 %2430 to i32
  store i32 %2431, ptr %236, align 4
  %2432 = load i32, ptr %234, align 4
  store i32 %2432, ptr %229, align 4
  %2433 = load i32, ptr %229, align 4
  %2434 = lshr i32 %2433, 22
  %2435 = and i32 %2434, 511
  %2436 = icmp eq i32 %2435, 510
  br i1 %2436, label %2437, label %float32_is_signaling_nan.exit41

2437:                                             ; preds = %2424
  %2438 = load i32, ptr %229, align 4
  %2439 = and i32 %2438, 4194303
  %2440 = icmp ne i32 %2439, 0
  br label %float32_is_signaling_nan.exit41

float32_is_signaling_nan.exit41:                  ; preds = %2424, %2437
  %2441 = phi i1 [ false, %2424 ], [ %2440, %2437 ]
  %2442 = zext i1 %2441 to i32
  store i32 %2442, ptr %237, align 4
  %2443 = load i32, ptr %235, align 4
  store i32 %2443, ptr %230, align 4
  %2444 = load i32, ptr %230, align 4
  %2445 = shl i32 %2444, 1
  %2446 = icmp ult i32 -16777216, %2445
  %2447 = zext i1 %2446 to i32
  store i32 %2447, ptr %238, align 4
  %2448 = load i32, ptr %235, align 4
  store i32 %2448, ptr %231, align 4
  %2449 = load i32, ptr %231, align 4
  %2450 = lshr i32 %2449, 22
  %2451 = and i32 %2450, 511
  %2452 = icmp eq i32 %2451, 510
  br i1 %2452, label %2453, label %float32_is_signaling_nan.exit40

2453:                                             ; preds = %float32_is_signaling_nan.exit41
  %2454 = load i32, ptr %231, align 4
  %2455 = and i32 %2454, 4194303
  %2456 = icmp ne i32 %2455, 0
  br label %float32_is_signaling_nan.exit40

float32_is_signaling_nan.exit40:                  ; preds = %float32_is_signaling_nan.exit41, %2453
  %2457 = phi i1 [ false, %float32_is_signaling_nan.exit41 ], [ %2456, %2453 ]
  %2458 = zext i1 %2457 to i32
  store i32 %2458, ptr %239, align 4
  %2459 = load i32, ptr %234, align 4
  %2460 = or i32 %2459, 4194304
  store i32 %2460, ptr %234, align 4
  %2461 = load i32, ptr %235, align 4
  %2462 = or i32 %2461, 4194304
  store i32 %2462, ptr %235, align 4
  %2463 = load i32, ptr %237, align 4
  %2464 = load i32, ptr %239, align 4
  %2465 = or i32 %2463, %2464
  %2466 = icmp ne i32 %2465, 0
  br i1 %2466, label %2467, label %2471

2467:                                             ; preds = %float32_is_signaling_nan.exit40
  store i32 16, ptr %232, align 4
  %2468 = load i32, ptr %232, align 4
  %2469 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2470 = or i32 %2469, %2468
  store i32 %2470, ptr @movlite_inline_float_exception_flags, align 4
  br label %2471

2471:                                             ; preds = %2467, %float32_is_signaling_nan.exit40
  %2472 = load i32, ptr %237, align 4
  %2473 = icmp ne i32 %2472, 0
  br i1 %2473, label %2474, label %2487

2474:                                             ; preds = %2471
  %2475 = load i32, ptr %239, align 4
  %2476 = icmp ne i32 %2475, 0
  br i1 %2476, label %2477, label %2478

2477:                                             ; preds = %2474
  br label %2501

2478:                                             ; preds = %2474
  %2479 = load i32, ptr %238, align 4
  %2480 = icmp ne i32 %2479, 0
  br i1 %2480, label %2481, label %2483

2481:                                             ; preds = %2478
  %2482 = load i32, ptr %235, align 4
  br label %2485

2483:                                             ; preds = %2478
  %2484 = load i32, ptr %234, align 4
  br label %2485

2485:                                             ; preds = %2483, %2481
  %2486 = phi i32 [ %2482, %2481 ], [ %2484, %2483 ]
  store i32 %2486, ptr %233, align 4
  br label %propagateFloat32NaN.exit39

2487:                                             ; preds = %2471
  %2488 = load i32, ptr %236, align 4
  %2489 = icmp ne i32 %2488, 0
  br i1 %2489, label %2490, label %2527

2490:                                             ; preds = %2487
  %2491 = load i32, ptr %239, align 4
  %2492 = load i32, ptr %238, align 4
  %2493 = icmp ne i32 %2492, 0
  %2494 = xor i1 %2493, true
  %2495 = zext i1 %2494 to i32
  %2496 = or i32 %2491, %2495
  %2497 = icmp ne i32 %2496, 0
  br i1 %2497, label %2498, label %2500

2498:                                             ; preds = %2490
  %2499 = load i32, ptr %234, align 4
  store i32 %2499, ptr %233, align 4
  br label %propagateFloat32NaN.exit39

2500:                                             ; preds = %2490
  br label %2501

2501:                                             ; preds = %2500, %2477
  %2502 = load i32, ptr %234, align 4
  %2503 = shl i32 %2502, 1
  %2504 = load i32, ptr %235, align 4
  %2505 = shl i32 %2504, 1
  %2506 = icmp ult i32 %2503, %2505
  br i1 %2506, label %2507, label %2509

2507:                                             ; preds = %2501
  %2508 = load i32, ptr %235, align 4
  store i32 %2508, ptr %233, align 4
  br label %propagateFloat32NaN.exit39

2509:                                             ; preds = %2501
  %2510 = load i32, ptr %235, align 4
  %2511 = shl i32 %2510, 1
  %2512 = load i32, ptr %234, align 4
  %2513 = shl i32 %2512, 1
  %2514 = icmp ult i32 %2511, %2513
  br i1 %2514, label %2515, label %2517

2515:                                             ; preds = %2509
  %2516 = load i32, ptr %234, align 4
  store i32 %2516, ptr %233, align 4
  br label %propagateFloat32NaN.exit39

2517:                                             ; preds = %2509
  %2518 = load i32, ptr %234, align 4
  %2519 = load i32, ptr %235, align 4
  %2520 = icmp ult i32 %2518, %2519
  br i1 %2520, label %2521, label %2523

2521:                                             ; preds = %2517
  %2522 = load i32, ptr %234, align 4
  br label %2525

2523:                                             ; preds = %2517
  %2524 = load i32, ptr %235, align 4
  br label %2525

2525:                                             ; preds = %2523, %2521
  %2526 = phi i32 [ %2522, %2521 ], [ %2524, %2523 ]
  store i32 %2526, ptr %233, align 4
  br label %propagateFloat32NaN.exit39

2527:                                             ; preds = %2487
  %2528 = load i32, ptr %235, align 4
  store i32 %2528, ptr %233, align 4
  br label %propagateFloat32NaN.exit39

propagateFloat32NaN.exit39:                       ; preds = %2485, %2498, %2507, %2515, %2525, %2527
  %2529 = load i32, ptr %233, align 4
  store i32 %2529, ptr %271, align 4
  br label %subFloat32Sigs.exit

2530:                                             ; preds = %2421
  %2531 = load i32, ptr %272, align 4
  store i32 %2531, ptr %271, align 4
  br label %subFloat32Sigs.exit

2532:                                             ; preds = %2102
  %2533 = load i32, ptr %276, align 4
  %2534 = icmp eq i32 %2533, 0
  br i1 %2534, label %2535, label %2538

2535:                                             ; preds = %2532
  %2536 = load i32, ptr %281, align 4
  %2537 = add nsw i32 %2536, -1
  store i32 %2537, ptr %281, align 4
  br label %2541

2538:                                             ; preds = %2532
  %2539 = load i32, ptr %279, align 4
  %2540 = or i32 %2539, 1073741824
  store i32 %2540, ptr %279, align 4
  br label %2541

2541:                                             ; preds = %2538, %2535
  %2542 = load i32, ptr %279, align 4
  %2543 = load i32, ptr %281, align 4
  store i32 %2542, ptr %240, align 4
  store i32 %2543, ptr %241, align 4
  store ptr %279, ptr %242, align 8
  %2544 = load i32, ptr %241, align 4
  %2545 = icmp eq i32 %2544, 0
  br i1 %2545, label %2546, label %2548

2546:                                             ; preds = %2541
  %2547 = load i32, ptr %240, align 4
  store i32 %2547, ptr %243, align 4
  br label %shift32RightJamming.exit38

2548:                                             ; preds = %2541
  %2549 = load i32, ptr %241, align 4
  %2550 = icmp slt i32 %2549, 32
  br i1 %2550, label %2551, label %2563

2551:                                             ; preds = %2548
  %2552 = load i32, ptr %240, align 4
  %2553 = load i32, ptr %241, align 4
  %2554 = lshr i32 %2552, %2553
  %2555 = load i32, ptr %240, align 4
  %2556 = load i32, ptr %241, align 4
  %2557 = sub nsw i32 0, %2556
  %2558 = and i32 %2557, 31
  %2559 = shl i32 %2555, %2558
  %2560 = icmp ne i32 %2559, 0
  %2561 = zext i1 %2560 to i32
  %2562 = or i32 %2554, %2561
  store i32 %2562, ptr %243, align 4
  br label %2567

2563:                                             ; preds = %2548
  %2564 = load i32, ptr %240, align 4
  %2565 = icmp ne i32 %2564, 0
  %2566 = zext i1 %2565 to i32
  store i32 %2566, ptr %243, align 4
  br label %2567

2567:                                             ; preds = %2563, %2551
  br label %shift32RightJamming.exit38

shift32RightJamming.exit38:                       ; preds = %2546, %2567
  %2568 = load i32, ptr %243, align 4
  %2569 = load ptr, ptr %242, align 8
  store i32 %2568, ptr %2569, align 4
  %2570 = load i32, ptr %278, align 4
  %2571 = or i32 %2570, 1073741824
  store i32 %2571, ptr %278, align 4
  br label %2572

2572:                                             ; preds = %shift32RightJamming.exit38, %2237
  %2573 = load i32, ptr %278, align 4
  %2574 = load i32, ptr %279, align 4
  %2575 = sub i32 %2573, %2574
  store i32 %2575, ptr %280, align 4
  %2576 = load i32, ptr %275, align 4
  store i32 %2576, ptr %277, align 4
  br label %2577

2577:                                             ; preds = %2572, %2414
  %2578 = load i32, ptr %277, align 4
  %2579 = add nsw i32 %2578, -1
  store i32 %2579, ptr %277, align 4
  %2580 = load i32, ptr %274, align 4
  %2581 = load i32, ptr %277, align 4
  %2582 = load i32, ptr %280, align 4
  store i32 %2580, ptr %267, align 4
  store i32 %2581, ptr %268, align 4
  store i32 %2582, ptr %269, align 4
  %2583 = load i32, ptr %269, align 4
  store i32 %2583, ptr %244, align 4
  store i32 0, ptr %245, align 4
  %2584 = load i32, ptr %244, align 4
  %2585 = icmp ult i32 %2584, 65536
  br i1 %2585, label %2586, label %2591

2586:                                             ; preds = %2577
  %2587 = load i32, ptr %245, align 4
  %2588 = add nsw i32 %2587, 16
  store i32 %2588, ptr %245, align 4
  %2589 = load i32, ptr %244, align 4
  %2590 = shl i32 %2589, 16
  store i32 %2590, ptr %244, align 4
  br label %2591

2591:                                             ; preds = %2586, %2577
  %2592 = load i32, ptr %244, align 4
  %2593 = icmp ult i32 %2592, 16777216
  br i1 %2593, label %2594, label %countLeadingZeros32.exit37

2594:                                             ; preds = %2591
  %2595 = load i32, ptr %245, align 4
  %2596 = add nsw i32 %2595, 8
  store i32 %2596, ptr %245, align 4
  %2597 = load i32, ptr %244, align 4
  %2598 = shl i32 %2597, 8
  store i32 %2598, ptr %244, align 4
  br label %countLeadingZeros32.exit37

countLeadingZeros32.exit37:                       ; preds = %2591, %2594
  %2599 = load i32, ptr %244, align 4
  %2600 = lshr i32 %2599, 24
  %2601 = zext i32 %2600 to i64
  %2602 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %2601
  %2603 = load i32, ptr %2602, align 4
  %2604 = load i32, ptr %245, align 4
  %2605 = add nsw i32 %2604, %2603
  store i32 %2605, ptr %245, align 4
  %2606 = load i32, ptr %245, align 4
  %2607 = sub nsw i32 %2606, 1
  store i32 %2607, ptr %270, align 4
  %2608 = load i32, ptr %267, align 4
  %2609 = load i32, ptr %268, align 4
  %2610 = load i32, ptr %270, align 4
  %2611 = sub nsw i32 %2609, %2610
  %2612 = load i32, ptr %269, align 4
  %2613 = load i32, ptr %270, align 4
  %2614 = shl i32 %2612, %2613
  store i32 %2608, ptr %259, align 4
  store i32 %2611, ptr %260, align 4
  store i32 %2614, ptr %261, align 4
  %2615 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %2615, ptr %262, align 4
  %2616 = load i32, ptr %262, align 4
  %2617 = icmp eq i32 %2616, 0
  %2618 = zext i1 %2617 to i32
  store i32 %2618, ptr %263, align 4
  store i32 64, ptr %264, align 4
  %2619 = load i32, ptr %263, align 4
  %2620 = icmp ne i32 %2619, 0
  br i1 %2620, label %2640, label %2621

2621:                                             ; preds = %countLeadingZeros32.exit37
  %2622 = load i32, ptr %262, align 4
  %2623 = icmp eq i32 %2622, 1
  br i1 %2623, label %2624, label %2625

2624:                                             ; preds = %2621
  store i32 0, ptr %264, align 4
  br label %2639

2625:                                             ; preds = %2621
  store i32 127, ptr %264, align 4
  %2626 = load i32, ptr %259, align 4
  %2627 = icmp ne i32 %2626, 0
  br i1 %2627, label %2628, label %2633

2628:                                             ; preds = %2625
  %2629 = load i32, ptr %262, align 4
  %2630 = icmp eq i32 %2629, 3
  br i1 %2630, label %2631, label %2632

2631:                                             ; preds = %2628
  store i32 0, ptr %264, align 4
  br label %2632

2632:                                             ; preds = %2631, %2628
  br label %2638

2633:                                             ; preds = %2625
  %2634 = load i32, ptr %262, align 4
  %2635 = icmp eq i32 %2634, 2
  br i1 %2635, label %2636, label %2637

2636:                                             ; preds = %2633
  store i32 0, ptr %264, align 4
  br label %2637

2637:                                             ; preds = %2636, %2633
  br label %2638

2638:                                             ; preds = %2637, %2632
  br label %2639

2639:                                             ; preds = %2638, %2624
  br label %2640

2640:                                             ; preds = %2639, %countLeadingZeros32.exit37
  %2641 = load i32, ptr %261, align 4
  %2642 = and i32 %2641, 127
  store i32 %2642, ptr %265, align 4
  %2643 = load i32, ptr %260, align 4
  %2644 = trunc i32 %2643 to i16
  %2645 = zext i16 %2644 to i32
  %2646 = icmp sle i32 253, %2645
  br i1 %2646, label %2647, label %2733

2647:                                             ; preds = %2640
  %2648 = load i32, ptr %260, align 4
  %2649 = icmp slt i32 253, %2648
  br i1 %2649, label %2658, label %2650

2650:                                             ; preds = %2647
  %2651 = load i32, ptr %260, align 4
  %2652 = icmp eq i32 %2651, 253
  br i1 %2652, label %2653, label %2674

2653:                                             ; preds = %2650
  %2654 = load i32, ptr %261, align 4
  %2655 = load i32, ptr %264, align 4
  %2656 = add i32 %2654, %2655
  %2657 = icmp slt i32 %2656, 0
  br i1 %2657, label %2658, label %2674

2658:                                             ; preds = %2653, %2647
  store i32 5, ptr %246, align 4
  %2659 = load i32, ptr %246, align 4
  %2660 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2661 = or i32 %2660, %2659
  store i32 %2661, ptr @movlite_inline_float_exception_flags, align 4
  %2662 = load i32, ptr %259, align 4
  store i32 %2662, ptr %247, align 4
  store i32 255, ptr %248, align 4
  store i32 0, ptr %249, align 4
  %2663 = load i32, ptr %247, align 4
  %2664 = shl i32 %2663, 31
  %2665 = load i32, ptr %248, align 4
  %2666 = shl i32 %2665, 23
  %2667 = add i32 %2664, %2666
  %2668 = load i32, ptr %249, align 4
  %2669 = add i32 %2667, %2668
  %2670 = load i32, ptr %264, align 4
  %2671 = icmp eq i32 %2670, 0
  %2672 = zext i1 %2671 to i32
  %2673 = sub i32 %2669, %2672
  store i32 %2673, ptr %258, align 4
  br label %roundAndPackFloat32.exit35

2674:                                             ; preds = %2653, %2650
  %2675 = load i32, ptr %260, align 4
  %2676 = icmp slt i32 %2675, 0
  br i1 %2676, label %2677, label %2732

2677:                                             ; preds = %2674
  %2678 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %2679 = icmp eq i32 %2678, 1
  br i1 %2679, label %2688, label %2680

2680:                                             ; preds = %2677
  %2681 = load i32, ptr %260, align 4
  %2682 = icmp slt i32 %2681, -1
  br i1 %2682, label %2688, label %2683

2683:                                             ; preds = %2680
  %2684 = load i32, ptr %261, align 4
  %2685 = load i32, ptr %264, align 4
  %2686 = add i32 %2684, %2685
  %2687 = icmp ult i32 %2686, -2147483648
  br label %2688

2688:                                             ; preds = %2683, %2680, %2677
  %2689 = phi i1 [ true, %2680 ], [ true, %2677 ], [ %2687, %2683 ]
  %2690 = zext i1 %2689 to i32
  store i32 %2690, ptr %266, align 4
  %2691 = load i32, ptr %261, align 4
  %2692 = load i32, ptr %260, align 4
  %2693 = sub nsw i32 0, %2692
  store i32 %2691, ptr %250, align 4
  store i32 %2693, ptr %251, align 4
  store ptr %261, ptr %252, align 8
  %2694 = load i32, ptr %251, align 4
  %2695 = icmp eq i32 %2694, 0
  br i1 %2695, label %2696, label %2698

2696:                                             ; preds = %2688
  %2697 = load i32, ptr %250, align 4
  store i32 %2697, ptr %253, align 4
  br label %shift32RightJamming.exit36

2698:                                             ; preds = %2688
  %2699 = load i32, ptr %251, align 4
  %2700 = icmp slt i32 %2699, 32
  br i1 %2700, label %2701, label %2713

2701:                                             ; preds = %2698
  %2702 = load i32, ptr %250, align 4
  %2703 = load i32, ptr %251, align 4
  %2704 = lshr i32 %2702, %2703
  %2705 = load i32, ptr %250, align 4
  %2706 = load i32, ptr %251, align 4
  %2707 = sub nsw i32 0, %2706
  %2708 = and i32 %2707, 31
  %2709 = shl i32 %2705, %2708
  %2710 = icmp ne i32 %2709, 0
  %2711 = zext i1 %2710 to i32
  %2712 = or i32 %2704, %2711
  store i32 %2712, ptr %253, align 4
  br label %2717

2713:                                             ; preds = %2698
  %2714 = load i32, ptr %250, align 4
  %2715 = icmp ne i32 %2714, 0
  %2716 = zext i1 %2715 to i32
  store i32 %2716, ptr %253, align 4
  br label %2717

2717:                                             ; preds = %2713, %2701
  br label %shift32RightJamming.exit36

shift32RightJamming.exit36:                       ; preds = %2696, %2717
  %2718 = load i32, ptr %253, align 4
  %2719 = load ptr, ptr %252, align 8
  store i32 %2718, ptr %2719, align 4
  store i32 0, ptr %260, align 4
  %2720 = load i32, ptr %261, align 4
  %2721 = and i32 %2720, 127
  store i32 %2721, ptr %265, align 4
  %2722 = load i32, ptr %266, align 4
  %2723 = icmp ne i32 %2722, 0
  br i1 %2723, label %2724, label %2731

2724:                                             ; preds = %shift32RightJamming.exit36
  %2725 = load i32, ptr %265, align 4
  %2726 = icmp ne i32 %2725, 0
  br i1 %2726, label %2727, label %2731

2727:                                             ; preds = %2724
  store i32 2, ptr %254, align 4
  %2728 = load i32, ptr %254, align 4
  %2729 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2730 = or i32 %2729, %2728
  store i32 %2730, ptr @movlite_inline_float_exception_flags, align 4
  br label %2731

2731:                                             ; preds = %2727, %2724, %shift32RightJamming.exit36
  br label %2732

2732:                                             ; preds = %2731, %2674
  br label %2733

2733:                                             ; preds = %2732, %2640
  %2734 = load i32, ptr %265, align 4
  %2735 = icmp ne i32 %2734, 0
  br i1 %2735, label %2736, label %2739

2736:                                             ; preds = %2733
  %2737 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2738 = or i32 %2737, 1
  store i32 %2738, ptr @movlite_inline_float_exception_flags, align 4
  br label %2739

2739:                                             ; preds = %2736, %2733
  %2740 = load i32, ptr %261, align 4
  %2741 = load i32, ptr %264, align 4
  %2742 = add i32 %2740, %2741
  %2743 = lshr i32 %2742, 7
  store i32 %2743, ptr %261, align 4
  %2744 = load i32, ptr %265, align 4
  %2745 = xor i32 %2744, 64
  %2746 = icmp eq i32 %2745, 0
  %2747 = zext i1 %2746 to i32
  %2748 = load i32, ptr %263, align 4
  %2749 = and i32 %2747, %2748
  %2750 = xor i32 %2749, -1
  %2751 = load i32, ptr %261, align 4
  %2752 = and i32 %2751, %2750
  store i32 %2752, ptr %261, align 4
  %2753 = load i32, ptr %261, align 4
  %2754 = icmp eq i32 %2753, 0
  br i1 %2754, label %2755, label %2756

2755:                                             ; preds = %2739
  store i32 0, ptr %260, align 4
  br label %2756

2756:                                             ; preds = %2755, %2739
  %2757 = load i32, ptr %259, align 4
  %2758 = load i32, ptr %260, align 4
  %2759 = load i32, ptr %261, align 4
  store i32 %2757, ptr %255, align 4
  store i32 %2758, ptr %256, align 4
  store i32 %2759, ptr %257, align 4
  %2760 = load i32, ptr %255, align 4
  %2761 = shl i32 %2760, 31
  %2762 = load i32, ptr %256, align 4
  %2763 = shl i32 %2762, 23
  %2764 = add i32 %2761, %2763
  %2765 = load i32, ptr %257, align 4
  %2766 = add i32 %2764, %2765
  store i32 %2766, ptr %258, align 4
  br label %roundAndPackFloat32.exit35

roundAndPackFloat32.exit35:                       ; preds = %2658, %2756
  %2767 = load i32, ptr %258, align 4
  store i32 %2767, ptr %271, align 4
  br label %subFloat32Sigs.exit

subFloat32Sigs.exit:                              ; preds = %propagateFloat32NaN.exit46, %2225, %2243, %propagateFloat32NaN.exit43, %2363, %propagateFloat32NaN.exit39, %2530, %roundAndPackFloat32.exit35
  %2768 = load i32, ptr %271, align 4
  store i32 %2768, ptr %368, align 4
  br label %float32_sub.exit

2769:                                             ; preds = %float32_add.exit
  %2770 = load i32, ptr %369, align 4
  %2771 = load i32, ptr %370, align 4
  %2772 = load i32, ptr %371, align 4
  store i32 %2770, ptr %358, align 4
  store i32 %2771, ptr %359, align 4
  store i32 %2772, ptr %360, align 4
  %2773 = load i32, ptr %358, align 4
  store i32 %2773, ptr %282, align 4
  %2774 = load i32, ptr %282, align 4
  %2775 = and i32 %2774, 8388607
  store i32 %2775, ptr %364, align 4
  %2776 = load i32, ptr %358, align 4
  store i32 %2776, ptr %283, align 4
  %2777 = load i32, ptr %283, align 4
  %2778 = lshr i32 %2777, 23
  %2779 = and i32 %2778, 255
  store i32 %2779, ptr %361, align 4
  %2780 = load i32, ptr %359, align 4
  store i32 %2780, ptr %284, align 4
  %2781 = load i32, ptr %284, align 4
  %2782 = and i32 %2781, 8388607
  store i32 %2782, ptr %365, align 4
  %2783 = load i32, ptr %359, align 4
  store i32 %2783, ptr %285, align 4
  %2784 = load i32, ptr %285, align 4
  %2785 = lshr i32 %2784, 23
  %2786 = and i32 %2785, 255
  store i32 %2786, ptr %362, align 4
  %2787 = load i32, ptr %361, align 4
  %2788 = load i32, ptr %362, align 4
  %2789 = sub nsw i32 %2787, %2788
  store i32 %2789, ptr %367, align 4
  %2790 = load i32, ptr %364, align 4
  %2791 = shl i32 %2790, 6
  store i32 %2791, ptr %364, align 4
  %2792 = load i32, ptr %365, align 4
  %2793 = shl i32 %2792, 6
  store i32 %2793, ptr %365, align 4
  %2794 = load i32, ptr %367, align 4
  %2795 = icmp slt i32 0, %2794
  br i1 %2795, label %2796, label %2949

2796:                                             ; preds = %2769
  %2797 = load i32, ptr %361, align 4
  %2798 = icmp eq i32 %2797, 255
  br i1 %2798, label %2799, label %2910

2799:                                             ; preds = %2796
  %2800 = load i32, ptr %364, align 4
  %2801 = icmp ne i32 %2800, 0
  br i1 %2801, label %2802, label %2908

2802:                                             ; preds = %2799
  %2803 = load i32, ptr %358, align 4
  %2804 = load i32, ptr %359, align 4
  store i32 %2803, ptr %292, align 4
  store i32 %2804, ptr %293, align 4
  %2805 = load i32, ptr %292, align 4
  store i32 %2805, ptr %286, align 4
  %2806 = load i32, ptr %286, align 4
  %2807 = shl i32 %2806, 1
  %2808 = icmp ult i32 -16777216, %2807
  %2809 = zext i1 %2808 to i32
  store i32 %2809, ptr %294, align 4
  %2810 = load i32, ptr %292, align 4
  store i32 %2810, ptr %287, align 4
  %2811 = load i32, ptr %287, align 4
  %2812 = lshr i32 %2811, 22
  %2813 = and i32 %2812, 511
  %2814 = icmp eq i32 %2813, 510
  br i1 %2814, label %2815, label %float32_is_signaling_nan.exit34

2815:                                             ; preds = %2802
  %2816 = load i32, ptr %287, align 4
  %2817 = and i32 %2816, 4194303
  %2818 = icmp ne i32 %2817, 0
  br label %float32_is_signaling_nan.exit34

float32_is_signaling_nan.exit34:                  ; preds = %2802, %2815
  %2819 = phi i1 [ false, %2802 ], [ %2818, %2815 ]
  %2820 = zext i1 %2819 to i32
  store i32 %2820, ptr %295, align 4
  %2821 = load i32, ptr %293, align 4
  store i32 %2821, ptr %288, align 4
  %2822 = load i32, ptr %288, align 4
  %2823 = shl i32 %2822, 1
  %2824 = icmp ult i32 -16777216, %2823
  %2825 = zext i1 %2824 to i32
  store i32 %2825, ptr %296, align 4
  %2826 = load i32, ptr %293, align 4
  store i32 %2826, ptr %289, align 4
  %2827 = load i32, ptr %289, align 4
  %2828 = lshr i32 %2827, 22
  %2829 = and i32 %2828, 511
  %2830 = icmp eq i32 %2829, 510
  br i1 %2830, label %2831, label %float32_is_signaling_nan.exit33

2831:                                             ; preds = %float32_is_signaling_nan.exit34
  %2832 = load i32, ptr %289, align 4
  %2833 = and i32 %2832, 4194303
  %2834 = icmp ne i32 %2833, 0
  br label %float32_is_signaling_nan.exit33

float32_is_signaling_nan.exit33:                  ; preds = %float32_is_signaling_nan.exit34, %2831
  %2835 = phi i1 [ false, %float32_is_signaling_nan.exit34 ], [ %2834, %2831 ]
  %2836 = zext i1 %2835 to i32
  store i32 %2836, ptr %297, align 4
  %2837 = load i32, ptr %292, align 4
  %2838 = or i32 %2837, 4194304
  store i32 %2838, ptr %292, align 4
  %2839 = load i32, ptr %293, align 4
  %2840 = or i32 %2839, 4194304
  store i32 %2840, ptr %293, align 4
  %2841 = load i32, ptr %295, align 4
  %2842 = load i32, ptr %297, align 4
  %2843 = or i32 %2841, %2842
  %2844 = icmp ne i32 %2843, 0
  br i1 %2844, label %2845, label %2849

2845:                                             ; preds = %float32_is_signaling_nan.exit33
  store i32 16, ptr %290, align 4
  %2846 = load i32, ptr %290, align 4
  %2847 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2848 = or i32 %2847, %2846
  store i32 %2848, ptr @movlite_inline_float_exception_flags, align 4
  br label %2849

2849:                                             ; preds = %2845, %float32_is_signaling_nan.exit33
  %2850 = load i32, ptr %295, align 4
  %2851 = icmp ne i32 %2850, 0
  br i1 %2851, label %2852, label %2865

2852:                                             ; preds = %2849
  %2853 = load i32, ptr %297, align 4
  %2854 = icmp ne i32 %2853, 0
  br i1 %2854, label %2855, label %2856

2855:                                             ; preds = %2852
  br label %2879

2856:                                             ; preds = %2852
  %2857 = load i32, ptr %296, align 4
  %2858 = icmp ne i32 %2857, 0
  br i1 %2858, label %2859, label %2861

2859:                                             ; preds = %2856
  %2860 = load i32, ptr %293, align 4
  br label %2863

2861:                                             ; preds = %2856
  %2862 = load i32, ptr %292, align 4
  br label %2863

2863:                                             ; preds = %2861, %2859
  %2864 = phi i32 [ %2860, %2859 ], [ %2862, %2861 ]
  store i32 %2864, ptr %291, align 4
  br label %propagateFloat32NaN.exit32

2865:                                             ; preds = %2849
  %2866 = load i32, ptr %294, align 4
  %2867 = icmp ne i32 %2866, 0
  br i1 %2867, label %2868, label %2905

2868:                                             ; preds = %2865
  %2869 = load i32, ptr %297, align 4
  %2870 = load i32, ptr %296, align 4
  %2871 = icmp ne i32 %2870, 0
  %2872 = xor i1 %2871, true
  %2873 = zext i1 %2872 to i32
  %2874 = or i32 %2869, %2873
  %2875 = icmp ne i32 %2874, 0
  br i1 %2875, label %2876, label %2878

2876:                                             ; preds = %2868
  %2877 = load i32, ptr %292, align 4
  store i32 %2877, ptr %291, align 4
  br label %propagateFloat32NaN.exit32

2878:                                             ; preds = %2868
  br label %2879

2879:                                             ; preds = %2878, %2855
  %2880 = load i32, ptr %292, align 4
  %2881 = shl i32 %2880, 1
  %2882 = load i32, ptr %293, align 4
  %2883 = shl i32 %2882, 1
  %2884 = icmp ult i32 %2881, %2883
  br i1 %2884, label %2885, label %2887

2885:                                             ; preds = %2879
  %2886 = load i32, ptr %293, align 4
  store i32 %2886, ptr %291, align 4
  br label %propagateFloat32NaN.exit32

2887:                                             ; preds = %2879
  %2888 = load i32, ptr %293, align 4
  %2889 = shl i32 %2888, 1
  %2890 = load i32, ptr %292, align 4
  %2891 = shl i32 %2890, 1
  %2892 = icmp ult i32 %2889, %2891
  br i1 %2892, label %2893, label %2895

2893:                                             ; preds = %2887
  %2894 = load i32, ptr %292, align 4
  store i32 %2894, ptr %291, align 4
  br label %propagateFloat32NaN.exit32

2895:                                             ; preds = %2887
  %2896 = load i32, ptr %292, align 4
  %2897 = load i32, ptr %293, align 4
  %2898 = icmp ult i32 %2896, %2897
  br i1 %2898, label %2899, label %2901

2899:                                             ; preds = %2895
  %2900 = load i32, ptr %292, align 4
  br label %2903

2901:                                             ; preds = %2895
  %2902 = load i32, ptr %293, align 4
  br label %2903

2903:                                             ; preds = %2901, %2899
  %2904 = phi i32 [ %2900, %2899 ], [ %2902, %2901 ]
  store i32 %2904, ptr %291, align 4
  br label %propagateFloat32NaN.exit32

2905:                                             ; preds = %2865
  %2906 = load i32, ptr %293, align 4
  store i32 %2906, ptr %291, align 4
  br label %propagateFloat32NaN.exit32

propagateFloat32NaN.exit32:                       ; preds = %2863, %2876, %2885, %2893, %2903, %2905
  %2907 = load i32, ptr %291, align 4
  store i32 %2907, ptr %357, align 4
  br label %addFloat32Sigs.exit

2908:                                             ; preds = %2799
  %2909 = load i32, ptr %358, align 4
  store i32 %2909, ptr %357, align 4
  br label %addFloat32Sigs.exit

2910:                                             ; preds = %2796
  %2911 = load i32, ptr %362, align 4
  %2912 = icmp eq i32 %2911, 0
  br i1 %2912, label %2913, label %2916

2913:                                             ; preds = %2910
  %2914 = load i32, ptr %367, align 4
  %2915 = add nsw i32 %2914, -1
  store i32 %2915, ptr %367, align 4
  br label %2919

2916:                                             ; preds = %2910
  %2917 = load i32, ptr %365, align 4
  %2918 = or i32 %2917, 536870912
  store i32 %2918, ptr %365, align 4
  br label %2919

2919:                                             ; preds = %2916, %2913
  %2920 = load i32, ptr %365, align 4
  %2921 = load i32, ptr %367, align 4
  store i32 %2920, ptr %298, align 4
  store i32 %2921, ptr %299, align 4
  store ptr %365, ptr %300, align 8
  %2922 = load i32, ptr %299, align 4
  %2923 = icmp eq i32 %2922, 0
  br i1 %2923, label %2924, label %2926

2924:                                             ; preds = %2919
  %2925 = load i32, ptr %298, align 4
  store i32 %2925, ptr %301, align 4
  br label %shift32RightJamming.exit31

2926:                                             ; preds = %2919
  %2927 = load i32, ptr %299, align 4
  %2928 = icmp slt i32 %2927, 32
  br i1 %2928, label %2929, label %2941

2929:                                             ; preds = %2926
  %2930 = load i32, ptr %298, align 4
  %2931 = load i32, ptr %299, align 4
  %2932 = lshr i32 %2930, %2931
  %2933 = load i32, ptr %298, align 4
  %2934 = load i32, ptr %299, align 4
  %2935 = sub nsw i32 0, %2934
  %2936 = and i32 %2935, 31
  %2937 = shl i32 %2933, %2936
  %2938 = icmp ne i32 %2937, 0
  %2939 = zext i1 %2938 to i32
  %2940 = or i32 %2932, %2939
  store i32 %2940, ptr %301, align 4
  br label %2945

2941:                                             ; preds = %2926
  %2942 = load i32, ptr %298, align 4
  %2943 = icmp ne i32 %2942, 0
  %2944 = zext i1 %2943 to i32
  store i32 %2944, ptr %301, align 4
  br label %2945

2945:                                             ; preds = %2941, %2929
  br label %shift32RightJamming.exit31

shift32RightJamming.exit31:                       ; preds = %2924, %2945
  %2946 = load i32, ptr %301, align 4
  %2947 = load ptr, ptr %300, align 8
  store i32 %2946, ptr %2947, align 4
  %2948 = load i32, ptr %361, align 4
  store i32 %2948, ptr %363, align 4
  br label %3251

2949:                                             ; preds = %2769
  %2950 = load i32, ptr %367, align 4
  %2951 = icmp slt i32 %2950, 0
  br i1 %2951, label %2952, label %3113

2952:                                             ; preds = %2949
  %2953 = load i32, ptr %362, align 4
  %2954 = icmp eq i32 %2953, 255
  br i1 %2954, label %2955, label %3073

2955:                                             ; preds = %2952
  %2956 = load i32, ptr %365, align 4
  %2957 = icmp ne i32 %2956, 0
  br i1 %2957, label %2958, label %3064

2958:                                             ; preds = %2955
  %2959 = load i32, ptr %358, align 4
  %2960 = load i32, ptr %359, align 4
  store i32 %2959, ptr %308, align 4
  store i32 %2960, ptr %309, align 4
  %2961 = load i32, ptr %308, align 4
  store i32 %2961, ptr %302, align 4
  %2962 = load i32, ptr %302, align 4
  %2963 = shl i32 %2962, 1
  %2964 = icmp ult i32 -16777216, %2963
  %2965 = zext i1 %2964 to i32
  store i32 %2965, ptr %310, align 4
  %2966 = load i32, ptr %308, align 4
  store i32 %2966, ptr %303, align 4
  %2967 = load i32, ptr %303, align 4
  %2968 = lshr i32 %2967, 22
  %2969 = and i32 %2968, 511
  %2970 = icmp eq i32 %2969, 510
  br i1 %2970, label %2971, label %float32_is_signaling_nan.exit30

2971:                                             ; preds = %2958
  %2972 = load i32, ptr %303, align 4
  %2973 = and i32 %2972, 4194303
  %2974 = icmp ne i32 %2973, 0
  br label %float32_is_signaling_nan.exit30

float32_is_signaling_nan.exit30:                  ; preds = %2958, %2971
  %2975 = phi i1 [ false, %2958 ], [ %2974, %2971 ]
  %2976 = zext i1 %2975 to i32
  store i32 %2976, ptr %311, align 4
  %2977 = load i32, ptr %309, align 4
  store i32 %2977, ptr %304, align 4
  %2978 = load i32, ptr %304, align 4
  %2979 = shl i32 %2978, 1
  %2980 = icmp ult i32 -16777216, %2979
  %2981 = zext i1 %2980 to i32
  store i32 %2981, ptr %312, align 4
  %2982 = load i32, ptr %309, align 4
  store i32 %2982, ptr %305, align 4
  %2983 = load i32, ptr %305, align 4
  %2984 = lshr i32 %2983, 22
  %2985 = and i32 %2984, 511
  %2986 = icmp eq i32 %2985, 510
  br i1 %2986, label %2987, label %float32_is_signaling_nan.exit29

2987:                                             ; preds = %float32_is_signaling_nan.exit30
  %2988 = load i32, ptr %305, align 4
  %2989 = and i32 %2988, 4194303
  %2990 = icmp ne i32 %2989, 0
  br label %float32_is_signaling_nan.exit29

float32_is_signaling_nan.exit29:                  ; preds = %float32_is_signaling_nan.exit30, %2987
  %2991 = phi i1 [ false, %float32_is_signaling_nan.exit30 ], [ %2990, %2987 ]
  %2992 = zext i1 %2991 to i32
  store i32 %2992, ptr %313, align 4
  %2993 = load i32, ptr %308, align 4
  %2994 = or i32 %2993, 4194304
  store i32 %2994, ptr %308, align 4
  %2995 = load i32, ptr %309, align 4
  %2996 = or i32 %2995, 4194304
  store i32 %2996, ptr %309, align 4
  %2997 = load i32, ptr %311, align 4
  %2998 = load i32, ptr %313, align 4
  %2999 = or i32 %2997, %2998
  %3000 = icmp ne i32 %2999, 0
  br i1 %3000, label %3001, label %3005

3001:                                             ; preds = %float32_is_signaling_nan.exit29
  store i32 16, ptr %306, align 4
  %3002 = load i32, ptr %306, align 4
  %3003 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3004 = or i32 %3003, %3002
  store i32 %3004, ptr @movlite_inline_float_exception_flags, align 4
  br label %3005

3005:                                             ; preds = %3001, %float32_is_signaling_nan.exit29
  %3006 = load i32, ptr %311, align 4
  %3007 = icmp ne i32 %3006, 0
  br i1 %3007, label %3008, label %3021

3008:                                             ; preds = %3005
  %3009 = load i32, ptr %313, align 4
  %3010 = icmp ne i32 %3009, 0
  br i1 %3010, label %3011, label %3012

3011:                                             ; preds = %3008
  br label %3035

3012:                                             ; preds = %3008
  %3013 = load i32, ptr %312, align 4
  %3014 = icmp ne i32 %3013, 0
  br i1 %3014, label %3015, label %3017

3015:                                             ; preds = %3012
  %3016 = load i32, ptr %309, align 4
  br label %3019

3017:                                             ; preds = %3012
  %3018 = load i32, ptr %308, align 4
  br label %3019

3019:                                             ; preds = %3017, %3015
  %3020 = phi i32 [ %3016, %3015 ], [ %3018, %3017 ]
  store i32 %3020, ptr %307, align 4
  br label %propagateFloat32NaN.exit28

3021:                                             ; preds = %3005
  %3022 = load i32, ptr %310, align 4
  %3023 = icmp ne i32 %3022, 0
  br i1 %3023, label %3024, label %3061

3024:                                             ; preds = %3021
  %3025 = load i32, ptr %313, align 4
  %3026 = load i32, ptr %312, align 4
  %3027 = icmp ne i32 %3026, 0
  %3028 = xor i1 %3027, true
  %3029 = zext i1 %3028 to i32
  %3030 = or i32 %3025, %3029
  %3031 = icmp ne i32 %3030, 0
  br i1 %3031, label %3032, label %3034

3032:                                             ; preds = %3024
  %3033 = load i32, ptr %308, align 4
  store i32 %3033, ptr %307, align 4
  br label %propagateFloat32NaN.exit28

3034:                                             ; preds = %3024
  br label %3035

3035:                                             ; preds = %3034, %3011
  %3036 = load i32, ptr %308, align 4
  %3037 = shl i32 %3036, 1
  %3038 = load i32, ptr %309, align 4
  %3039 = shl i32 %3038, 1
  %3040 = icmp ult i32 %3037, %3039
  br i1 %3040, label %3041, label %3043

3041:                                             ; preds = %3035
  %3042 = load i32, ptr %309, align 4
  store i32 %3042, ptr %307, align 4
  br label %propagateFloat32NaN.exit28

3043:                                             ; preds = %3035
  %3044 = load i32, ptr %309, align 4
  %3045 = shl i32 %3044, 1
  %3046 = load i32, ptr %308, align 4
  %3047 = shl i32 %3046, 1
  %3048 = icmp ult i32 %3045, %3047
  br i1 %3048, label %3049, label %3051

3049:                                             ; preds = %3043
  %3050 = load i32, ptr %308, align 4
  store i32 %3050, ptr %307, align 4
  br label %propagateFloat32NaN.exit28

3051:                                             ; preds = %3043
  %3052 = load i32, ptr %308, align 4
  %3053 = load i32, ptr %309, align 4
  %3054 = icmp ult i32 %3052, %3053
  br i1 %3054, label %3055, label %3057

3055:                                             ; preds = %3051
  %3056 = load i32, ptr %308, align 4
  br label %3059

3057:                                             ; preds = %3051
  %3058 = load i32, ptr %309, align 4
  br label %3059

3059:                                             ; preds = %3057, %3055
  %3060 = phi i32 [ %3056, %3055 ], [ %3058, %3057 ]
  store i32 %3060, ptr %307, align 4
  br label %propagateFloat32NaN.exit28

3061:                                             ; preds = %3021
  %3062 = load i32, ptr %309, align 4
  store i32 %3062, ptr %307, align 4
  br label %propagateFloat32NaN.exit28

propagateFloat32NaN.exit28:                       ; preds = %3019, %3032, %3041, %3049, %3059, %3061
  %3063 = load i32, ptr %307, align 4
  store i32 %3063, ptr %357, align 4
  br label %addFloat32Sigs.exit

3064:                                             ; preds = %2955
  %3065 = load i32, ptr %360, align 4
  store i32 %3065, ptr %314, align 4
  store i32 255, ptr %315, align 4
  store i32 0, ptr %316, align 4
  %3066 = load i32, ptr %314, align 4
  %3067 = shl i32 %3066, 31
  %3068 = load i32, ptr %315, align 4
  %3069 = shl i32 %3068, 23
  %3070 = add i32 %3067, %3069
  %3071 = load i32, ptr %316, align 4
  %3072 = add i32 %3070, %3071
  store i32 %3072, ptr %357, align 4
  br label %addFloat32Sigs.exit

3073:                                             ; preds = %2952
  %3074 = load i32, ptr %361, align 4
  %3075 = icmp eq i32 %3074, 0
  br i1 %3075, label %3076, label %3079

3076:                                             ; preds = %3073
  %3077 = load i32, ptr %367, align 4
  %3078 = add nsw i32 %3077, 1
  store i32 %3078, ptr %367, align 4
  br label %3082

3079:                                             ; preds = %3073
  %3080 = load i32, ptr %364, align 4
  %3081 = or i32 %3080, 536870912
  store i32 %3081, ptr %364, align 4
  br label %3082

3082:                                             ; preds = %3079, %3076
  %3083 = load i32, ptr %364, align 4
  %3084 = load i32, ptr %367, align 4
  %3085 = sub nsw i32 0, %3084
  store i32 %3083, ptr %317, align 4
  store i32 %3085, ptr %318, align 4
  store ptr %364, ptr %319, align 8
  %3086 = load i32, ptr %318, align 4
  %3087 = icmp eq i32 %3086, 0
  br i1 %3087, label %3088, label %3090

3088:                                             ; preds = %3082
  %3089 = load i32, ptr %317, align 4
  store i32 %3089, ptr %320, align 4
  br label %shift32RightJamming.exit27

3090:                                             ; preds = %3082
  %3091 = load i32, ptr %318, align 4
  %3092 = icmp slt i32 %3091, 32
  br i1 %3092, label %3093, label %3105

3093:                                             ; preds = %3090
  %3094 = load i32, ptr %317, align 4
  %3095 = load i32, ptr %318, align 4
  %3096 = lshr i32 %3094, %3095
  %3097 = load i32, ptr %317, align 4
  %3098 = load i32, ptr %318, align 4
  %3099 = sub nsw i32 0, %3098
  %3100 = and i32 %3099, 31
  %3101 = shl i32 %3097, %3100
  %3102 = icmp ne i32 %3101, 0
  %3103 = zext i1 %3102 to i32
  %3104 = or i32 %3096, %3103
  store i32 %3104, ptr %320, align 4
  br label %3109

3105:                                             ; preds = %3090
  %3106 = load i32, ptr %317, align 4
  %3107 = icmp ne i32 %3106, 0
  %3108 = zext i1 %3107 to i32
  store i32 %3108, ptr %320, align 4
  br label %3109

3109:                                             ; preds = %3105, %3093
  br label %shift32RightJamming.exit27

shift32RightJamming.exit27:                       ; preds = %3088, %3109
  %3110 = load i32, ptr %320, align 4
  %3111 = load ptr, ptr %319, align 8
  store i32 %3110, ptr %3111, align 4
  %3112 = load i32, ptr %362, align 4
  store i32 %3112, ptr %363, align 4
  br label %3251

3113:                                             ; preds = %2949
  %3114 = load i32, ptr %361, align 4
  %3115 = icmp eq i32 %3114, 255
  br i1 %3115, label %3116, label %3229

3116:                                             ; preds = %3113
  %3117 = load i32, ptr %364, align 4
  %3118 = load i32, ptr %365, align 4
  %3119 = or i32 %3117, %3118
  %3120 = icmp ne i32 %3119, 0
  br i1 %3120, label %3121, label %3227

3121:                                             ; preds = %3116
  %3122 = load i32, ptr %358, align 4
  %3123 = load i32, ptr %359, align 4
  store i32 %3122, ptr %327, align 4
  store i32 %3123, ptr %328, align 4
  %3124 = load i32, ptr %327, align 4
  store i32 %3124, ptr %321, align 4
  %3125 = load i32, ptr %321, align 4
  %3126 = shl i32 %3125, 1
  %3127 = icmp ult i32 -16777216, %3126
  %3128 = zext i1 %3127 to i32
  store i32 %3128, ptr %329, align 4
  %3129 = load i32, ptr %327, align 4
  store i32 %3129, ptr %322, align 4
  %3130 = load i32, ptr %322, align 4
  %3131 = lshr i32 %3130, 22
  %3132 = and i32 %3131, 511
  %3133 = icmp eq i32 %3132, 510
  br i1 %3133, label %3134, label %float32_is_signaling_nan.exit26

3134:                                             ; preds = %3121
  %3135 = load i32, ptr %322, align 4
  %3136 = and i32 %3135, 4194303
  %3137 = icmp ne i32 %3136, 0
  br label %float32_is_signaling_nan.exit26

float32_is_signaling_nan.exit26:                  ; preds = %3121, %3134
  %3138 = phi i1 [ false, %3121 ], [ %3137, %3134 ]
  %3139 = zext i1 %3138 to i32
  store i32 %3139, ptr %330, align 4
  %3140 = load i32, ptr %328, align 4
  store i32 %3140, ptr %323, align 4
  %3141 = load i32, ptr %323, align 4
  %3142 = shl i32 %3141, 1
  %3143 = icmp ult i32 -16777216, %3142
  %3144 = zext i1 %3143 to i32
  store i32 %3144, ptr %331, align 4
  %3145 = load i32, ptr %328, align 4
  store i32 %3145, ptr %324, align 4
  %3146 = load i32, ptr %324, align 4
  %3147 = lshr i32 %3146, 22
  %3148 = and i32 %3147, 511
  %3149 = icmp eq i32 %3148, 510
  br i1 %3149, label %3150, label %float32_is_signaling_nan.exit25

3150:                                             ; preds = %float32_is_signaling_nan.exit26
  %3151 = load i32, ptr %324, align 4
  %3152 = and i32 %3151, 4194303
  %3153 = icmp ne i32 %3152, 0
  br label %float32_is_signaling_nan.exit25

float32_is_signaling_nan.exit25:                  ; preds = %float32_is_signaling_nan.exit26, %3150
  %3154 = phi i1 [ false, %float32_is_signaling_nan.exit26 ], [ %3153, %3150 ]
  %3155 = zext i1 %3154 to i32
  store i32 %3155, ptr %332, align 4
  %3156 = load i32, ptr %327, align 4
  %3157 = or i32 %3156, 4194304
  store i32 %3157, ptr %327, align 4
  %3158 = load i32, ptr %328, align 4
  %3159 = or i32 %3158, 4194304
  store i32 %3159, ptr %328, align 4
  %3160 = load i32, ptr %330, align 4
  %3161 = load i32, ptr %332, align 4
  %3162 = or i32 %3160, %3161
  %3163 = icmp ne i32 %3162, 0
  br i1 %3163, label %3164, label %3168

3164:                                             ; preds = %float32_is_signaling_nan.exit25
  store i32 16, ptr %325, align 4
  %3165 = load i32, ptr %325, align 4
  %3166 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3167 = or i32 %3166, %3165
  store i32 %3167, ptr @movlite_inline_float_exception_flags, align 4
  br label %3168

3168:                                             ; preds = %3164, %float32_is_signaling_nan.exit25
  %3169 = load i32, ptr %330, align 4
  %3170 = icmp ne i32 %3169, 0
  br i1 %3170, label %3171, label %3184

3171:                                             ; preds = %3168
  %3172 = load i32, ptr %332, align 4
  %3173 = icmp ne i32 %3172, 0
  br i1 %3173, label %3174, label %3175

3174:                                             ; preds = %3171
  br label %3198

3175:                                             ; preds = %3171
  %3176 = load i32, ptr %331, align 4
  %3177 = icmp ne i32 %3176, 0
  br i1 %3177, label %3178, label %3180

3178:                                             ; preds = %3175
  %3179 = load i32, ptr %328, align 4
  br label %3182

3180:                                             ; preds = %3175
  %3181 = load i32, ptr %327, align 4
  br label %3182

3182:                                             ; preds = %3180, %3178
  %3183 = phi i32 [ %3179, %3178 ], [ %3181, %3180 ]
  store i32 %3183, ptr %326, align 4
  br label %propagateFloat32NaN.exit24

3184:                                             ; preds = %3168
  %3185 = load i32, ptr %329, align 4
  %3186 = icmp ne i32 %3185, 0
  br i1 %3186, label %3187, label %3224

3187:                                             ; preds = %3184
  %3188 = load i32, ptr %332, align 4
  %3189 = load i32, ptr %331, align 4
  %3190 = icmp ne i32 %3189, 0
  %3191 = xor i1 %3190, true
  %3192 = zext i1 %3191 to i32
  %3193 = or i32 %3188, %3192
  %3194 = icmp ne i32 %3193, 0
  br i1 %3194, label %3195, label %3197

3195:                                             ; preds = %3187
  %3196 = load i32, ptr %327, align 4
  store i32 %3196, ptr %326, align 4
  br label %propagateFloat32NaN.exit24

3197:                                             ; preds = %3187
  br label %3198

3198:                                             ; preds = %3197, %3174
  %3199 = load i32, ptr %327, align 4
  %3200 = shl i32 %3199, 1
  %3201 = load i32, ptr %328, align 4
  %3202 = shl i32 %3201, 1
  %3203 = icmp ult i32 %3200, %3202
  br i1 %3203, label %3204, label %3206

3204:                                             ; preds = %3198
  %3205 = load i32, ptr %328, align 4
  store i32 %3205, ptr %326, align 4
  br label %propagateFloat32NaN.exit24

3206:                                             ; preds = %3198
  %3207 = load i32, ptr %328, align 4
  %3208 = shl i32 %3207, 1
  %3209 = load i32, ptr %327, align 4
  %3210 = shl i32 %3209, 1
  %3211 = icmp ult i32 %3208, %3210
  br i1 %3211, label %3212, label %3214

3212:                                             ; preds = %3206
  %3213 = load i32, ptr %327, align 4
  store i32 %3213, ptr %326, align 4
  br label %propagateFloat32NaN.exit24

3214:                                             ; preds = %3206
  %3215 = load i32, ptr %327, align 4
  %3216 = load i32, ptr %328, align 4
  %3217 = icmp ult i32 %3215, %3216
  br i1 %3217, label %3218, label %3220

3218:                                             ; preds = %3214
  %3219 = load i32, ptr %327, align 4
  br label %3222

3220:                                             ; preds = %3214
  %3221 = load i32, ptr %328, align 4
  br label %3222

3222:                                             ; preds = %3220, %3218
  %3223 = phi i32 [ %3219, %3218 ], [ %3221, %3220 ]
  store i32 %3223, ptr %326, align 4
  br label %propagateFloat32NaN.exit24

3224:                                             ; preds = %3184
  %3225 = load i32, ptr %328, align 4
  store i32 %3225, ptr %326, align 4
  br label %propagateFloat32NaN.exit24

propagateFloat32NaN.exit24:                       ; preds = %3182, %3195, %3204, %3212, %3222, %3224
  %3226 = load i32, ptr %326, align 4
  store i32 %3226, ptr %357, align 4
  br label %addFloat32Sigs.exit

3227:                                             ; preds = %3116
  %3228 = load i32, ptr %358, align 4
  store i32 %3228, ptr %357, align 4
  br label %addFloat32Sigs.exit

3229:                                             ; preds = %3113
  %3230 = load i32, ptr %361, align 4
  %3231 = icmp eq i32 %3230, 0
  br i1 %3231, label %3232, label %3245

3232:                                             ; preds = %3229
  %3233 = load i32, ptr %360, align 4
  %3234 = load i32, ptr %364, align 4
  %3235 = load i32, ptr %365, align 4
  %3236 = add i32 %3234, %3235
  %3237 = lshr i32 %3236, 6
  store i32 %3233, ptr %333, align 4
  store i32 0, ptr %334, align 4
  store i32 %3237, ptr %335, align 4
  %3238 = load i32, ptr %333, align 4
  %3239 = shl i32 %3238, 31
  %3240 = load i32, ptr %334, align 4
  %3241 = shl i32 %3240, 23
  %3242 = add i32 %3239, %3241
  %3243 = load i32, ptr %335, align 4
  %3244 = add i32 %3242, %3243
  store i32 %3244, ptr %357, align 4
  br label %addFloat32Sigs.exit

3245:                                             ; preds = %3229
  %3246 = load i32, ptr %364, align 4
  %3247 = add i32 1073741824, %3246
  %3248 = load i32, ptr %365, align 4
  %3249 = add i32 %3247, %3248
  store i32 %3249, ptr %366, align 4
  %3250 = load i32, ptr %361, align 4
  store i32 %3250, ptr %363, align 4
  br label %3269

3251:                                             ; preds = %shift32RightJamming.exit27, %shift32RightJamming.exit31
  %3252 = load i32, ptr %364, align 4
  %3253 = or i32 %3252, 536870912
  store i32 %3253, ptr %364, align 4
  %3254 = load i32, ptr %364, align 4
  %3255 = load i32, ptr %365, align 4
  %3256 = add i32 %3254, %3255
  %3257 = shl i32 %3256, 1
  store i32 %3257, ptr %366, align 4
  %3258 = load i32, ptr %363, align 4
  %3259 = add nsw i32 %3258, -1
  store i32 %3259, ptr %363, align 4
  %3260 = load i32, ptr %366, align 4
  %3261 = icmp slt i32 %3260, 0
  br i1 %3261, label %3262, label %3268

3262:                                             ; preds = %3251
  %3263 = load i32, ptr %364, align 4
  %3264 = load i32, ptr %365, align 4
  %3265 = add i32 %3263, %3264
  store i32 %3265, ptr %366, align 4
  %3266 = load i32, ptr %363, align 4
  %3267 = add nsw i32 %3266, 1
  store i32 %3267, ptr %363, align 4
  br label %3268

3268:                                             ; preds = %3262, %3251
  br label %3269

3269:                                             ; preds = %3268, %3245
  %3270 = load i32, ptr %360, align 4
  %3271 = load i32, ptr %363, align 4
  %3272 = load i32, ptr %366, align 4
  store i32 %3270, ptr %349, align 4
  store i32 %3271, ptr %350, align 4
  store i32 %3272, ptr %351, align 4
  %3273 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %3273, ptr %352, align 4
  %3274 = load i32, ptr %352, align 4
  %3275 = icmp eq i32 %3274, 0
  %3276 = zext i1 %3275 to i32
  store i32 %3276, ptr %353, align 4
  store i32 64, ptr %354, align 4
  %3277 = load i32, ptr %353, align 4
  %3278 = icmp ne i32 %3277, 0
  br i1 %3278, label %3298, label %3279

3279:                                             ; preds = %3269
  %3280 = load i32, ptr %352, align 4
  %3281 = icmp eq i32 %3280, 1
  br i1 %3281, label %3282, label %3283

3282:                                             ; preds = %3279
  store i32 0, ptr %354, align 4
  br label %3297

3283:                                             ; preds = %3279
  store i32 127, ptr %354, align 4
  %3284 = load i32, ptr %349, align 4
  %3285 = icmp ne i32 %3284, 0
  br i1 %3285, label %3286, label %3291

3286:                                             ; preds = %3283
  %3287 = load i32, ptr %352, align 4
  %3288 = icmp eq i32 %3287, 3
  br i1 %3288, label %3289, label %3290

3289:                                             ; preds = %3286
  store i32 0, ptr %354, align 4
  br label %3290

3290:                                             ; preds = %3289, %3286
  br label %3296

3291:                                             ; preds = %3283
  %3292 = load i32, ptr %352, align 4
  %3293 = icmp eq i32 %3292, 2
  br i1 %3293, label %3294, label %3295

3294:                                             ; preds = %3291
  store i32 0, ptr %354, align 4
  br label %3295

3295:                                             ; preds = %3294, %3291
  br label %3296

3296:                                             ; preds = %3295, %3290
  br label %3297

3297:                                             ; preds = %3296, %3282
  br label %3298

3298:                                             ; preds = %3297, %3269
  %3299 = load i32, ptr %351, align 4
  %3300 = and i32 %3299, 127
  store i32 %3300, ptr %355, align 4
  %3301 = load i32, ptr %350, align 4
  %3302 = trunc i32 %3301 to i16
  %3303 = zext i16 %3302 to i32
  %3304 = icmp sle i32 253, %3303
  br i1 %3304, label %3305, label %3391

3305:                                             ; preds = %3298
  %3306 = load i32, ptr %350, align 4
  %3307 = icmp slt i32 253, %3306
  br i1 %3307, label %3316, label %3308

3308:                                             ; preds = %3305
  %3309 = load i32, ptr %350, align 4
  %3310 = icmp eq i32 %3309, 253
  br i1 %3310, label %3311, label %3332

3311:                                             ; preds = %3308
  %3312 = load i32, ptr %351, align 4
  %3313 = load i32, ptr %354, align 4
  %3314 = add i32 %3312, %3313
  %3315 = icmp slt i32 %3314, 0
  br i1 %3315, label %3316, label %3332

3316:                                             ; preds = %3311, %3305
  store i32 5, ptr %336, align 4
  %3317 = load i32, ptr %336, align 4
  %3318 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3319 = or i32 %3318, %3317
  store i32 %3319, ptr @movlite_inline_float_exception_flags, align 4
  %3320 = load i32, ptr %349, align 4
  store i32 %3320, ptr %337, align 4
  store i32 255, ptr %338, align 4
  store i32 0, ptr %339, align 4
  %3321 = load i32, ptr %337, align 4
  %3322 = shl i32 %3321, 31
  %3323 = load i32, ptr %338, align 4
  %3324 = shl i32 %3323, 23
  %3325 = add i32 %3322, %3324
  %3326 = load i32, ptr %339, align 4
  %3327 = add i32 %3325, %3326
  %3328 = load i32, ptr %354, align 4
  %3329 = icmp eq i32 %3328, 0
  %3330 = zext i1 %3329 to i32
  %3331 = sub i32 %3327, %3330
  store i32 %3331, ptr %348, align 4
  br label %roundAndPackFloat32.exit22

3332:                                             ; preds = %3311, %3308
  %3333 = load i32, ptr %350, align 4
  %3334 = icmp slt i32 %3333, 0
  br i1 %3334, label %3335, label %3390

3335:                                             ; preds = %3332
  %3336 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %3337 = icmp eq i32 %3336, 1
  br i1 %3337, label %3346, label %3338

3338:                                             ; preds = %3335
  %3339 = load i32, ptr %350, align 4
  %3340 = icmp slt i32 %3339, -1
  br i1 %3340, label %3346, label %3341

3341:                                             ; preds = %3338
  %3342 = load i32, ptr %351, align 4
  %3343 = load i32, ptr %354, align 4
  %3344 = add i32 %3342, %3343
  %3345 = icmp ult i32 %3344, -2147483648
  br label %3346

3346:                                             ; preds = %3341, %3338, %3335
  %3347 = phi i1 [ true, %3338 ], [ true, %3335 ], [ %3345, %3341 ]
  %3348 = zext i1 %3347 to i32
  store i32 %3348, ptr %356, align 4
  %3349 = load i32, ptr %351, align 4
  %3350 = load i32, ptr %350, align 4
  %3351 = sub nsw i32 0, %3350
  store i32 %3349, ptr %340, align 4
  store i32 %3351, ptr %341, align 4
  store ptr %351, ptr %342, align 8
  %3352 = load i32, ptr %341, align 4
  %3353 = icmp eq i32 %3352, 0
  br i1 %3353, label %3354, label %3356

3354:                                             ; preds = %3346
  %3355 = load i32, ptr %340, align 4
  store i32 %3355, ptr %343, align 4
  br label %shift32RightJamming.exit23

3356:                                             ; preds = %3346
  %3357 = load i32, ptr %341, align 4
  %3358 = icmp slt i32 %3357, 32
  br i1 %3358, label %3359, label %3371

3359:                                             ; preds = %3356
  %3360 = load i32, ptr %340, align 4
  %3361 = load i32, ptr %341, align 4
  %3362 = lshr i32 %3360, %3361
  %3363 = load i32, ptr %340, align 4
  %3364 = load i32, ptr %341, align 4
  %3365 = sub nsw i32 0, %3364
  %3366 = and i32 %3365, 31
  %3367 = shl i32 %3363, %3366
  %3368 = icmp ne i32 %3367, 0
  %3369 = zext i1 %3368 to i32
  %3370 = or i32 %3362, %3369
  store i32 %3370, ptr %343, align 4
  br label %3375

3371:                                             ; preds = %3356
  %3372 = load i32, ptr %340, align 4
  %3373 = icmp ne i32 %3372, 0
  %3374 = zext i1 %3373 to i32
  store i32 %3374, ptr %343, align 4
  br label %3375

3375:                                             ; preds = %3371, %3359
  br label %shift32RightJamming.exit23

shift32RightJamming.exit23:                       ; preds = %3354, %3375
  %3376 = load i32, ptr %343, align 4
  %3377 = load ptr, ptr %342, align 8
  store i32 %3376, ptr %3377, align 4
  store i32 0, ptr %350, align 4
  %3378 = load i32, ptr %351, align 4
  %3379 = and i32 %3378, 127
  store i32 %3379, ptr %355, align 4
  %3380 = load i32, ptr %356, align 4
  %3381 = icmp ne i32 %3380, 0
  br i1 %3381, label %3382, label %3389

3382:                                             ; preds = %shift32RightJamming.exit23
  %3383 = load i32, ptr %355, align 4
  %3384 = icmp ne i32 %3383, 0
  br i1 %3384, label %3385, label %3389

3385:                                             ; preds = %3382
  store i32 2, ptr %344, align 4
  %3386 = load i32, ptr %344, align 4
  %3387 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3388 = or i32 %3387, %3386
  store i32 %3388, ptr @movlite_inline_float_exception_flags, align 4
  br label %3389

3389:                                             ; preds = %3385, %3382, %shift32RightJamming.exit23
  br label %3390

3390:                                             ; preds = %3389, %3332
  br label %3391

3391:                                             ; preds = %3390, %3298
  %3392 = load i32, ptr %355, align 4
  %3393 = icmp ne i32 %3392, 0
  br i1 %3393, label %3394, label %3397

3394:                                             ; preds = %3391
  %3395 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3396 = or i32 %3395, 1
  store i32 %3396, ptr @movlite_inline_float_exception_flags, align 4
  br label %3397

3397:                                             ; preds = %3394, %3391
  %3398 = load i32, ptr %351, align 4
  %3399 = load i32, ptr %354, align 4
  %3400 = add i32 %3398, %3399
  %3401 = lshr i32 %3400, 7
  store i32 %3401, ptr %351, align 4
  %3402 = load i32, ptr %355, align 4
  %3403 = xor i32 %3402, 64
  %3404 = icmp eq i32 %3403, 0
  %3405 = zext i1 %3404 to i32
  %3406 = load i32, ptr %353, align 4
  %3407 = and i32 %3405, %3406
  %3408 = xor i32 %3407, -1
  %3409 = load i32, ptr %351, align 4
  %3410 = and i32 %3409, %3408
  store i32 %3410, ptr %351, align 4
  %3411 = load i32, ptr %351, align 4
  %3412 = icmp eq i32 %3411, 0
  br i1 %3412, label %3413, label %3414

3413:                                             ; preds = %3397
  store i32 0, ptr %350, align 4
  br label %3414

3414:                                             ; preds = %3413, %3397
  %3415 = load i32, ptr %349, align 4
  %3416 = load i32, ptr %350, align 4
  %3417 = load i32, ptr %351, align 4
  store i32 %3415, ptr %345, align 4
  store i32 %3416, ptr %346, align 4
  store i32 %3417, ptr %347, align 4
  %3418 = load i32, ptr %345, align 4
  %3419 = shl i32 %3418, 31
  %3420 = load i32, ptr %346, align 4
  %3421 = shl i32 %3420, 23
  %3422 = add i32 %3419, %3421
  %3423 = load i32, ptr %347, align 4
  %3424 = add i32 %3422, %3423
  store i32 %3424, ptr %348, align 4
  br label %roundAndPackFloat32.exit22

roundAndPackFloat32.exit22:                       ; preds = %3316, %3414
  %3425 = load i32, ptr %348, align 4
  store i32 %3425, ptr %357, align 4
  br label %addFloat32Sigs.exit

addFloat32Sigs.exit:                              ; preds = %propagateFloat32NaN.exit32, %2908, %propagateFloat32NaN.exit28, %3064, %propagateFloat32NaN.exit24, %3227, %3232, %roundAndPackFloat32.exit22
  %3426 = load i32, ptr %357, align 4
  store i32 %3426, ptr %368, align 4
  br label %float32_sub.exit

float32_sub.exit:                                 ; preds = %subFloat32Sigs.exit, %addFloat32Sigs.exit
  %3427 = load i32, ptr %368, align 4
  %3428 = bitcast i32 %3427 to float
  store float %3428, ptr %689, align 4
  %3429 = load i32, ptr %687, align 4
  %3430 = load i32, ptr %688, align 4
  %3431 = load i32, ptr %689, align 4
  %3432 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %3429, i32 noundef %3430, i32 noundef %3431)
  %3433 = load float, ptr %687, align 4
  %3434 = load float, ptr %688, align 4
  %3435 = bitcast float %3433 to i32
  %3436 = bitcast float %3434 to i32
  store i32 %3435, ptr %463, align 4
  store i32 %3436, ptr %464, align 4
  %3437 = load i32, ptr %463, align 4
  store i32 %3437, ptr %373, align 4
  %3438 = load i32, ptr %373, align 4
  %3439 = and i32 %3438, 8388607
  store i32 %3439, ptr %471, align 4
  %3440 = load i32, ptr %463, align 4
  store i32 %3440, ptr %374, align 4
  %3441 = load i32, ptr %374, align 4
  %3442 = lshr i32 %3441, 23
  %3443 = and i32 %3442, 255
  store i32 %3443, ptr %468, align 4
  %3444 = load i32, ptr %463, align 4
  store i32 %3444, ptr %375, align 4
  %3445 = load i32, ptr %375, align 4
  %3446 = lshr i32 %3445, 31
  store i32 %3446, ptr %465, align 4
  %3447 = load i32, ptr %464, align 4
  store i32 %3447, ptr %376, align 4
  %3448 = load i32, ptr %376, align 4
  %3449 = and i32 %3448, 8388607
  store i32 %3449, ptr %472, align 4
  %3450 = load i32, ptr %464, align 4
  store i32 %3450, ptr %377, align 4
  %3451 = load i32, ptr %377, align 4
  %3452 = lshr i32 %3451, 23
  %3453 = and i32 %3452, 255
  store i32 %3453, ptr %469, align 4
  %3454 = load i32, ptr %464, align 4
  store i32 %3454, ptr %378, align 4
  %3455 = load i32, ptr %378, align 4
  %3456 = lshr i32 %3455, 31
  store i32 %3456, ptr %466, align 4
  %3457 = load i32, ptr %465, align 4
  %3458 = load i32, ptr %466, align 4
  %3459 = xor i32 %3457, %3458
  store i32 %3459, ptr %467, align 4
  %3460 = load i32, ptr %468, align 4
  %3461 = icmp eq i32 %3460, 255
  br i1 %3461, label %3462, label %3595

3462:                                             ; preds = %float32_sub.exit
  %3463 = load i32, ptr %471, align 4
  %3464 = icmp ne i32 %3463, 0
  br i1 %3464, label %3471, label %3465

3465:                                             ; preds = %3462
  %3466 = load i32, ptr %469, align 4
  %3467 = icmp eq i32 %3466, 255
  br i1 %3467, label %3468, label %3577

3468:                                             ; preds = %3465
  %3469 = load i32, ptr %472, align 4
  %3470 = icmp ne i32 %3469, 0
  br i1 %3470, label %3471, label %3577

3471:                                             ; preds = %3468, %3462
  %3472 = load i32, ptr %463, align 4
  %3473 = load i32, ptr %464, align 4
  store i32 %3472, ptr %385, align 4
  store i32 %3473, ptr %386, align 4
  %3474 = load i32, ptr %385, align 4
  store i32 %3474, ptr %379, align 4
  %3475 = load i32, ptr %379, align 4
  %3476 = shl i32 %3475, 1
  %3477 = icmp ult i32 -16777216, %3476
  %3478 = zext i1 %3477 to i32
  store i32 %3478, ptr %387, align 4
  %3479 = load i32, ptr %385, align 4
  store i32 %3479, ptr %380, align 4
  %3480 = load i32, ptr %380, align 4
  %3481 = lshr i32 %3480, 22
  %3482 = and i32 %3481, 511
  %3483 = icmp eq i32 %3482, 510
  br i1 %3483, label %3484, label %float32_is_signaling_nan.exit21

3484:                                             ; preds = %3471
  %3485 = load i32, ptr %380, align 4
  %3486 = and i32 %3485, 4194303
  %3487 = icmp ne i32 %3486, 0
  br label %float32_is_signaling_nan.exit21

float32_is_signaling_nan.exit21:                  ; preds = %3471, %3484
  %3488 = phi i1 [ false, %3471 ], [ %3487, %3484 ]
  %3489 = zext i1 %3488 to i32
  store i32 %3489, ptr %388, align 4
  %3490 = load i32, ptr %386, align 4
  store i32 %3490, ptr %381, align 4
  %3491 = load i32, ptr %381, align 4
  %3492 = shl i32 %3491, 1
  %3493 = icmp ult i32 -16777216, %3492
  %3494 = zext i1 %3493 to i32
  store i32 %3494, ptr %389, align 4
  %3495 = load i32, ptr %386, align 4
  store i32 %3495, ptr %382, align 4
  %3496 = load i32, ptr %382, align 4
  %3497 = lshr i32 %3496, 22
  %3498 = and i32 %3497, 511
  %3499 = icmp eq i32 %3498, 510
  br i1 %3499, label %3500, label %float32_is_signaling_nan.exit20

3500:                                             ; preds = %float32_is_signaling_nan.exit21
  %3501 = load i32, ptr %382, align 4
  %3502 = and i32 %3501, 4194303
  %3503 = icmp ne i32 %3502, 0
  br label %float32_is_signaling_nan.exit20

float32_is_signaling_nan.exit20:                  ; preds = %float32_is_signaling_nan.exit21, %3500
  %3504 = phi i1 [ false, %float32_is_signaling_nan.exit21 ], [ %3503, %3500 ]
  %3505 = zext i1 %3504 to i32
  store i32 %3505, ptr %390, align 4
  %3506 = load i32, ptr %385, align 4
  %3507 = or i32 %3506, 4194304
  store i32 %3507, ptr %385, align 4
  %3508 = load i32, ptr %386, align 4
  %3509 = or i32 %3508, 4194304
  store i32 %3509, ptr %386, align 4
  %3510 = load i32, ptr %388, align 4
  %3511 = load i32, ptr %390, align 4
  %3512 = or i32 %3510, %3511
  %3513 = icmp ne i32 %3512, 0
  br i1 %3513, label %3514, label %3518

3514:                                             ; preds = %float32_is_signaling_nan.exit20
  store i32 16, ptr %383, align 4
  %3515 = load i32, ptr %383, align 4
  %3516 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3517 = or i32 %3516, %3515
  store i32 %3517, ptr @movlite_inline_float_exception_flags, align 4
  br label %3518

3518:                                             ; preds = %3514, %float32_is_signaling_nan.exit20
  %3519 = load i32, ptr %388, align 4
  %3520 = icmp ne i32 %3519, 0
  br i1 %3520, label %3521, label %3534

3521:                                             ; preds = %3518
  %3522 = load i32, ptr %390, align 4
  %3523 = icmp ne i32 %3522, 0
  br i1 %3523, label %3524, label %3525

3524:                                             ; preds = %3521
  br label %3548

3525:                                             ; preds = %3521
  %3526 = load i32, ptr %389, align 4
  %3527 = icmp ne i32 %3526, 0
  br i1 %3527, label %3528, label %3530

3528:                                             ; preds = %3525
  %3529 = load i32, ptr %386, align 4
  br label %3532

3530:                                             ; preds = %3525
  %3531 = load i32, ptr %385, align 4
  br label %3532

3532:                                             ; preds = %3530, %3528
  %3533 = phi i32 [ %3529, %3528 ], [ %3531, %3530 ]
  store i32 %3533, ptr %384, align 4
  br label %propagateFloat32NaN.exit19

3534:                                             ; preds = %3518
  %3535 = load i32, ptr %387, align 4
  %3536 = icmp ne i32 %3535, 0
  br i1 %3536, label %3537, label %3574

3537:                                             ; preds = %3534
  %3538 = load i32, ptr %390, align 4
  %3539 = load i32, ptr %389, align 4
  %3540 = icmp ne i32 %3539, 0
  %3541 = xor i1 %3540, true
  %3542 = zext i1 %3541 to i32
  %3543 = or i32 %3538, %3542
  %3544 = icmp ne i32 %3543, 0
  br i1 %3544, label %3545, label %3547

3545:                                             ; preds = %3537
  %3546 = load i32, ptr %385, align 4
  store i32 %3546, ptr %384, align 4
  br label %propagateFloat32NaN.exit19

3547:                                             ; preds = %3537
  br label %3548

3548:                                             ; preds = %3547, %3524
  %3549 = load i32, ptr %385, align 4
  %3550 = shl i32 %3549, 1
  %3551 = load i32, ptr %386, align 4
  %3552 = shl i32 %3551, 1
  %3553 = icmp ult i32 %3550, %3552
  br i1 %3553, label %3554, label %3556

3554:                                             ; preds = %3548
  %3555 = load i32, ptr %386, align 4
  store i32 %3555, ptr %384, align 4
  br label %propagateFloat32NaN.exit19

3556:                                             ; preds = %3548
  %3557 = load i32, ptr %386, align 4
  %3558 = shl i32 %3557, 1
  %3559 = load i32, ptr %385, align 4
  %3560 = shl i32 %3559, 1
  %3561 = icmp ult i32 %3558, %3560
  br i1 %3561, label %3562, label %3564

3562:                                             ; preds = %3556
  %3563 = load i32, ptr %385, align 4
  store i32 %3563, ptr %384, align 4
  br label %propagateFloat32NaN.exit19

3564:                                             ; preds = %3556
  %3565 = load i32, ptr %385, align 4
  %3566 = load i32, ptr %386, align 4
  %3567 = icmp ult i32 %3565, %3566
  br i1 %3567, label %3568, label %3570

3568:                                             ; preds = %3564
  %3569 = load i32, ptr %385, align 4
  br label %3572

3570:                                             ; preds = %3564
  %3571 = load i32, ptr %386, align 4
  br label %3572

3572:                                             ; preds = %3570, %3568
  %3573 = phi i32 [ %3569, %3568 ], [ %3571, %3570 ]
  store i32 %3573, ptr %384, align 4
  br label %propagateFloat32NaN.exit19

3574:                                             ; preds = %3534
  %3575 = load i32, ptr %386, align 4
  store i32 %3575, ptr %384, align 4
  br label %propagateFloat32NaN.exit19

propagateFloat32NaN.exit19:                       ; preds = %3532, %3545, %3554, %3562, %3572, %3574
  %3576 = load i32, ptr %384, align 4
  store i32 %3576, ptr %462, align 4
  br label %float32_mul.exit

3577:                                             ; preds = %3468, %3465
  %3578 = load i32, ptr %469, align 4
  %3579 = load i32, ptr %472, align 4
  %3580 = or i32 %3578, %3579
  %3581 = icmp eq i32 %3580, 0
  br i1 %3581, label %3582, label %3586

3582:                                             ; preds = %3577
  store i32 16, ptr %391, align 4
  %3583 = load i32, ptr %391, align 4
  %3584 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3585 = or i32 %3584, %3583
  store i32 %3585, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %462, align 4
  br label %float32_mul.exit

3586:                                             ; preds = %3577
  %3587 = load i32, ptr %467, align 4
  store i32 %3587, ptr %392, align 4
  store i32 255, ptr %393, align 4
  store i32 0, ptr %394, align 4
  %3588 = load i32, ptr %392, align 4
  %3589 = shl i32 %3588, 31
  %3590 = load i32, ptr %393, align 4
  %3591 = shl i32 %3590, 23
  %3592 = add i32 %3589, %3591
  %3593 = load i32, ptr %394, align 4
  %3594 = add i32 %3592, %3593
  store i32 %3594, ptr %462, align 4
  br label %float32_mul.exit

3595:                                             ; preds = %float32_sub.exit
  %3596 = load i32, ptr %469, align 4
  %3597 = icmp eq i32 %3596, 255
  br i1 %3597, label %3598, label %3725

3598:                                             ; preds = %3595
  %3599 = load i32, ptr %472, align 4
  %3600 = icmp ne i32 %3599, 0
  br i1 %3600, label %3601, label %3707

3601:                                             ; preds = %3598
  %3602 = load i32, ptr %463, align 4
  %3603 = load i32, ptr %464, align 4
  store i32 %3602, ptr %401, align 4
  store i32 %3603, ptr %402, align 4
  %3604 = load i32, ptr %401, align 4
  store i32 %3604, ptr %395, align 4
  %3605 = load i32, ptr %395, align 4
  %3606 = shl i32 %3605, 1
  %3607 = icmp ult i32 -16777216, %3606
  %3608 = zext i1 %3607 to i32
  store i32 %3608, ptr %403, align 4
  %3609 = load i32, ptr %401, align 4
  store i32 %3609, ptr %396, align 4
  %3610 = load i32, ptr %396, align 4
  %3611 = lshr i32 %3610, 22
  %3612 = and i32 %3611, 511
  %3613 = icmp eq i32 %3612, 510
  br i1 %3613, label %3614, label %float32_is_signaling_nan.exit18

3614:                                             ; preds = %3601
  %3615 = load i32, ptr %396, align 4
  %3616 = and i32 %3615, 4194303
  %3617 = icmp ne i32 %3616, 0
  br label %float32_is_signaling_nan.exit18

float32_is_signaling_nan.exit18:                  ; preds = %3601, %3614
  %3618 = phi i1 [ false, %3601 ], [ %3617, %3614 ]
  %3619 = zext i1 %3618 to i32
  store i32 %3619, ptr %404, align 4
  %3620 = load i32, ptr %402, align 4
  store i32 %3620, ptr %397, align 4
  %3621 = load i32, ptr %397, align 4
  %3622 = shl i32 %3621, 1
  %3623 = icmp ult i32 -16777216, %3622
  %3624 = zext i1 %3623 to i32
  store i32 %3624, ptr %405, align 4
  %3625 = load i32, ptr %402, align 4
  store i32 %3625, ptr %398, align 4
  %3626 = load i32, ptr %398, align 4
  %3627 = lshr i32 %3626, 22
  %3628 = and i32 %3627, 511
  %3629 = icmp eq i32 %3628, 510
  br i1 %3629, label %3630, label %float32_is_signaling_nan.exit17

3630:                                             ; preds = %float32_is_signaling_nan.exit18
  %3631 = load i32, ptr %398, align 4
  %3632 = and i32 %3631, 4194303
  %3633 = icmp ne i32 %3632, 0
  br label %float32_is_signaling_nan.exit17

float32_is_signaling_nan.exit17:                  ; preds = %float32_is_signaling_nan.exit18, %3630
  %3634 = phi i1 [ false, %float32_is_signaling_nan.exit18 ], [ %3633, %3630 ]
  %3635 = zext i1 %3634 to i32
  store i32 %3635, ptr %406, align 4
  %3636 = load i32, ptr %401, align 4
  %3637 = or i32 %3636, 4194304
  store i32 %3637, ptr %401, align 4
  %3638 = load i32, ptr %402, align 4
  %3639 = or i32 %3638, 4194304
  store i32 %3639, ptr %402, align 4
  %3640 = load i32, ptr %404, align 4
  %3641 = load i32, ptr %406, align 4
  %3642 = or i32 %3640, %3641
  %3643 = icmp ne i32 %3642, 0
  br i1 %3643, label %3644, label %3648

3644:                                             ; preds = %float32_is_signaling_nan.exit17
  store i32 16, ptr %399, align 4
  %3645 = load i32, ptr %399, align 4
  %3646 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3647 = or i32 %3646, %3645
  store i32 %3647, ptr @movlite_inline_float_exception_flags, align 4
  br label %3648

3648:                                             ; preds = %3644, %float32_is_signaling_nan.exit17
  %3649 = load i32, ptr %404, align 4
  %3650 = icmp ne i32 %3649, 0
  br i1 %3650, label %3651, label %3664

3651:                                             ; preds = %3648
  %3652 = load i32, ptr %406, align 4
  %3653 = icmp ne i32 %3652, 0
  br i1 %3653, label %3654, label %3655

3654:                                             ; preds = %3651
  br label %3678

3655:                                             ; preds = %3651
  %3656 = load i32, ptr %405, align 4
  %3657 = icmp ne i32 %3656, 0
  br i1 %3657, label %3658, label %3660

3658:                                             ; preds = %3655
  %3659 = load i32, ptr %402, align 4
  br label %3662

3660:                                             ; preds = %3655
  %3661 = load i32, ptr %401, align 4
  br label %3662

3662:                                             ; preds = %3660, %3658
  %3663 = phi i32 [ %3659, %3658 ], [ %3661, %3660 ]
  store i32 %3663, ptr %400, align 4
  br label %propagateFloat32NaN.exit16

3664:                                             ; preds = %3648
  %3665 = load i32, ptr %403, align 4
  %3666 = icmp ne i32 %3665, 0
  br i1 %3666, label %3667, label %3704

3667:                                             ; preds = %3664
  %3668 = load i32, ptr %406, align 4
  %3669 = load i32, ptr %405, align 4
  %3670 = icmp ne i32 %3669, 0
  %3671 = xor i1 %3670, true
  %3672 = zext i1 %3671 to i32
  %3673 = or i32 %3668, %3672
  %3674 = icmp ne i32 %3673, 0
  br i1 %3674, label %3675, label %3677

3675:                                             ; preds = %3667
  %3676 = load i32, ptr %401, align 4
  store i32 %3676, ptr %400, align 4
  br label %propagateFloat32NaN.exit16

3677:                                             ; preds = %3667
  br label %3678

3678:                                             ; preds = %3677, %3654
  %3679 = load i32, ptr %401, align 4
  %3680 = shl i32 %3679, 1
  %3681 = load i32, ptr %402, align 4
  %3682 = shl i32 %3681, 1
  %3683 = icmp ult i32 %3680, %3682
  br i1 %3683, label %3684, label %3686

3684:                                             ; preds = %3678
  %3685 = load i32, ptr %402, align 4
  store i32 %3685, ptr %400, align 4
  br label %propagateFloat32NaN.exit16

3686:                                             ; preds = %3678
  %3687 = load i32, ptr %402, align 4
  %3688 = shl i32 %3687, 1
  %3689 = load i32, ptr %401, align 4
  %3690 = shl i32 %3689, 1
  %3691 = icmp ult i32 %3688, %3690
  br i1 %3691, label %3692, label %3694

3692:                                             ; preds = %3686
  %3693 = load i32, ptr %401, align 4
  store i32 %3693, ptr %400, align 4
  br label %propagateFloat32NaN.exit16

3694:                                             ; preds = %3686
  %3695 = load i32, ptr %401, align 4
  %3696 = load i32, ptr %402, align 4
  %3697 = icmp ult i32 %3695, %3696
  br i1 %3697, label %3698, label %3700

3698:                                             ; preds = %3694
  %3699 = load i32, ptr %401, align 4
  br label %3702

3700:                                             ; preds = %3694
  %3701 = load i32, ptr %402, align 4
  br label %3702

3702:                                             ; preds = %3700, %3698
  %3703 = phi i32 [ %3699, %3698 ], [ %3701, %3700 ]
  store i32 %3703, ptr %400, align 4
  br label %propagateFloat32NaN.exit16

3704:                                             ; preds = %3664
  %3705 = load i32, ptr %402, align 4
  store i32 %3705, ptr %400, align 4
  br label %propagateFloat32NaN.exit16

propagateFloat32NaN.exit16:                       ; preds = %3662, %3675, %3684, %3692, %3702, %3704
  %3706 = load i32, ptr %400, align 4
  store i32 %3706, ptr %462, align 4
  br label %float32_mul.exit

3707:                                             ; preds = %3598
  %3708 = load i32, ptr %468, align 4
  %3709 = load i32, ptr %471, align 4
  %3710 = or i32 %3708, %3709
  %3711 = icmp eq i32 %3710, 0
  br i1 %3711, label %3712, label %3716

3712:                                             ; preds = %3707
  store i32 16, ptr %407, align 4
  %3713 = load i32, ptr %407, align 4
  %3714 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3715 = or i32 %3714, %3713
  store i32 %3715, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %462, align 4
  br label %float32_mul.exit

3716:                                             ; preds = %3707
  %3717 = load i32, ptr %467, align 4
  store i32 %3717, ptr %408, align 4
  store i32 255, ptr %409, align 4
  store i32 0, ptr %410, align 4
  %3718 = load i32, ptr %408, align 4
  %3719 = shl i32 %3718, 31
  %3720 = load i32, ptr %409, align 4
  %3721 = shl i32 %3720, 23
  %3722 = add i32 %3719, %3721
  %3723 = load i32, ptr %410, align 4
  %3724 = add i32 %3722, %3723
  store i32 %3724, ptr %462, align 4
  br label %float32_mul.exit

3725:                                             ; preds = %3595
  %3726 = load i32, ptr %468, align 4
  %3727 = icmp eq i32 %3726, 0
  br i1 %3727, label %3728, label %3774

3728:                                             ; preds = %3725
  %3729 = load i32, ptr %471, align 4
  %3730 = icmp eq i32 %3729, 0
  br i1 %3730, label %3731, label %3740

3731:                                             ; preds = %3728
  %3732 = load i32, ptr %467, align 4
  store i32 %3732, ptr %411, align 4
  store i32 0, ptr %412, align 4
  store i32 0, ptr %413, align 4
  %3733 = load i32, ptr %411, align 4
  %3734 = shl i32 %3733, 31
  %3735 = load i32, ptr %412, align 4
  %3736 = shl i32 %3735, 23
  %3737 = add i32 %3734, %3736
  %3738 = load i32, ptr %413, align 4
  %3739 = add i32 %3737, %3738
  store i32 %3739, ptr %462, align 4
  br label %float32_mul.exit

3740:                                             ; preds = %3728
  %3741 = load i32, ptr %471, align 4
  store i32 %3741, ptr %416, align 4
  store ptr %468, ptr %417, align 8
  store ptr %471, ptr %418, align 8
  %3742 = load i32, ptr %416, align 4
  store i32 %3742, ptr %414, align 4
  store i32 0, ptr %415, align 4
  %3743 = load i32, ptr %414, align 4
  %3744 = icmp ult i32 %3743, 65536
  br i1 %3744, label %3745, label %3750

3745:                                             ; preds = %3740
  %3746 = load i32, ptr %415, align 4
  %3747 = add nsw i32 %3746, 16
  store i32 %3747, ptr %415, align 4
  %3748 = load i32, ptr %414, align 4
  %3749 = shl i32 %3748, 16
  store i32 %3749, ptr %414, align 4
  br label %3750

3750:                                             ; preds = %3745, %3740
  %3751 = load i32, ptr %414, align 4
  %3752 = icmp ult i32 %3751, 16777216
  br i1 %3752, label %3753, label %countLeadingZeros32.exit15

3753:                                             ; preds = %3750
  %3754 = load i32, ptr %415, align 4
  %3755 = add nsw i32 %3754, 8
  store i32 %3755, ptr %415, align 4
  %3756 = load i32, ptr %414, align 4
  %3757 = shl i32 %3756, 8
  store i32 %3757, ptr %414, align 4
  br label %countLeadingZeros32.exit15

countLeadingZeros32.exit15:                       ; preds = %3750, %3753
  %3758 = load i32, ptr %414, align 4
  %3759 = lshr i32 %3758, 24
  %3760 = zext i32 %3759 to i64
  %3761 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %3760
  %3762 = load i32, ptr %3761, align 4
  %3763 = load i32, ptr %415, align 4
  %3764 = add nsw i32 %3763, %3762
  store i32 %3764, ptr %415, align 4
  %3765 = load i32, ptr %415, align 4
  %3766 = sub nsw i32 %3765, 8
  store i32 %3766, ptr %419, align 4
  %3767 = load i32, ptr %416, align 4
  %3768 = load i32, ptr %419, align 4
  %3769 = shl i32 %3767, %3768
  %3770 = load ptr, ptr %418, align 8
  store i32 %3769, ptr %3770, align 4
  %3771 = load i32, ptr %419, align 4
  %3772 = sub nsw i32 1, %3771
  %3773 = load ptr, ptr %417, align 8
  store i32 %3772, ptr %3773, align 4
  br label %3774

3774:                                             ; preds = %countLeadingZeros32.exit15, %3725
  %3775 = load i32, ptr %469, align 4
  %3776 = icmp eq i32 %3775, 0
  br i1 %3776, label %3777, label %3823

3777:                                             ; preds = %3774
  %3778 = load i32, ptr %472, align 4
  %3779 = icmp eq i32 %3778, 0
  br i1 %3779, label %3780, label %3789

3780:                                             ; preds = %3777
  %3781 = load i32, ptr %467, align 4
  store i32 %3781, ptr %420, align 4
  store i32 0, ptr %421, align 4
  store i32 0, ptr %422, align 4
  %3782 = load i32, ptr %420, align 4
  %3783 = shl i32 %3782, 31
  %3784 = load i32, ptr %421, align 4
  %3785 = shl i32 %3784, 23
  %3786 = add i32 %3783, %3785
  %3787 = load i32, ptr %422, align 4
  %3788 = add i32 %3786, %3787
  store i32 %3788, ptr %462, align 4
  br label %float32_mul.exit

3789:                                             ; preds = %3777
  %3790 = load i32, ptr %472, align 4
  store i32 %3790, ptr %425, align 4
  store ptr %469, ptr %426, align 8
  store ptr %472, ptr %427, align 8
  %3791 = load i32, ptr %425, align 4
  store i32 %3791, ptr %423, align 4
  store i32 0, ptr %424, align 4
  %3792 = load i32, ptr %423, align 4
  %3793 = icmp ult i32 %3792, 65536
  br i1 %3793, label %3794, label %3799

3794:                                             ; preds = %3789
  %3795 = load i32, ptr %424, align 4
  %3796 = add nsw i32 %3795, 16
  store i32 %3796, ptr %424, align 4
  %3797 = load i32, ptr %423, align 4
  %3798 = shl i32 %3797, 16
  store i32 %3798, ptr %423, align 4
  br label %3799

3799:                                             ; preds = %3794, %3789
  %3800 = load i32, ptr %423, align 4
  %3801 = icmp ult i32 %3800, 16777216
  br i1 %3801, label %3802, label %countLeadingZeros32.exit14

3802:                                             ; preds = %3799
  %3803 = load i32, ptr %424, align 4
  %3804 = add nsw i32 %3803, 8
  store i32 %3804, ptr %424, align 4
  %3805 = load i32, ptr %423, align 4
  %3806 = shl i32 %3805, 8
  store i32 %3806, ptr %423, align 4
  br label %countLeadingZeros32.exit14

countLeadingZeros32.exit14:                       ; preds = %3799, %3802
  %3807 = load i32, ptr %423, align 4
  %3808 = lshr i32 %3807, 24
  %3809 = zext i32 %3808 to i64
  %3810 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %3809
  %3811 = load i32, ptr %3810, align 4
  %3812 = load i32, ptr %424, align 4
  %3813 = add nsw i32 %3812, %3811
  store i32 %3813, ptr %424, align 4
  %3814 = load i32, ptr %424, align 4
  %3815 = sub nsw i32 %3814, 8
  store i32 %3815, ptr %428, align 4
  %3816 = load i32, ptr %425, align 4
  %3817 = load i32, ptr %428, align 4
  %3818 = shl i32 %3816, %3817
  %3819 = load ptr, ptr %427, align 8
  store i32 %3818, ptr %3819, align 4
  %3820 = load i32, ptr %428, align 4
  %3821 = sub nsw i32 1, %3820
  %3822 = load ptr, ptr %426, align 8
  store i32 %3821, ptr %3822, align 4
  br label %3823

3823:                                             ; preds = %countLeadingZeros32.exit14, %3774
  %3824 = load i32, ptr %468, align 4
  %3825 = load i32, ptr %469, align 4
  %3826 = add nsw i32 %3824, %3825
  %3827 = sub nsw i32 %3826, 127
  store i32 %3827, ptr %470, align 4
  %3828 = load i32, ptr %471, align 4
  %3829 = or i32 %3828, 8388608
  %3830 = shl i32 %3829, 7
  store i32 %3830, ptr %471, align 4
  %3831 = load i32, ptr %472, align 4
  %3832 = or i32 %3831, 8388608
  %3833 = shl i32 %3832, 8
  store i32 %3833, ptr %472, align 4
  %3834 = load i32, ptr %471, align 4
  %3835 = load i32, ptr %472, align 4
  store i32 %3834, ptr %429, align 4
  store i32 %3835, ptr %430, align 4
  store ptr %473, ptr %431, align 8
  store ptr %474, ptr %432, align 8
  %3836 = load i32, ptr %429, align 4
  %3837 = trunc i32 %3836 to i16
  store i16 %3837, ptr %434, align 2
  %3838 = load i32, ptr %429, align 4
  %3839 = lshr i32 %3838, 16
  %3840 = trunc i32 %3839 to i16
  store i16 %3840, ptr %433, align 2
  %3841 = load i32, ptr %430, align 4
  %3842 = trunc i32 %3841 to i16
  store i16 %3842, ptr %436, align 2
  %3843 = load i32, ptr %430, align 4
  %3844 = lshr i32 %3843, 16
  %3845 = trunc i32 %3844 to i16
  store i16 %3845, ptr %435, align 2
  %3846 = load i16, ptr %434, align 2
  %3847 = zext i16 %3846 to i32
  %3848 = load i16, ptr %436, align 2
  %3849 = zext i16 %3848 to i32
  %3850 = mul i32 %3847, %3849
  store i32 %3850, ptr %440, align 4
  %3851 = load i16, ptr %434, align 2
  %3852 = zext i16 %3851 to i32
  %3853 = load i16, ptr %435, align 2
  %3854 = zext i16 %3853 to i32
  %3855 = mul i32 %3852, %3854
  store i32 %3855, ptr %438, align 4
  %3856 = load i16, ptr %433, align 2
  %3857 = zext i16 %3856 to i32
  %3858 = load i16, ptr %436, align 2
  %3859 = zext i16 %3858 to i32
  %3860 = mul i32 %3857, %3859
  store i32 %3860, ptr %439, align 4
  %3861 = load i16, ptr %433, align 2
  %3862 = zext i16 %3861 to i32
  %3863 = load i16, ptr %435, align 2
  %3864 = zext i16 %3863 to i32
  %3865 = mul i32 %3862, %3864
  store i32 %3865, ptr %437, align 4
  %3866 = load i32, ptr %439, align 4
  %3867 = load i32, ptr %438, align 4
  %3868 = add i32 %3867, %3866
  store i32 %3868, ptr %438, align 4
  %3869 = load i32, ptr %438, align 4
  %3870 = load i32, ptr %439, align 4
  %3871 = icmp ult i32 %3869, %3870
  %3872 = zext i1 %3871 to i32
  %3873 = shl i32 %3872, 16
  %3874 = load i32, ptr %438, align 4
  %3875 = lshr i32 %3874, 16
  %3876 = add i32 %3873, %3875
  %3877 = load i32, ptr %437, align 4
  %3878 = add i32 %3877, %3876
  store i32 %3878, ptr %437, align 4
  %3879 = load i32, ptr %438, align 4
  %3880 = shl i32 %3879, 16
  store i32 %3880, ptr %438, align 4
  %3881 = load i32, ptr %438, align 4
  %3882 = load i32, ptr %440, align 4
  %3883 = add i32 %3882, %3881
  store i32 %3883, ptr %440, align 4
  %3884 = load i32, ptr %440, align 4
  %3885 = load i32, ptr %438, align 4
  %3886 = icmp ult i32 %3884, %3885
  %3887 = zext i1 %3886 to i32
  %3888 = load i32, ptr %437, align 4
  %3889 = add i32 %3888, %3887
  store i32 %3889, ptr %437, align 4
  %3890 = load i32, ptr %440, align 4
  %3891 = load ptr, ptr %432, align 8
  store i32 %3890, ptr %3891, align 4
  %3892 = load i32, ptr %437, align 4
  %3893 = load ptr, ptr %431, align 8
  store i32 %3892, ptr %3893, align 4
  %3894 = load i32, ptr %474, align 4
  %3895 = icmp ne i32 %3894, 0
  %3896 = zext i1 %3895 to i32
  %3897 = load i32, ptr %473, align 4
  %3898 = or i32 %3897, %3896
  store i32 %3898, ptr %473, align 4
  %3899 = load i32, ptr %473, align 4
  %3900 = shl i32 %3899, 1
  %3901 = icmp sle i32 0, %3900
  br i1 %3901, label %3902, label %3907

3902:                                             ; preds = %3823
  %3903 = load i32, ptr %473, align 4
  %3904 = shl i32 %3903, 1
  store i32 %3904, ptr %473, align 4
  %3905 = load i32, ptr %470, align 4
  %3906 = add nsw i32 %3905, -1
  store i32 %3906, ptr %470, align 4
  br label %3907

3907:                                             ; preds = %3902, %3823
  %3908 = load i32, ptr %467, align 4
  %3909 = load i32, ptr %470, align 4
  %3910 = load i32, ptr %473, align 4
  store i32 %3908, ptr %454, align 4
  store i32 %3909, ptr %455, align 4
  store i32 %3910, ptr %456, align 4
  %3911 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %3911, ptr %457, align 4
  %3912 = load i32, ptr %457, align 4
  %3913 = icmp eq i32 %3912, 0
  %3914 = zext i1 %3913 to i32
  store i32 %3914, ptr %458, align 4
  store i32 64, ptr %459, align 4
  %3915 = load i32, ptr %458, align 4
  %3916 = icmp ne i32 %3915, 0
  br i1 %3916, label %3936, label %3917

3917:                                             ; preds = %3907
  %3918 = load i32, ptr %457, align 4
  %3919 = icmp eq i32 %3918, 1
  br i1 %3919, label %3920, label %3921

3920:                                             ; preds = %3917
  store i32 0, ptr %459, align 4
  br label %3935

3921:                                             ; preds = %3917
  store i32 127, ptr %459, align 4
  %3922 = load i32, ptr %454, align 4
  %3923 = icmp ne i32 %3922, 0
  br i1 %3923, label %3924, label %3929

3924:                                             ; preds = %3921
  %3925 = load i32, ptr %457, align 4
  %3926 = icmp eq i32 %3925, 3
  br i1 %3926, label %3927, label %3928

3927:                                             ; preds = %3924
  store i32 0, ptr %459, align 4
  br label %3928

3928:                                             ; preds = %3927, %3924
  br label %3934

3929:                                             ; preds = %3921
  %3930 = load i32, ptr %457, align 4
  %3931 = icmp eq i32 %3930, 2
  br i1 %3931, label %3932, label %3933

3932:                                             ; preds = %3929
  store i32 0, ptr %459, align 4
  br label %3933

3933:                                             ; preds = %3932, %3929
  br label %3934

3934:                                             ; preds = %3933, %3928
  br label %3935

3935:                                             ; preds = %3934, %3920
  br label %3936

3936:                                             ; preds = %3935, %3907
  %3937 = load i32, ptr %456, align 4
  %3938 = and i32 %3937, 127
  store i32 %3938, ptr %460, align 4
  %3939 = load i32, ptr %455, align 4
  %3940 = trunc i32 %3939 to i16
  %3941 = zext i16 %3940 to i32
  %3942 = icmp sle i32 253, %3941
  br i1 %3942, label %3943, label %4029

3943:                                             ; preds = %3936
  %3944 = load i32, ptr %455, align 4
  %3945 = icmp slt i32 253, %3944
  br i1 %3945, label %3954, label %3946

3946:                                             ; preds = %3943
  %3947 = load i32, ptr %455, align 4
  %3948 = icmp eq i32 %3947, 253
  br i1 %3948, label %3949, label %3970

3949:                                             ; preds = %3946
  %3950 = load i32, ptr %456, align 4
  %3951 = load i32, ptr %459, align 4
  %3952 = add i32 %3950, %3951
  %3953 = icmp slt i32 %3952, 0
  br i1 %3953, label %3954, label %3970

3954:                                             ; preds = %3949, %3943
  store i32 5, ptr %441, align 4
  %3955 = load i32, ptr %441, align 4
  %3956 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3957 = or i32 %3956, %3955
  store i32 %3957, ptr @movlite_inline_float_exception_flags, align 4
  %3958 = load i32, ptr %454, align 4
  store i32 %3958, ptr %442, align 4
  store i32 255, ptr %443, align 4
  store i32 0, ptr %444, align 4
  %3959 = load i32, ptr %442, align 4
  %3960 = shl i32 %3959, 31
  %3961 = load i32, ptr %443, align 4
  %3962 = shl i32 %3961, 23
  %3963 = add i32 %3960, %3962
  %3964 = load i32, ptr %444, align 4
  %3965 = add i32 %3963, %3964
  %3966 = load i32, ptr %459, align 4
  %3967 = icmp eq i32 %3966, 0
  %3968 = zext i1 %3967 to i32
  %3969 = sub i32 %3965, %3968
  store i32 %3969, ptr %453, align 4
  br label %roundAndPackFloat32.exit12

3970:                                             ; preds = %3949, %3946
  %3971 = load i32, ptr %455, align 4
  %3972 = icmp slt i32 %3971, 0
  br i1 %3972, label %3973, label %4028

3973:                                             ; preds = %3970
  %3974 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %3975 = icmp eq i32 %3974, 1
  br i1 %3975, label %3984, label %3976

3976:                                             ; preds = %3973
  %3977 = load i32, ptr %455, align 4
  %3978 = icmp slt i32 %3977, -1
  br i1 %3978, label %3984, label %3979

3979:                                             ; preds = %3976
  %3980 = load i32, ptr %456, align 4
  %3981 = load i32, ptr %459, align 4
  %3982 = add i32 %3980, %3981
  %3983 = icmp ult i32 %3982, -2147483648
  br label %3984

3984:                                             ; preds = %3979, %3976, %3973
  %3985 = phi i1 [ true, %3976 ], [ true, %3973 ], [ %3983, %3979 ]
  %3986 = zext i1 %3985 to i32
  store i32 %3986, ptr %461, align 4
  %3987 = load i32, ptr %456, align 4
  %3988 = load i32, ptr %455, align 4
  %3989 = sub nsw i32 0, %3988
  store i32 %3987, ptr %445, align 4
  store i32 %3989, ptr %446, align 4
  store ptr %456, ptr %447, align 8
  %3990 = load i32, ptr %446, align 4
  %3991 = icmp eq i32 %3990, 0
  br i1 %3991, label %3992, label %3994

3992:                                             ; preds = %3984
  %3993 = load i32, ptr %445, align 4
  store i32 %3993, ptr %448, align 4
  br label %shift32RightJamming.exit13

3994:                                             ; preds = %3984
  %3995 = load i32, ptr %446, align 4
  %3996 = icmp slt i32 %3995, 32
  br i1 %3996, label %3997, label %4009

3997:                                             ; preds = %3994
  %3998 = load i32, ptr %445, align 4
  %3999 = load i32, ptr %446, align 4
  %4000 = lshr i32 %3998, %3999
  %4001 = load i32, ptr %445, align 4
  %4002 = load i32, ptr %446, align 4
  %4003 = sub nsw i32 0, %4002
  %4004 = and i32 %4003, 31
  %4005 = shl i32 %4001, %4004
  %4006 = icmp ne i32 %4005, 0
  %4007 = zext i1 %4006 to i32
  %4008 = or i32 %4000, %4007
  store i32 %4008, ptr %448, align 4
  br label %4013

4009:                                             ; preds = %3994
  %4010 = load i32, ptr %445, align 4
  %4011 = icmp ne i32 %4010, 0
  %4012 = zext i1 %4011 to i32
  store i32 %4012, ptr %448, align 4
  br label %4013

4013:                                             ; preds = %4009, %3997
  br label %shift32RightJamming.exit13

shift32RightJamming.exit13:                       ; preds = %3992, %4013
  %4014 = load i32, ptr %448, align 4
  %4015 = load ptr, ptr %447, align 8
  store i32 %4014, ptr %4015, align 4
  store i32 0, ptr %455, align 4
  %4016 = load i32, ptr %456, align 4
  %4017 = and i32 %4016, 127
  store i32 %4017, ptr %460, align 4
  %4018 = load i32, ptr %461, align 4
  %4019 = icmp ne i32 %4018, 0
  br i1 %4019, label %4020, label %4027

4020:                                             ; preds = %shift32RightJamming.exit13
  %4021 = load i32, ptr %460, align 4
  %4022 = icmp ne i32 %4021, 0
  br i1 %4022, label %4023, label %4027

4023:                                             ; preds = %4020
  store i32 2, ptr %449, align 4
  %4024 = load i32, ptr %449, align 4
  %4025 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4026 = or i32 %4025, %4024
  store i32 %4026, ptr @movlite_inline_float_exception_flags, align 4
  br label %4027

4027:                                             ; preds = %4023, %4020, %shift32RightJamming.exit13
  br label %4028

4028:                                             ; preds = %4027, %3970
  br label %4029

4029:                                             ; preds = %4028, %3936
  %4030 = load i32, ptr %460, align 4
  %4031 = icmp ne i32 %4030, 0
  br i1 %4031, label %4032, label %4035

4032:                                             ; preds = %4029
  %4033 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4034 = or i32 %4033, 1
  store i32 %4034, ptr @movlite_inline_float_exception_flags, align 4
  br label %4035

4035:                                             ; preds = %4032, %4029
  %4036 = load i32, ptr %456, align 4
  %4037 = load i32, ptr %459, align 4
  %4038 = add i32 %4036, %4037
  %4039 = lshr i32 %4038, 7
  store i32 %4039, ptr %456, align 4
  %4040 = load i32, ptr %460, align 4
  %4041 = xor i32 %4040, 64
  %4042 = icmp eq i32 %4041, 0
  %4043 = zext i1 %4042 to i32
  %4044 = load i32, ptr %458, align 4
  %4045 = and i32 %4043, %4044
  %4046 = xor i32 %4045, -1
  %4047 = load i32, ptr %456, align 4
  %4048 = and i32 %4047, %4046
  store i32 %4048, ptr %456, align 4
  %4049 = load i32, ptr %456, align 4
  %4050 = icmp eq i32 %4049, 0
  br i1 %4050, label %4051, label %4052

4051:                                             ; preds = %4035
  store i32 0, ptr %455, align 4
  br label %4052

4052:                                             ; preds = %4051, %4035
  %4053 = load i32, ptr %454, align 4
  %4054 = load i32, ptr %455, align 4
  %4055 = load i32, ptr %456, align 4
  store i32 %4053, ptr %450, align 4
  store i32 %4054, ptr %451, align 4
  store i32 %4055, ptr %452, align 4
  %4056 = load i32, ptr %450, align 4
  %4057 = shl i32 %4056, 31
  %4058 = load i32, ptr %451, align 4
  %4059 = shl i32 %4058, 23
  %4060 = add i32 %4057, %4059
  %4061 = load i32, ptr %452, align 4
  %4062 = add i32 %4060, %4061
  store i32 %4062, ptr %453, align 4
  br label %roundAndPackFloat32.exit12

roundAndPackFloat32.exit12:                       ; preds = %3954, %4052
  %4063 = load i32, ptr %453, align 4
  store i32 %4063, ptr %462, align 4
  br label %float32_mul.exit

float32_mul.exit:                                 ; preds = %propagateFloat32NaN.exit19, %3582, %3586, %propagateFloat32NaN.exit16, %3712, %3716, %3731, %3780, %roundAndPackFloat32.exit12
  %4064 = load i32, ptr %462, align 4
  %4065 = bitcast i32 %4064 to float
  store float %4065, ptr %689, align 4
  %4066 = load i32, ptr %687, align 4
  %4067 = load i32, ptr %688, align 4
  %4068 = load i32, ptr %689, align 4
  %4069 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %4066, i32 noundef %4067, i32 noundef %4068)
  %4070 = load float, ptr %687, align 4
  %4071 = load float, ptr %688, align 4
  %4072 = bitcast float %4070 to i32
  %4073 = bitcast float %4071 to i32
  store i32 %4072, ptr %627, align 4
  store i32 %4073, ptr %628, align 4
  %4074 = load i32, ptr %627, align 4
  store i32 %4074, ptr %475, align 4
  %4075 = load i32, ptr %475, align 4
  %4076 = and i32 %4075, 8388607
  store i32 %4076, ptr %635, align 4
  %4077 = load i32, ptr %627, align 4
  store i32 %4077, ptr %476, align 4
  %4078 = load i32, ptr %476, align 4
  %4079 = lshr i32 %4078, 23
  %4080 = and i32 %4079, 255
  store i32 %4080, ptr %632, align 4
  %4081 = load i32, ptr %627, align 4
  store i32 %4081, ptr %477, align 4
  %4082 = load i32, ptr %477, align 4
  %4083 = lshr i32 %4082, 31
  store i32 %4083, ptr %629, align 4
  %4084 = load i32, ptr %628, align 4
  store i32 %4084, ptr %478, align 4
  %4085 = load i32, ptr %478, align 4
  %4086 = and i32 %4085, 8388607
  store i32 %4086, ptr %636, align 4
  %4087 = load i32, ptr %628, align 4
  store i32 %4087, ptr %479, align 4
  %4088 = load i32, ptr %479, align 4
  %4089 = lshr i32 %4088, 23
  %4090 = and i32 %4089, 255
  store i32 %4090, ptr %633, align 4
  %4091 = load i32, ptr %628, align 4
  store i32 %4091, ptr %480, align 4
  %4092 = load i32, ptr %480, align 4
  %4093 = lshr i32 %4092, 31
  store i32 %4093, ptr %630, align 4
  %4094 = load i32, ptr %629, align 4
  %4095 = load i32, ptr %630, align 4
  %4096 = xor i32 %4094, %4095
  store i32 %4096, ptr %631, align 4
  %4097 = load i32, ptr %632, align 4
  %4098 = icmp eq i32 %4097, 255
  br i1 %4098, label %4099, label %4333

4099:                                             ; preds = %float32_mul.exit
  %4100 = load i32, ptr %635, align 4
  %4101 = icmp ne i32 %4100, 0
  br i1 %4101, label %4102, label %4208

4102:                                             ; preds = %4099
  %4103 = load i32, ptr %627, align 4
  %4104 = load i32, ptr %628, align 4
  store i32 %4103, ptr %487, align 4
  store i32 %4104, ptr %488, align 4
  %4105 = load i32, ptr %487, align 4
  store i32 %4105, ptr %481, align 4
  %4106 = load i32, ptr %481, align 4
  %4107 = shl i32 %4106, 1
  %4108 = icmp ult i32 -16777216, %4107
  %4109 = zext i1 %4108 to i32
  store i32 %4109, ptr %489, align 4
  %4110 = load i32, ptr %487, align 4
  store i32 %4110, ptr %482, align 4
  %4111 = load i32, ptr %482, align 4
  %4112 = lshr i32 %4111, 22
  %4113 = and i32 %4112, 511
  %4114 = icmp eq i32 %4113, 510
  br i1 %4114, label %4115, label %float32_is_signaling_nan.exit11

4115:                                             ; preds = %4102
  %4116 = load i32, ptr %482, align 4
  %4117 = and i32 %4116, 4194303
  %4118 = icmp ne i32 %4117, 0
  br label %float32_is_signaling_nan.exit11

float32_is_signaling_nan.exit11:                  ; preds = %4102, %4115
  %4119 = phi i1 [ false, %4102 ], [ %4118, %4115 ]
  %4120 = zext i1 %4119 to i32
  store i32 %4120, ptr %490, align 4
  %4121 = load i32, ptr %488, align 4
  store i32 %4121, ptr %483, align 4
  %4122 = load i32, ptr %483, align 4
  %4123 = shl i32 %4122, 1
  %4124 = icmp ult i32 -16777216, %4123
  %4125 = zext i1 %4124 to i32
  store i32 %4125, ptr %491, align 4
  %4126 = load i32, ptr %488, align 4
  store i32 %4126, ptr %484, align 4
  %4127 = load i32, ptr %484, align 4
  %4128 = lshr i32 %4127, 22
  %4129 = and i32 %4128, 511
  %4130 = icmp eq i32 %4129, 510
  br i1 %4130, label %4131, label %float32_is_signaling_nan.exit10

4131:                                             ; preds = %float32_is_signaling_nan.exit11
  %4132 = load i32, ptr %484, align 4
  %4133 = and i32 %4132, 4194303
  %4134 = icmp ne i32 %4133, 0
  br label %float32_is_signaling_nan.exit10

float32_is_signaling_nan.exit10:                  ; preds = %float32_is_signaling_nan.exit11, %4131
  %4135 = phi i1 [ false, %float32_is_signaling_nan.exit11 ], [ %4134, %4131 ]
  %4136 = zext i1 %4135 to i32
  store i32 %4136, ptr %492, align 4
  %4137 = load i32, ptr %487, align 4
  %4138 = or i32 %4137, 4194304
  store i32 %4138, ptr %487, align 4
  %4139 = load i32, ptr %488, align 4
  %4140 = or i32 %4139, 4194304
  store i32 %4140, ptr %488, align 4
  %4141 = load i32, ptr %490, align 4
  %4142 = load i32, ptr %492, align 4
  %4143 = or i32 %4141, %4142
  %4144 = icmp ne i32 %4143, 0
  br i1 %4144, label %4145, label %4149

4145:                                             ; preds = %float32_is_signaling_nan.exit10
  store i32 16, ptr %485, align 4
  %4146 = load i32, ptr %485, align 4
  %4147 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4148 = or i32 %4147, %4146
  store i32 %4148, ptr @movlite_inline_float_exception_flags, align 4
  br label %4149

4149:                                             ; preds = %4145, %float32_is_signaling_nan.exit10
  %4150 = load i32, ptr %490, align 4
  %4151 = icmp ne i32 %4150, 0
  br i1 %4151, label %4152, label %4165

4152:                                             ; preds = %4149
  %4153 = load i32, ptr %492, align 4
  %4154 = icmp ne i32 %4153, 0
  br i1 %4154, label %4155, label %4156

4155:                                             ; preds = %4152
  br label %4179

4156:                                             ; preds = %4152
  %4157 = load i32, ptr %491, align 4
  %4158 = icmp ne i32 %4157, 0
  br i1 %4158, label %4159, label %4161

4159:                                             ; preds = %4156
  %4160 = load i32, ptr %488, align 4
  br label %4163

4161:                                             ; preds = %4156
  %4162 = load i32, ptr %487, align 4
  br label %4163

4163:                                             ; preds = %4161, %4159
  %4164 = phi i32 [ %4160, %4159 ], [ %4162, %4161 ]
  store i32 %4164, ptr %486, align 4
  br label %propagateFloat32NaN.exit9

4165:                                             ; preds = %4149
  %4166 = load i32, ptr %489, align 4
  %4167 = icmp ne i32 %4166, 0
  br i1 %4167, label %4168, label %4205

4168:                                             ; preds = %4165
  %4169 = load i32, ptr %492, align 4
  %4170 = load i32, ptr %491, align 4
  %4171 = icmp ne i32 %4170, 0
  %4172 = xor i1 %4171, true
  %4173 = zext i1 %4172 to i32
  %4174 = or i32 %4169, %4173
  %4175 = icmp ne i32 %4174, 0
  br i1 %4175, label %4176, label %4178

4176:                                             ; preds = %4168
  %4177 = load i32, ptr %487, align 4
  store i32 %4177, ptr %486, align 4
  br label %propagateFloat32NaN.exit9

4178:                                             ; preds = %4168
  br label %4179

4179:                                             ; preds = %4178, %4155
  %4180 = load i32, ptr %487, align 4
  %4181 = shl i32 %4180, 1
  %4182 = load i32, ptr %488, align 4
  %4183 = shl i32 %4182, 1
  %4184 = icmp ult i32 %4181, %4183
  br i1 %4184, label %4185, label %4187

4185:                                             ; preds = %4179
  %4186 = load i32, ptr %488, align 4
  store i32 %4186, ptr %486, align 4
  br label %propagateFloat32NaN.exit9

4187:                                             ; preds = %4179
  %4188 = load i32, ptr %488, align 4
  %4189 = shl i32 %4188, 1
  %4190 = load i32, ptr %487, align 4
  %4191 = shl i32 %4190, 1
  %4192 = icmp ult i32 %4189, %4191
  br i1 %4192, label %4193, label %4195

4193:                                             ; preds = %4187
  %4194 = load i32, ptr %487, align 4
  store i32 %4194, ptr %486, align 4
  br label %propagateFloat32NaN.exit9

4195:                                             ; preds = %4187
  %4196 = load i32, ptr %487, align 4
  %4197 = load i32, ptr %488, align 4
  %4198 = icmp ult i32 %4196, %4197
  br i1 %4198, label %4199, label %4201

4199:                                             ; preds = %4195
  %4200 = load i32, ptr %487, align 4
  br label %4203

4201:                                             ; preds = %4195
  %4202 = load i32, ptr %488, align 4
  br label %4203

4203:                                             ; preds = %4201, %4199
  %4204 = phi i32 [ %4200, %4199 ], [ %4202, %4201 ]
  store i32 %4204, ptr %486, align 4
  br label %propagateFloat32NaN.exit9

4205:                                             ; preds = %4165
  %4206 = load i32, ptr %488, align 4
  store i32 %4206, ptr %486, align 4
  br label %propagateFloat32NaN.exit9

propagateFloat32NaN.exit9:                        ; preds = %4163, %4176, %4185, %4193, %4203, %4205
  %4207 = load i32, ptr %486, align 4
  store i32 %4207, ptr %626, align 4
  br label %float32_div.exit

4208:                                             ; preds = %4099
  %4209 = load i32, ptr %633, align 4
  %4210 = icmp eq i32 %4209, 255
  br i1 %4210, label %4211, label %4324

4211:                                             ; preds = %4208
  %4212 = load i32, ptr %636, align 4
  %4213 = icmp ne i32 %4212, 0
  br i1 %4213, label %4214, label %4320

4214:                                             ; preds = %4211
  %4215 = load i32, ptr %627, align 4
  %4216 = load i32, ptr %628, align 4
  store i32 %4215, ptr %499, align 4
  store i32 %4216, ptr %500, align 4
  %4217 = load i32, ptr %499, align 4
  store i32 %4217, ptr %493, align 4
  %4218 = load i32, ptr %493, align 4
  %4219 = shl i32 %4218, 1
  %4220 = icmp ult i32 -16777216, %4219
  %4221 = zext i1 %4220 to i32
  store i32 %4221, ptr %501, align 4
  %4222 = load i32, ptr %499, align 4
  store i32 %4222, ptr %494, align 4
  %4223 = load i32, ptr %494, align 4
  %4224 = lshr i32 %4223, 22
  %4225 = and i32 %4224, 511
  %4226 = icmp eq i32 %4225, 510
  br i1 %4226, label %4227, label %float32_is_signaling_nan.exit8

4227:                                             ; preds = %4214
  %4228 = load i32, ptr %494, align 4
  %4229 = and i32 %4228, 4194303
  %4230 = icmp ne i32 %4229, 0
  br label %float32_is_signaling_nan.exit8

float32_is_signaling_nan.exit8:                   ; preds = %4214, %4227
  %4231 = phi i1 [ false, %4214 ], [ %4230, %4227 ]
  %4232 = zext i1 %4231 to i32
  store i32 %4232, ptr %502, align 4
  %4233 = load i32, ptr %500, align 4
  store i32 %4233, ptr %495, align 4
  %4234 = load i32, ptr %495, align 4
  %4235 = shl i32 %4234, 1
  %4236 = icmp ult i32 -16777216, %4235
  %4237 = zext i1 %4236 to i32
  store i32 %4237, ptr %503, align 4
  %4238 = load i32, ptr %500, align 4
  store i32 %4238, ptr %496, align 4
  %4239 = load i32, ptr %496, align 4
  %4240 = lshr i32 %4239, 22
  %4241 = and i32 %4240, 511
  %4242 = icmp eq i32 %4241, 510
  br i1 %4242, label %4243, label %float32_is_signaling_nan.exit7

4243:                                             ; preds = %float32_is_signaling_nan.exit8
  %4244 = load i32, ptr %496, align 4
  %4245 = and i32 %4244, 4194303
  %4246 = icmp ne i32 %4245, 0
  br label %float32_is_signaling_nan.exit7

float32_is_signaling_nan.exit7:                   ; preds = %float32_is_signaling_nan.exit8, %4243
  %4247 = phi i1 [ false, %float32_is_signaling_nan.exit8 ], [ %4246, %4243 ]
  %4248 = zext i1 %4247 to i32
  store i32 %4248, ptr %504, align 4
  %4249 = load i32, ptr %499, align 4
  %4250 = or i32 %4249, 4194304
  store i32 %4250, ptr %499, align 4
  %4251 = load i32, ptr %500, align 4
  %4252 = or i32 %4251, 4194304
  store i32 %4252, ptr %500, align 4
  %4253 = load i32, ptr %502, align 4
  %4254 = load i32, ptr %504, align 4
  %4255 = or i32 %4253, %4254
  %4256 = icmp ne i32 %4255, 0
  br i1 %4256, label %4257, label %4261

4257:                                             ; preds = %float32_is_signaling_nan.exit7
  store i32 16, ptr %497, align 4
  %4258 = load i32, ptr %497, align 4
  %4259 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4260 = or i32 %4259, %4258
  store i32 %4260, ptr @movlite_inline_float_exception_flags, align 4
  br label %4261

4261:                                             ; preds = %4257, %float32_is_signaling_nan.exit7
  %4262 = load i32, ptr %502, align 4
  %4263 = icmp ne i32 %4262, 0
  br i1 %4263, label %4264, label %4277

4264:                                             ; preds = %4261
  %4265 = load i32, ptr %504, align 4
  %4266 = icmp ne i32 %4265, 0
  br i1 %4266, label %4267, label %4268

4267:                                             ; preds = %4264
  br label %4291

4268:                                             ; preds = %4264
  %4269 = load i32, ptr %503, align 4
  %4270 = icmp ne i32 %4269, 0
  br i1 %4270, label %4271, label %4273

4271:                                             ; preds = %4268
  %4272 = load i32, ptr %500, align 4
  br label %4275

4273:                                             ; preds = %4268
  %4274 = load i32, ptr %499, align 4
  br label %4275

4275:                                             ; preds = %4273, %4271
  %4276 = phi i32 [ %4272, %4271 ], [ %4274, %4273 ]
  store i32 %4276, ptr %498, align 4
  br label %propagateFloat32NaN.exit6

4277:                                             ; preds = %4261
  %4278 = load i32, ptr %501, align 4
  %4279 = icmp ne i32 %4278, 0
  br i1 %4279, label %4280, label %4317

4280:                                             ; preds = %4277
  %4281 = load i32, ptr %504, align 4
  %4282 = load i32, ptr %503, align 4
  %4283 = icmp ne i32 %4282, 0
  %4284 = xor i1 %4283, true
  %4285 = zext i1 %4284 to i32
  %4286 = or i32 %4281, %4285
  %4287 = icmp ne i32 %4286, 0
  br i1 %4287, label %4288, label %4290

4288:                                             ; preds = %4280
  %4289 = load i32, ptr %499, align 4
  store i32 %4289, ptr %498, align 4
  br label %propagateFloat32NaN.exit6

4290:                                             ; preds = %4280
  br label %4291

4291:                                             ; preds = %4290, %4267
  %4292 = load i32, ptr %499, align 4
  %4293 = shl i32 %4292, 1
  %4294 = load i32, ptr %500, align 4
  %4295 = shl i32 %4294, 1
  %4296 = icmp ult i32 %4293, %4295
  br i1 %4296, label %4297, label %4299

4297:                                             ; preds = %4291
  %4298 = load i32, ptr %500, align 4
  store i32 %4298, ptr %498, align 4
  br label %propagateFloat32NaN.exit6

4299:                                             ; preds = %4291
  %4300 = load i32, ptr %500, align 4
  %4301 = shl i32 %4300, 1
  %4302 = load i32, ptr %499, align 4
  %4303 = shl i32 %4302, 1
  %4304 = icmp ult i32 %4301, %4303
  br i1 %4304, label %4305, label %4307

4305:                                             ; preds = %4299
  %4306 = load i32, ptr %499, align 4
  store i32 %4306, ptr %498, align 4
  br label %propagateFloat32NaN.exit6

4307:                                             ; preds = %4299
  %4308 = load i32, ptr %499, align 4
  %4309 = load i32, ptr %500, align 4
  %4310 = icmp ult i32 %4308, %4309
  br i1 %4310, label %4311, label %4313

4311:                                             ; preds = %4307
  %4312 = load i32, ptr %499, align 4
  br label %4315

4313:                                             ; preds = %4307
  %4314 = load i32, ptr %500, align 4
  br label %4315

4315:                                             ; preds = %4313, %4311
  %4316 = phi i32 [ %4312, %4311 ], [ %4314, %4313 ]
  store i32 %4316, ptr %498, align 4
  br label %propagateFloat32NaN.exit6

4317:                                             ; preds = %4277
  %4318 = load i32, ptr %500, align 4
  store i32 %4318, ptr %498, align 4
  br label %propagateFloat32NaN.exit6

propagateFloat32NaN.exit6:                        ; preds = %4275, %4288, %4297, %4305, %4315, %4317
  %4319 = load i32, ptr %498, align 4
  store i32 %4319, ptr %626, align 4
  br label %float32_div.exit

4320:                                             ; preds = %4211
  store i32 16, ptr %505, align 4
  %4321 = load i32, ptr %505, align 4
  %4322 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4323 = or i32 %4322, %4321
  store i32 %4323, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %626, align 4
  br label %float32_div.exit

4324:                                             ; preds = %4208
  %4325 = load i32, ptr %631, align 4
  store i32 %4325, ptr %506, align 4
  store i32 255, ptr %507, align 4
  store i32 0, ptr %508, align 4
  %4326 = load i32, ptr %506, align 4
  %4327 = shl i32 %4326, 31
  %4328 = load i32, ptr %507, align 4
  %4329 = shl i32 %4328, 23
  %4330 = add i32 %4327, %4329
  %4331 = load i32, ptr %508, align 4
  %4332 = add i32 %4330, %4331
  store i32 %4332, ptr %626, align 4
  br label %float32_div.exit

4333:                                             ; preds = %float32_mul.exit
  %4334 = load i32, ptr %633, align 4
  %4335 = icmp eq i32 %4334, 255
  br i1 %4335, label %4336, label %4454

4336:                                             ; preds = %4333
  %4337 = load i32, ptr %636, align 4
  %4338 = icmp ne i32 %4337, 0
  br i1 %4338, label %4339, label %4445

4339:                                             ; preds = %4336
  %4340 = load i32, ptr %627, align 4
  %4341 = load i32, ptr %628, align 4
  store i32 %4340, ptr %515, align 4
  store i32 %4341, ptr %516, align 4
  %4342 = load i32, ptr %515, align 4
  store i32 %4342, ptr %509, align 4
  %4343 = load i32, ptr %509, align 4
  %4344 = shl i32 %4343, 1
  %4345 = icmp ult i32 -16777216, %4344
  %4346 = zext i1 %4345 to i32
  store i32 %4346, ptr %517, align 4
  %4347 = load i32, ptr %515, align 4
  store i32 %4347, ptr %510, align 4
  %4348 = load i32, ptr %510, align 4
  %4349 = lshr i32 %4348, 22
  %4350 = and i32 %4349, 511
  %4351 = icmp eq i32 %4350, 510
  br i1 %4351, label %4352, label %float32_is_signaling_nan.exit5

4352:                                             ; preds = %4339
  %4353 = load i32, ptr %510, align 4
  %4354 = and i32 %4353, 4194303
  %4355 = icmp ne i32 %4354, 0
  br label %float32_is_signaling_nan.exit5

float32_is_signaling_nan.exit5:                   ; preds = %4339, %4352
  %4356 = phi i1 [ false, %4339 ], [ %4355, %4352 ]
  %4357 = zext i1 %4356 to i32
  store i32 %4357, ptr %518, align 4
  %4358 = load i32, ptr %516, align 4
  store i32 %4358, ptr %511, align 4
  %4359 = load i32, ptr %511, align 4
  %4360 = shl i32 %4359, 1
  %4361 = icmp ult i32 -16777216, %4360
  %4362 = zext i1 %4361 to i32
  store i32 %4362, ptr %519, align 4
  %4363 = load i32, ptr %516, align 4
  store i32 %4363, ptr %512, align 4
  %4364 = load i32, ptr %512, align 4
  %4365 = lshr i32 %4364, 22
  %4366 = and i32 %4365, 511
  %4367 = icmp eq i32 %4366, 510
  br i1 %4367, label %4368, label %float32_is_signaling_nan.exit

4368:                                             ; preds = %float32_is_signaling_nan.exit5
  %4369 = load i32, ptr %512, align 4
  %4370 = and i32 %4369, 4194303
  %4371 = icmp ne i32 %4370, 0
  br label %float32_is_signaling_nan.exit

float32_is_signaling_nan.exit:                    ; preds = %float32_is_signaling_nan.exit5, %4368
  %4372 = phi i1 [ false, %float32_is_signaling_nan.exit5 ], [ %4371, %4368 ]
  %4373 = zext i1 %4372 to i32
  store i32 %4373, ptr %520, align 4
  %4374 = load i32, ptr %515, align 4
  %4375 = or i32 %4374, 4194304
  store i32 %4375, ptr %515, align 4
  %4376 = load i32, ptr %516, align 4
  %4377 = or i32 %4376, 4194304
  store i32 %4377, ptr %516, align 4
  %4378 = load i32, ptr %518, align 4
  %4379 = load i32, ptr %520, align 4
  %4380 = or i32 %4378, %4379
  %4381 = icmp ne i32 %4380, 0
  br i1 %4381, label %4382, label %4386

4382:                                             ; preds = %float32_is_signaling_nan.exit
  store i32 16, ptr %513, align 4
  %4383 = load i32, ptr %513, align 4
  %4384 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4385 = or i32 %4384, %4383
  store i32 %4385, ptr @movlite_inline_float_exception_flags, align 4
  br label %4386

4386:                                             ; preds = %4382, %float32_is_signaling_nan.exit
  %4387 = load i32, ptr %518, align 4
  %4388 = icmp ne i32 %4387, 0
  br i1 %4388, label %4389, label %4402

4389:                                             ; preds = %4386
  %4390 = load i32, ptr %520, align 4
  %4391 = icmp ne i32 %4390, 0
  br i1 %4391, label %4392, label %4393

4392:                                             ; preds = %4389
  br label %4416

4393:                                             ; preds = %4389
  %4394 = load i32, ptr %519, align 4
  %4395 = icmp ne i32 %4394, 0
  br i1 %4395, label %4396, label %4398

4396:                                             ; preds = %4393
  %4397 = load i32, ptr %516, align 4
  br label %4400

4398:                                             ; preds = %4393
  %4399 = load i32, ptr %515, align 4
  br label %4400

4400:                                             ; preds = %4398, %4396
  %4401 = phi i32 [ %4397, %4396 ], [ %4399, %4398 ]
  store i32 %4401, ptr %514, align 4
  br label %propagateFloat32NaN.exit

4402:                                             ; preds = %4386
  %4403 = load i32, ptr %517, align 4
  %4404 = icmp ne i32 %4403, 0
  br i1 %4404, label %4405, label %4442

4405:                                             ; preds = %4402
  %4406 = load i32, ptr %520, align 4
  %4407 = load i32, ptr %519, align 4
  %4408 = icmp ne i32 %4407, 0
  %4409 = xor i1 %4408, true
  %4410 = zext i1 %4409 to i32
  %4411 = or i32 %4406, %4410
  %4412 = icmp ne i32 %4411, 0
  br i1 %4412, label %4413, label %4415

4413:                                             ; preds = %4405
  %4414 = load i32, ptr %515, align 4
  store i32 %4414, ptr %514, align 4
  br label %propagateFloat32NaN.exit

4415:                                             ; preds = %4405
  br label %4416

4416:                                             ; preds = %4415, %4392
  %4417 = load i32, ptr %515, align 4
  %4418 = shl i32 %4417, 1
  %4419 = load i32, ptr %516, align 4
  %4420 = shl i32 %4419, 1
  %4421 = icmp ult i32 %4418, %4420
  br i1 %4421, label %4422, label %4424

4422:                                             ; preds = %4416
  %4423 = load i32, ptr %516, align 4
  store i32 %4423, ptr %514, align 4
  br label %propagateFloat32NaN.exit

4424:                                             ; preds = %4416
  %4425 = load i32, ptr %516, align 4
  %4426 = shl i32 %4425, 1
  %4427 = load i32, ptr %515, align 4
  %4428 = shl i32 %4427, 1
  %4429 = icmp ult i32 %4426, %4428
  br i1 %4429, label %4430, label %4432

4430:                                             ; preds = %4424
  %4431 = load i32, ptr %515, align 4
  store i32 %4431, ptr %514, align 4
  br label %propagateFloat32NaN.exit

4432:                                             ; preds = %4424
  %4433 = load i32, ptr %515, align 4
  %4434 = load i32, ptr %516, align 4
  %4435 = icmp ult i32 %4433, %4434
  br i1 %4435, label %4436, label %4438

4436:                                             ; preds = %4432
  %4437 = load i32, ptr %515, align 4
  br label %4440

4438:                                             ; preds = %4432
  %4439 = load i32, ptr %516, align 4
  br label %4440

4440:                                             ; preds = %4438, %4436
  %4441 = phi i32 [ %4437, %4436 ], [ %4439, %4438 ]
  store i32 %4441, ptr %514, align 4
  br label %propagateFloat32NaN.exit

4442:                                             ; preds = %4402
  %4443 = load i32, ptr %516, align 4
  store i32 %4443, ptr %514, align 4
  br label %propagateFloat32NaN.exit

propagateFloat32NaN.exit:                         ; preds = %4400, %4413, %4422, %4430, %4440, %4442
  %4444 = load i32, ptr %514, align 4
  store i32 %4444, ptr %626, align 4
  br label %float32_div.exit

4445:                                             ; preds = %4336
  %4446 = load i32, ptr %631, align 4
  store i32 %4446, ptr %521, align 4
  store i32 0, ptr %522, align 4
  store i32 0, ptr %523, align 4
  %4447 = load i32, ptr %521, align 4
  %4448 = shl i32 %4447, 31
  %4449 = load i32, ptr %522, align 4
  %4450 = shl i32 %4449, 23
  %4451 = add i32 %4448, %4450
  %4452 = load i32, ptr %523, align 4
  %4453 = add i32 %4451, %4452
  store i32 %4453, ptr %626, align 4
  br label %float32_div.exit

4454:                                             ; preds = %4333
  %4455 = load i32, ptr %633, align 4
  %4456 = icmp eq i32 %4455, 0
  br i1 %4456, label %4457, label %4515

4457:                                             ; preds = %4454
  %4458 = load i32, ptr %636, align 4
  %4459 = icmp eq i32 %4458, 0
  br i1 %4459, label %4460, label %4481

4460:                                             ; preds = %4457
  %4461 = load i32, ptr %632, align 4
  %4462 = load i32, ptr %635, align 4
  %4463 = or i32 %4461, %4462
  %4464 = icmp eq i32 %4463, 0
  br i1 %4464, label %4465, label %4469

4465:                                             ; preds = %4460
  store i32 16, ptr %524, align 4
  %4466 = load i32, ptr %524, align 4
  %4467 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4468 = or i32 %4467, %4466
  store i32 %4468, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %626, align 4
  br label %float32_div.exit

4469:                                             ; preds = %4460
  store i32 8, ptr %525, align 4
  %4470 = load i32, ptr %525, align 4
  %4471 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4472 = or i32 %4471, %4470
  store i32 %4472, ptr @movlite_inline_float_exception_flags, align 4
  %4473 = load i32, ptr %631, align 4
  store i32 %4473, ptr %526, align 4
  store i32 255, ptr %527, align 4
  store i32 0, ptr %528, align 4
  %4474 = load i32, ptr %526, align 4
  %4475 = shl i32 %4474, 31
  %4476 = load i32, ptr %527, align 4
  %4477 = shl i32 %4476, 23
  %4478 = add i32 %4475, %4477
  %4479 = load i32, ptr %528, align 4
  %4480 = add i32 %4478, %4479
  store i32 %4480, ptr %626, align 4
  br label %float32_div.exit

4481:                                             ; preds = %4457
  %4482 = load i32, ptr %636, align 4
  store i32 %4482, ptr %531, align 4
  store ptr %633, ptr %532, align 8
  store ptr %636, ptr %533, align 8
  %4483 = load i32, ptr %531, align 4
  store i32 %4483, ptr %529, align 4
  store i32 0, ptr %530, align 4
  %4484 = load i32, ptr %529, align 4
  %4485 = icmp ult i32 %4484, 65536
  br i1 %4485, label %4486, label %4491

4486:                                             ; preds = %4481
  %4487 = load i32, ptr %530, align 4
  %4488 = add nsw i32 %4487, 16
  store i32 %4488, ptr %530, align 4
  %4489 = load i32, ptr %529, align 4
  %4490 = shl i32 %4489, 16
  store i32 %4490, ptr %529, align 4
  br label %4491

4491:                                             ; preds = %4486, %4481
  %4492 = load i32, ptr %529, align 4
  %4493 = icmp ult i32 %4492, 16777216
  br i1 %4493, label %4494, label %countLeadingZeros32.exit4

4494:                                             ; preds = %4491
  %4495 = load i32, ptr %530, align 4
  %4496 = add nsw i32 %4495, 8
  store i32 %4496, ptr %530, align 4
  %4497 = load i32, ptr %529, align 4
  %4498 = shl i32 %4497, 8
  store i32 %4498, ptr %529, align 4
  br label %countLeadingZeros32.exit4

countLeadingZeros32.exit4:                        ; preds = %4491, %4494
  %4499 = load i32, ptr %529, align 4
  %4500 = lshr i32 %4499, 24
  %4501 = zext i32 %4500 to i64
  %4502 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4501
  %4503 = load i32, ptr %4502, align 4
  %4504 = load i32, ptr %530, align 4
  %4505 = add nsw i32 %4504, %4503
  store i32 %4505, ptr %530, align 4
  %4506 = load i32, ptr %530, align 4
  %4507 = sub nsw i32 %4506, 8
  store i32 %4507, ptr %534, align 4
  %4508 = load i32, ptr %531, align 4
  %4509 = load i32, ptr %534, align 4
  %4510 = shl i32 %4508, %4509
  %4511 = load ptr, ptr %533, align 8
  store i32 %4510, ptr %4511, align 4
  %4512 = load i32, ptr %534, align 4
  %4513 = sub nsw i32 1, %4512
  %4514 = load ptr, ptr %532, align 8
  store i32 %4513, ptr %4514, align 4
  br label %4515

4515:                                             ; preds = %countLeadingZeros32.exit4, %4454
  %4516 = load i32, ptr %632, align 4
  %4517 = icmp eq i32 %4516, 0
  br i1 %4517, label %4518, label %4564

4518:                                             ; preds = %4515
  %4519 = load i32, ptr %635, align 4
  %4520 = icmp eq i32 %4519, 0
  br i1 %4520, label %4521, label %4530

4521:                                             ; preds = %4518
  %4522 = load i32, ptr %631, align 4
  store i32 %4522, ptr %535, align 4
  store i32 0, ptr %536, align 4
  store i32 0, ptr %537, align 4
  %4523 = load i32, ptr %535, align 4
  %4524 = shl i32 %4523, 31
  %4525 = load i32, ptr %536, align 4
  %4526 = shl i32 %4525, 23
  %4527 = add i32 %4524, %4526
  %4528 = load i32, ptr %537, align 4
  %4529 = add i32 %4527, %4528
  store i32 %4529, ptr %626, align 4
  br label %float32_div.exit

4530:                                             ; preds = %4518
  %4531 = load i32, ptr %635, align 4
  store i32 %4531, ptr %540, align 4
  store ptr %632, ptr %541, align 8
  store ptr %635, ptr %542, align 8
  %4532 = load i32, ptr %540, align 4
  store i32 %4532, ptr %538, align 4
  store i32 0, ptr %539, align 4
  %4533 = load i32, ptr %538, align 4
  %4534 = icmp ult i32 %4533, 65536
  br i1 %4534, label %4535, label %4540

4535:                                             ; preds = %4530
  %4536 = load i32, ptr %539, align 4
  %4537 = add nsw i32 %4536, 16
  store i32 %4537, ptr %539, align 4
  %4538 = load i32, ptr %538, align 4
  %4539 = shl i32 %4538, 16
  store i32 %4539, ptr %538, align 4
  br label %4540

4540:                                             ; preds = %4535, %4530
  %4541 = load i32, ptr %538, align 4
  %4542 = icmp ult i32 %4541, 16777216
  br i1 %4542, label %4543, label %countLeadingZeros32.exit3

4543:                                             ; preds = %4540
  %4544 = load i32, ptr %539, align 4
  %4545 = add nsw i32 %4544, 8
  store i32 %4545, ptr %539, align 4
  %4546 = load i32, ptr %538, align 4
  %4547 = shl i32 %4546, 8
  store i32 %4547, ptr %538, align 4
  br label %countLeadingZeros32.exit3

countLeadingZeros32.exit3:                        ; preds = %4540, %4543
  %4548 = load i32, ptr %538, align 4
  %4549 = lshr i32 %4548, 24
  %4550 = zext i32 %4549 to i64
  %4551 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4550
  %4552 = load i32, ptr %4551, align 4
  %4553 = load i32, ptr %539, align 4
  %4554 = add nsw i32 %4553, %4552
  store i32 %4554, ptr %539, align 4
  %4555 = load i32, ptr %539, align 4
  %4556 = sub nsw i32 %4555, 8
  store i32 %4556, ptr %543, align 4
  %4557 = load i32, ptr %540, align 4
  %4558 = load i32, ptr %543, align 4
  %4559 = shl i32 %4557, %4558
  %4560 = load ptr, ptr %542, align 8
  store i32 %4559, ptr %4560, align 4
  %4561 = load i32, ptr %543, align 4
  %4562 = sub nsw i32 1, %4561
  %4563 = load ptr, ptr %541, align 8
  store i32 %4562, ptr %4563, align 4
  br label %4564

4564:                                             ; preds = %countLeadingZeros32.exit3, %4515
  %4565 = load i32, ptr %632, align 4
  %4566 = load i32, ptr %633, align 4
  %4567 = sub nsw i32 %4565, %4566
  %4568 = add nsw i32 %4567, 125
  store i32 %4568, ptr %634, align 4
  %4569 = load i32, ptr %635, align 4
  %4570 = or i32 %4569, 8388608
  %4571 = shl i32 %4570, 7
  store i32 %4571, ptr %635, align 4
  %4572 = load i32, ptr %636, align 4
  %4573 = or i32 %4572, 8388608
  %4574 = shl i32 %4573, 8
  store i32 %4574, ptr %636, align 4
  %4575 = load i32, ptr %636, align 4
  %4576 = load i32, ptr %635, align 4
  %4577 = load i32, ptr %635, align 4
  %4578 = add i32 %4576, %4577
  %4579 = icmp ule i32 %4575, %4578
  br i1 %4579, label %4580, label %4585

4580:                                             ; preds = %4564
  %4581 = load i32, ptr %635, align 4
  %4582 = lshr i32 %4581, 1
  store i32 %4582, ptr %635, align 4
  %4583 = load i32, ptr %634, align 4
  %4584 = add nsw i32 %4583, 1
  store i32 %4584, ptr %634, align 4
  br label %4585

4585:                                             ; preds = %4580, %4564
  %4586 = load i32, ptr %635, align 4
  %4587 = load i32, ptr %636, align 4
  store i32 %4586, ptr %570, align 4
  store i32 0, ptr %571, align 4
  store i32 %4587, ptr %572, align 4
  %4588 = load i32, ptr %572, align 4
  %4589 = load i32, ptr %570, align 4
  %4590 = icmp ule i32 %4588, %4589
  br i1 %4590, label %4591, label %4592

4591:                                             ; preds = %4585
  store i32 -1, ptr %569, align 4
  br label %estimateDiv64To32.exit

4592:                                             ; preds = %4585
  %4593 = load i32, ptr %572, align 4
  %4594 = lshr i32 %4593, 16
  store i32 %4594, ptr %573, align 4
  %4595 = load i32, ptr %573, align 4
  %4596 = shl i32 %4595, 16
  %4597 = load i32, ptr %570, align 4
  %4598 = icmp ule i32 %4596, %4597
  br i1 %4598, label %4599, label %4600

4599:                                             ; preds = %4592
  br label %4605

4600:                                             ; preds = %4592
  %4601 = load i32, ptr %570, align 4
  %4602 = load i32, ptr %573, align 4
  %4603 = udiv i32 %4601, %4602
  %4604 = shl i32 %4603, 16
  br label %4605

4605:                                             ; preds = %4600, %4599
  %4606 = phi i32 [ -65536, %4599 ], [ %4604, %4600 ]
  store i32 %4606, ptr %579, align 4
  %4607 = load i32, ptr %572, align 4
  %4608 = load i32, ptr %579, align 4
  store i32 %4607, ptr %544, align 4
  store i32 %4608, ptr %545, align 4
  store ptr %577, ptr %546, align 8
  store ptr %578, ptr %547, align 8
  %4609 = load i32, ptr %544, align 4
  %4610 = trunc i32 %4609 to i16
  store i16 %4610, ptr %549, align 2
  %4611 = load i32, ptr %544, align 4
  %4612 = lshr i32 %4611, 16
  %4613 = trunc i32 %4612 to i16
  store i16 %4613, ptr %548, align 2
  %4614 = load i32, ptr %545, align 4
  %4615 = trunc i32 %4614 to i16
  store i16 %4615, ptr %551, align 2
  %4616 = load i32, ptr %545, align 4
  %4617 = lshr i32 %4616, 16
  %4618 = trunc i32 %4617 to i16
  store i16 %4618, ptr %550, align 2
  %4619 = load i16, ptr %549, align 2
  %4620 = zext i16 %4619 to i32
  %4621 = load i16, ptr %551, align 2
  %4622 = zext i16 %4621 to i32
  %4623 = mul i32 %4620, %4622
  store i32 %4623, ptr %555, align 4
  %4624 = load i16, ptr %549, align 2
  %4625 = zext i16 %4624 to i32
  %4626 = load i16, ptr %550, align 2
  %4627 = zext i16 %4626 to i32
  %4628 = mul i32 %4625, %4627
  store i32 %4628, ptr %553, align 4
  %4629 = load i16, ptr %548, align 2
  %4630 = zext i16 %4629 to i32
  %4631 = load i16, ptr %551, align 2
  %4632 = zext i16 %4631 to i32
  %4633 = mul i32 %4630, %4632
  store i32 %4633, ptr %554, align 4
  %4634 = load i16, ptr %548, align 2
  %4635 = zext i16 %4634 to i32
  %4636 = load i16, ptr %550, align 2
  %4637 = zext i16 %4636 to i32
  %4638 = mul i32 %4635, %4637
  store i32 %4638, ptr %552, align 4
  %4639 = load i32, ptr %554, align 4
  %4640 = load i32, ptr %553, align 4
  %4641 = add i32 %4640, %4639
  store i32 %4641, ptr %553, align 4
  %4642 = load i32, ptr %553, align 4
  %4643 = load i32, ptr %554, align 4
  %4644 = icmp ult i32 %4642, %4643
  %4645 = zext i1 %4644 to i32
  %4646 = shl i32 %4645, 16
  %4647 = load i32, ptr %553, align 4
  %4648 = lshr i32 %4647, 16
  %4649 = add i32 %4646, %4648
  %4650 = load i32, ptr %552, align 4
  %4651 = add i32 %4650, %4649
  store i32 %4651, ptr %552, align 4
  %4652 = load i32, ptr %553, align 4
  %4653 = shl i32 %4652, 16
  store i32 %4653, ptr %553, align 4
  %4654 = load i32, ptr %553, align 4
  %4655 = load i32, ptr %555, align 4
  %4656 = add i32 %4655, %4654
  store i32 %4656, ptr %555, align 4
  %4657 = load i32, ptr %555, align 4
  %4658 = load i32, ptr %553, align 4
  %4659 = icmp ult i32 %4657, %4658
  %4660 = zext i1 %4659 to i32
  %4661 = load i32, ptr %552, align 4
  %4662 = add i32 %4661, %4660
  store i32 %4662, ptr %552, align 4
  %4663 = load i32, ptr %555, align 4
  %4664 = load ptr, ptr %547, align 8
  store i32 %4663, ptr %4664, align 4
  %4665 = load i32, ptr %552, align 4
  %4666 = load ptr, ptr %546, align 8
  store i32 %4665, ptr %4666, align 4
  %4667 = load i32, ptr %570, align 4
  %4668 = load i32, ptr %571, align 4
  %4669 = load i32, ptr %577, align 4
  %4670 = load i32, ptr %578, align 4
  store i32 %4667, ptr %556, align 4
  store i32 %4668, ptr %557, align 4
  store i32 %4669, ptr %558, align 4
  store i32 %4670, ptr %559, align 4
  store ptr %575, ptr %560, align 8
  store ptr %576, ptr %561, align 8
  %4671 = load i32, ptr %557, align 4
  %4672 = load i32, ptr %559, align 4
  %4673 = sub i32 %4671, %4672
  %4674 = load ptr, ptr %561, align 8
  store i32 %4673, ptr %4674, align 4
  %4675 = load i32, ptr %556, align 4
  %4676 = load i32, ptr %558, align 4
  %4677 = sub i32 %4675, %4676
  %4678 = load i32, ptr %557, align 4
  %4679 = load i32, ptr %559, align 4
  %4680 = icmp ult i32 %4678, %4679
  %4681 = zext i1 %4680 to i32
  %4682 = sub i32 %4677, %4681
  %4683 = load ptr, ptr %560, align 8
  store i32 %4682, ptr %4683, align 4
  br label %4684

4684:                                             ; preds = %4687, %4605
  %4685 = load i32, ptr %575, align 4
  %4686 = icmp slt i32 %4685, 0
  br i1 %4686, label %4687, label %4710

4687:                                             ; preds = %4684
  %4688 = load i32, ptr %579, align 4
  %4689 = sub i32 %4688, 65536
  store i32 %4689, ptr %579, align 4
  %4690 = load i32, ptr %572, align 4
  %4691 = shl i32 %4690, 16
  store i32 %4691, ptr %574, align 4
  %4692 = load i32, ptr %575, align 4
  %4693 = load i32, ptr %576, align 4
  %4694 = load i32, ptr %573, align 4
  %4695 = load i32, ptr %574, align 4
  store i32 %4692, ptr %562, align 4
  store i32 %4693, ptr %563, align 4
  store i32 %4694, ptr %564, align 4
  store i32 %4695, ptr %565, align 4
  store ptr %575, ptr %566, align 8
  store ptr %576, ptr %567, align 8
  %4696 = load i32, ptr %563, align 4
  %4697 = load i32, ptr %565, align 4
  %4698 = add i32 %4696, %4697
  store i32 %4698, ptr %568, align 4
  %4699 = load i32, ptr %568, align 4
  %4700 = load ptr, ptr %567, align 8
  store i32 %4699, ptr %4700, align 4
  %4701 = load i32, ptr %562, align 4
  %4702 = load i32, ptr %564, align 4
  %4703 = add i32 %4701, %4702
  %4704 = load i32, ptr %568, align 4
  %4705 = load i32, ptr %563, align 4
  %4706 = icmp ult i32 %4704, %4705
  %4707 = zext i1 %4706 to i32
  %4708 = add i32 %4703, %4707
  %4709 = load ptr, ptr %566, align 8
  store i32 %4708, ptr %4709, align 4
  br label %4684, !llvm.loop !6

4710:                                             ; preds = %4684
  %4711 = load i32, ptr %575, align 4
  %4712 = shl i32 %4711, 16
  %4713 = load i32, ptr %576, align 4
  %4714 = lshr i32 %4713, 16
  %4715 = or i32 %4712, %4714
  store i32 %4715, ptr %575, align 4
  %4716 = load i32, ptr %573, align 4
  %4717 = shl i32 %4716, 16
  %4718 = load i32, ptr %575, align 4
  %4719 = icmp ule i32 %4717, %4718
  br i1 %4719, label %4720, label %4721

4720:                                             ; preds = %4710
  br label %4725

4721:                                             ; preds = %4710
  %4722 = load i32, ptr %575, align 4
  %4723 = load i32, ptr %573, align 4
  %4724 = udiv i32 %4722, %4723
  br label %4725

4725:                                             ; preds = %4721, %4720
  %4726 = phi i32 [ 65535, %4720 ], [ %4724, %4721 ]
  %4727 = load i32, ptr %579, align 4
  %4728 = or i32 %4727, %4726
  store i32 %4728, ptr %579, align 4
  %4729 = load i32, ptr %579, align 4
  store i32 %4729, ptr %569, align 4
  br label %estimateDiv64To32.exit

estimateDiv64To32.exit:                           ; preds = %4591, %4725
  %4730 = load i32, ptr %569, align 4
  store i32 %4730, ptr %637, align 4
  %4731 = load i32, ptr %637, align 4
  %4732 = and i32 %4731, 63
  %4733 = icmp ule i32 %4732, 2
  br i1 %4733, label %4734, label %4840

4734:                                             ; preds = %estimateDiv64To32.exit
  %4735 = load i32, ptr %636, align 4
  %4736 = load i32, ptr %637, align 4
  store i32 %4735, ptr %580, align 4
  store i32 %4736, ptr %581, align 4
  store ptr %640, ptr %582, align 8
  store ptr %641, ptr %583, align 8
  %4737 = load i32, ptr %580, align 4
  %4738 = trunc i32 %4737 to i16
  store i16 %4738, ptr %585, align 2
  %4739 = load i32, ptr %580, align 4
  %4740 = lshr i32 %4739, 16
  %4741 = trunc i32 %4740 to i16
  store i16 %4741, ptr %584, align 2
  %4742 = load i32, ptr %581, align 4
  %4743 = trunc i32 %4742 to i16
  store i16 %4743, ptr %587, align 2
  %4744 = load i32, ptr %581, align 4
  %4745 = lshr i32 %4744, 16
  %4746 = trunc i32 %4745 to i16
  store i16 %4746, ptr %586, align 2
  %4747 = load i16, ptr %585, align 2
  %4748 = zext i16 %4747 to i32
  %4749 = load i16, ptr %587, align 2
  %4750 = zext i16 %4749 to i32
  %4751 = mul i32 %4748, %4750
  store i32 %4751, ptr %591, align 4
  %4752 = load i16, ptr %585, align 2
  %4753 = zext i16 %4752 to i32
  %4754 = load i16, ptr %586, align 2
  %4755 = zext i16 %4754 to i32
  %4756 = mul i32 %4753, %4755
  store i32 %4756, ptr %589, align 4
  %4757 = load i16, ptr %584, align 2
  %4758 = zext i16 %4757 to i32
  %4759 = load i16, ptr %587, align 2
  %4760 = zext i16 %4759 to i32
  %4761 = mul i32 %4758, %4760
  store i32 %4761, ptr %590, align 4
  %4762 = load i16, ptr %584, align 2
  %4763 = zext i16 %4762 to i32
  %4764 = load i16, ptr %586, align 2
  %4765 = zext i16 %4764 to i32
  %4766 = mul i32 %4763, %4765
  store i32 %4766, ptr %588, align 4
  %4767 = load i32, ptr %590, align 4
  %4768 = load i32, ptr %589, align 4
  %4769 = add i32 %4768, %4767
  store i32 %4769, ptr %589, align 4
  %4770 = load i32, ptr %589, align 4
  %4771 = load i32, ptr %590, align 4
  %4772 = icmp ult i32 %4770, %4771
  %4773 = zext i1 %4772 to i32
  %4774 = shl i32 %4773, 16
  %4775 = load i32, ptr %589, align 4
  %4776 = lshr i32 %4775, 16
  %4777 = add i32 %4774, %4776
  %4778 = load i32, ptr %588, align 4
  %4779 = add i32 %4778, %4777
  store i32 %4779, ptr %588, align 4
  %4780 = load i32, ptr %589, align 4
  %4781 = shl i32 %4780, 16
  store i32 %4781, ptr %589, align 4
  %4782 = load i32, ptr %589, align 4
  %4783 = load i32, ptr %591, align 4
  %4784 = add i32 %4783, %4782
  store i32 %4784, ptr %591, align 4
  %4785 = load i32, ptr %591, align 4
  %4786 = load i32, ptr %589, align 4
  %4787 = icmp ult i32 %4785, %4786
  %4788 = zext i1 %4787 to i32
  %4789 = load i32, ptr %588, align 4
  %4790 = add i32 %4789, %4788
  store i32 %4790, ptr %588, align 4
  %4791 = load i32, ptr %591, align 4
  %4792 = load ptr, ptr %583, align 8
  store i32 %4791, ptr %4792, align 4
  %4793 = load i32, ptr %588, align 4
  %4794 = load ptr, ptr %582, align 8
  store i32 %4793, ptr %4794, align 4
  %4795 = load i32, ptr %635, align 4
  %4796 = load i32, ptr %640, align 4
  %4797 = load i32, ptr %641, align 4
  store i32 %4795, ptr %592, align 4
  store i32 0, ptr %593, align 4
  store i32 %4796, ptr %594, align 4
  store i32 %4797, ptr %595, align 4
  store ptr %638, ptr %596, align 8
  store ptr %639, ptr %597, align 8
  %4798 = load i32, ptr %593, align 4
  %4799 = load i32, ptr %595, align 4
  %4800 = sub i32 %4798, %4799
  %4801 = load ptr, ptr %597, align 8
  store i32 %4800, ptr %4801, align 4
  %4802 = load i32, ptr %592, align 4
  %4803 = load i32, ptr %594, align 4
  %4804 = sub i32 %4802, %4803
  %4805 = load i32, ptr %593, align 4
  %4806 = load i32, ptr %595, align 4
  %4807 = icmp ult i32 %4805, %4806
  %4808 = zext i1 %4807 to i32
  %4809 = sub i32 %4804, %4808
  %4810 = load ptr, ptr %596, align 8
  store i32 %4809, ptr %4810, align 4
  br label %4811

4811:                                             ; preds = %4814, %4734
  %4812 = load i32, ptr %638, align 4
  %4813 = icmp slt i32 %4812, 0
  br i1 %4813, label %4814, label %4834

4814:                                             ; preds = %4811
  %4815 = load i32, ptr %637, align 4
  %4816 = add i32 %4815, -1
  store i32 %4816, ptr %637, align 4
  %4817 = load i32, ptr %638, align 4
  %4818 = load i32, ptr %639, align 4
  %4819 = load i32, ptr %636, align 4
  store i32 %4817, ptr %598, align 4
  store i32 %4818, ptr %599, align 4
  store i32 0, ptr %600, align 4
  store i32 %4819, ptr %601, align 4
  store ptr %638, ptr %602, align 8
  store ptr %639, ptr %603, align 8
  %4820 = load i32, ptr %599, align 4
  %4821 = load i32, ptr %601, align 4
  %4822 = add i32 %4820, %4821
  store i32 %4822, ptr %604, align 4
  %4823 = load i32, ptr %604, align 4
  %4824 = load ptr, ptr %603, align 8
  store i32 %4823, ptr %4824, align 4
  %4825 = load i32, ptr %598, align 4
  %4826 = load i32, ptr %600, align 4
  %4827 = add i32 %4825, %4826
  %4828 = load i32, ptr %604, align 4
  %4829 = load i32, ptr %599, align 4
  %4830 = icmp ult i32 %4828, %4829
  %4831 = zext i1 %4830 to i32
  %4832 = add i32 %4827, %4831
  %4833 = load ptr, ptr %602, align 8
  store i32 %4832, ptr %4833, align 4
  br label %4811, !llvm.loop !8

4834:                                             ; preds = %4811
  %4835 = load i32, ptr %639, align 4
  %4836 = icmp ne i32 %4835, 0
  %4837 = zext i1 %4836 to i32
  %4838 = load i32, ptr %637, align 4
  %4839 = or i32 %4838, %4837
  store i32 %4839, ptr %637, align 4
  br label %4840

4840:                                             ; preds = %4834, %estimateDiv64To32.exit
  %4841 = load i32, ptr %631, align 4
  %4842 = load i32, ptr %634, align 4
  %4843 = load i32, ptr %637, align 4
  store i32 %4841, ptr %618, align 4
  store i32 %4842, ptr %619, align 4
  store i32 %4843, ptr %620, align 4
  %4844 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %4844, ptr %621, align 4
  %4845 = load i32, ptr %621, align 4
  %4846 = icmp eq i32 %4845, 0
  %4847 = zext i1 %4846 to i32
  store i32 %4847, ptr %622, align 4
  store i32 64, ptr %623, align 4
  %4848 = load i32, ptr %622, align 4
  %4849 = icmp ne i32 %4848, 0
  br i1 %4849, label %4869, label %4850

4850:                                             ; preds = %4840
  %4851 = load i32, ptr %621, align 4
  %4852 = icmp eq i32 %4851, 1
  br i1 %4852, label %4853, label %4854

4853:                                             ; preds = %4850
  store i32 0, ptr %623, align 4
  br label %4868

4854:                                             ; preds = %4850
  store i32 127, ptr %623, align 4
  %4855 = load i32, ptr %618, align 4
  %4856 = icmp ne i32 %4855, 0
  br i1 %4856, label %4857, label %4862

4857:                                             ; preds = %4854
  %4858 = load i32, ptr %621, align 4
  %4859 = icmp eq i32 %4858, 3
  br i1 %4859, label %4860, label %4861

4860:                                             ; preds = %4857
  store i32 0, ptr %623, align 4
  br label %4861

4861:                                             ; preds = %4860, %4857
  br label %4867

4862:                                             ; preds = %4854
  %4863 = load i32, ptr %621, align 4
  %4864 = icmp eq i32 %4863, 2
  br i1 %4864, label %4865, label %4866

4865:                                             ; preds = %4862
  store i32 0, ptr %623, align 4
  br label %4866

4866:                                             ; preds = %4865, %4862
  br label %4867

4867:                                             ; preds = %4866, %4861
  br label %4868

4868:                                             ; preds = %4867, %4853
  br label %4869

4869:                                             ; preds = %4868, %4840
  %4870 = load i32, ptr %620, align 4
  %4871 = and i32 %4870, 127
  store i32 %4871, ptr %624, align 4
  %4872 = load i32, ptr %619, align 4
  %4873 = trunc i32 %4872 to i16
  %4874 = zext i16 %4873 to i32
  %4875 = icmp sle i32 253, %4874
  br i1 %4875, label %4876, label %4962

4876:                                             ; preds = %4869
  %4877 = load i32, ptr %619, align 4
  %4878 = icmp slt i32 253, %4877
  br i1 %4878, label %4887, label %4879

4879:                                             ; preds = %4876
  %4880 = load i32, ptr %619, align 4
  %4881 = icmp eq i32 %4880, 253
  br i1 %4881, label %4882, label %4903

4882:                                             ; preds = %4879
  %4883 = load i32, ptr %620, align 4
  %4884 = load i32, ptr %623, align 4
  %4885 = add i32 %4883, %4884
  %4886 = icmp slt i32 %4885, 0
  br i1 %4886, label %4887, label %4903

4887:                                             ; preds = %4882, %4876
  store i32 5, ptr %605, align 4
  %4888 = load i32, ptr %605, align 4
  %4889 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4890 = or i32 %4889, %4888
  store i32 %4890, ptr @movlite_inline_float_exception_flags, align 4
  %4891 = load i32, ptr %618, align 4
  store i32 %4891, ptr %606, align 4
  store i32 255, ptr %607, align 4
  store i32 0, ptr %608, align 4
  %4892 = load i32, ptr %606, align 4
  %4893 = shl i32 %4892, 31
  %4894 = load i32, ptr %607, align 4
  %4895 = shl i32 %4894, 23
  %4896 = add i32 %4893, %4895
  %4897 = load i32, ptr %608, align 4
  %4898 = add i32 %4896, %4897
  %4899 = load i32, ptr %623, align 4
  %4900 = icmp eq i32 %4899, 0
  %4901 = zext i1 %4900 to i32
  %4902 = sub i32 %4898, %4901
  store i32 %4902, ptr %617, align 4
  br label %roundAndPackFloat32.exit1

4903:                                             ; preds = %4882, %4879
  %4904 = load i32, ptr %619, align 4
  %4905 = icmp slt i32 %4904, 0
  br i1 %4905, label %4906, label %4961

4906:                                             ; preds = %4903
  %4907 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %4908 = icmp eq i32 %4907, 1
  br i1 %4908, label %4917, label %4909

4909:                                             ; preds = %4906
  %4910 = load i32, ptr %619, align 4
  %4911 = icmp slt i32 %4910, -1
  br i1 %4911, label %4917, label %4912

4912:                                             ; preds = %4909
  %4913 = load i32, ptr %620, align 4
  %4914 = load i32, ptr %623, align 4
  %4915 = add i32 %4913, %4914
  %4916 = icmp ult i32 %4915, -2147483648
  br label %4917

4917:                                             ; preds = %4912, %4909, %4906
  %4918 = phi i1 [ true, %4909 ], [ true, %4906 ], [ %4916, %4912 ]
  %4919 = zext i1 %4918 to i32
  store i32 %4919, ptr %625, align 4
  %4920 = load i32, ptr %620, align 4
  %4921 = load i32, ptr %619, align 4
  %4922 = sub nsw i32 0, %4921
  store i32 %4920, ptr %609, align 4
  store i32 %4922, ptr %610, align 4
  store ptr %620, ptr %611, align 8
  %4923 = load i32, ptr %610, align 4
  %4924 = icmp eq i32 %4923, 0
  br i1 %4924, label %4925, label %4927

4925:                                             ; preds = %4917
  %4926 = load i32, ptr %609, align 4
  store i32 %4926, ptr %612, align 4
  br label %shift32RightJamming.exit2

4927:                                             ; preds = %4917
  %4928 = load i32, ptr %610, align 4
  %4929 = icmp slt i32 %4928, 32
  br i1 %4929, label %4930, label %4942

4930:                                             ; preds = %4927
  %4931 = load i32, ptr %609, align 4
  %4932 = load i32, ptr %610, align 4
  %4933 = lshr i32 %4931, %4932
  %4934 = load i32, ptr %609, align 4
  %4935 = load i32, ptr %610, align 4
  %4936 = sub nsw i32 0, %4935
  %4937 = and i32 %4936, 31
  %4938 = shl i32 %4934, %4937
  %4939 = icmp ne i32 %4938, 0
  %4940 = zext i1 %4939 to i32
  %4941 = or i32 %4933, %4940
  store i32 %4941, ptr %612, align 4
  br label %4946

4942:                                             ; preds = %4927
  %4943 = load i32, ptr %609, align 4
  %4944 = icmp ne i32 %4943, 0
  %4945 = zext i1 %4944 to i32
  store i32 %4945, ptr %612, align 4
  br label %4946

4946:                                             ; preds = %4942, %4930
  br label %shift32RightJamming.exit2

shift32RightJamming.exit2:                        ; preds = %4925, %4946
  %4947 = load i32, ptr %612, align 4
  %4948 = load ptr, ptr %611, align 8
  store i32 %4947, ptr %4948, align 4
  store i32 0, ptr %619, align 4
  %4949 = load i32, ptr %620, align 4
  %4950 = and i32 %4949, 127
  store i32 %4950, ptr %624, align 4
  %4951 = load i32, ptr %625, align 4
  %4952 = icmp ne i32 %4951, 0
  br i1 %4952, label %4953, label %4960

4953:                                             ; preds = %shift32RightJamming.exit2
  %4954 = load i32, ptr %624, align 4
  %4955 = icmp ne i32 %4954, 0
  br i1 %4955, label %4956, label %4960

4956:                                             ; preds = %4953
  store i32 2, ptr %613, align 4
  %4957 = load i32, ptr %613, align 4
  %4958 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4959 = or i32 %4958, %4957
  store i32 %4959, ptr @movlite_inline_float_exception_flags, align 4
  br label %4960

4960:                                             ; preds = %4956, %4953, %shift32RightJamming.exit2
  br label %4961

4961:                                             ; preds = %4960, %4903
  br label %4962

4962:                                             ; preds = %4961, %4869
  %4963 = load i32, ptr %624, align 4
  %4964 = icmp ne i32 %4963, 0
  br i1 %4964, label %4965, label %4968

4965:                                             ; preds = %4962
  %4966 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4967 = or i32 %4966, 1
  store i32 %4967, ptr @movlite_inline_float_exception_flags, align 4
  br label %4968

4968:                                             ; preds = %4965, %4962
  %4969 = load i32, ptr %620, align 4
  %4970 = load i32, ptr %623, align 4
  %4971 = add i32 %4969, %4970
  %4972 = lshr i32 %4971, 7
  store i32 %4972, ptr %620, align 4
  %4973 = load i32, ptr %624, align 4
  %4974 = xor i32 %4973, 64
  %4975 = icmp eq i32 %4974, 0
  %4976 = zext i1 %4975 to i32
  %4977 = load i32, ptr %622, align 4
  %4978 = and i32 %4976, %4977
  %4979 = xor i32 %4978, -1
  %4980 = load i32, ptr %620, align 4
  %4981 = and i32 %4980, %4979
  store i32 %4981, ptr %620, align 4
  %4982 = load i32, ptr %620, align 4
  %4983 = icmp eq i32 %4982, 0
  br i1 %4983, label %4984, label %4985

4984:                                             ; preds = %4968
  store i32 0, ptr %619, align 4
  br label %4985

4985:                                             ; preds = %4984, %4968
  %4986 = load i32, ptr %618, align 4
  %4987 = load i32, ptr %619, align 4
  %4988 = load i32, ptr %620, align 4
  store i32 %4986, ptr %614, align 4
  store i32 %4987, ptr %615, align 4
  store i32 %4988, ptr %616, align 4
  %4989 = load i32, ptr %614, align 4
  %4990 = shl i32 %4989, 31
  %4991 = load i32, ptr %615, align 4
  %4992 = shl i32 %4991, 23
  %4993 = add i32 %4990, %4992
  %4994 = load i32, ptr %616, align 4
  %4995 = add i32 %4993, %4994
  store i32 %4995, ptr %617, align 4
  br label %roundAndPackFloat32.exit1

roundAndPackFloat32.exit1:                        ; preds = %4887, %4985
  %4996 = load i32, ptr %617, align 4
  store i32 %4996, ptr %626, align 4
  br label %float32_div.exit

float32_div.exit:                                 ; preds = %propagateFloat32NaN.exit9, %propagateFloat32NaN.exit6, %4320, %4324, %propagateFloat32NaN.exit, %4445, %4465, %4469, %4521, %roundAndPackFloat32.exit1
  %4997 = load i32, ptr %626, align 4
  %4998 = bitcast i32 %4997 to float
  store float %4998, ptr %689, align 4
  %4999 = load i32, ptr %687, align 4
  %5000 = load i32, ptr %688, align 4
  %5001 = load i32, ptr %689, align 4
  %5002 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %4999, i32 noundef %5000, i32 noundef %5001)
  %5003 = load float, ptr %687, align 4
  %5004 = bitcast float %5003 to i32
  %5005 = xor i32 %5004, -2147483648
  %5006 = bitcast i32 %5005 to float
  store float %5006, ptr %689, align 4
  %5007 = load i32, ptr %687, align 4
  %5008 = load i32, ptr %688, align 4
  %5009 = load i32, ptr %689, align 4
  %5010 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %5007, i32 noundef %5008, i32 noundef %5009)
  %5011 = load float, ptr %687, align 4
  %5012 = bitcast float %5011 to i32
  store i32 %5012, ptr %647, align 4
  %5013 = load i32, ptr %647, align 4
  store i32 %5013, ptr %642, align 4
  %5014 = load i32, ptr %642, align 4
  %5015 = and i32 %5014, 8388607
  store i32 %5015, ptr %651, align 4
  %5016 = load i32, ptr %647, align 4
  store i32 %5016, ptr %643, align 4
  %5017 = load i32, ptr %643, align 4
  %5018 = lshr i32 %5017, 23
  %5019 = and i32 %5018, 255
  store i32 %5019, ptr %649, align 4
  %5020 = load i32, ptr %647, align 4
  store i32 %5020, ptr %644, align 4
  %5021 = load i32, ptr %644, align 4
  %5022 = lshr i32 %5021, 31
  store i32 %5022, ptr %648, align 4
  %5023 = load i32, ptr %649, align 4
  %5024 = sub nsw i32 %5023, 158
  store i32 %5024, ptr %650, align 4
  %5025 = load i32, ptr %650, align 4
  %5026 = icmp sle i32 0, %5025
  br i1 %5026, label %5027, label %5045

5027:                                             ; preds = %float32_div.exit
  %5028 = load i32, ptr %647, align 4
  %5029 = icmp ne i32 %5028, -822083584
  br i1 %5029, label %5030, label %5044

5030:                                             ; preds = %5027
  store i32 16, ptr %645, align 4
  %5031 = load i32, ptr %645, align 4
  %5032 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5033 = or i32 %5032, %5031
  store i32 %5033, ptr @movlite_inline_float_exception_flags, align 4
  %5034 = load i32, ptr %648, align 4
  %5035 = icmp ne i32 %5034, 0
  br i1 %5035, label %5036, label %5042

5036:                                             ; preds = %5030
  %5037 = load i32, ptr %649, align 4
  %5038 = icmp eq i32 %5037, 255
  br i1 %5038, label %5039, label %5043

5039:                                             ; preds = %5036
  %5040 = load i32, ptr %651, align 4
  %5041 = icmp ne i32 %5040, 0
  br i1 %5041, label %5042, label %5043

5042:                                             ; preds = %5039, %5030
  store i32 2147483647, ptr %646, align 4
  br label %float32_to_int32_round_to_zero.exit

5043:                                             ; preds = %5039, %5036
  br label %5044

5044:                                             ; preds = %5043, %5027
  store i32 -2147483648, ptr %646, align 4
  br label %float32_to_int32_round_to_zero.exit

5045:                                             ; preds = %float32_div.exit
  %5046 = load i32, ptr %649, align 4
  %5047 = icmp sle i32 %5046, 126
  br i1 %5047, label %5048, label %5057

5048:                                             ; preds = %5045
  %5049 = load i32, ptr %649, align 4
  %5050 = load i32, ptr %651, align 4
  %5051 = or i32 %5049, %5050
  %5052 = icmp ne i32 %5051, 0
  br i1 %5052, label %5053, label %5056

5053:                                             ; preds = %5048
  %5054 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5055 = or i32 %5054, 1
  store i32 %5055, ptr @movlite_inline_float_exception_flags, align 4
  br label %5056

5056:                                             ; preds = %5053, %5048
  store i32 0, ptr %646, align 4
  br label %float32_to_int32_round_to_zero.exit

5057:                                             ; preds = %5045
  %5058 = load i32, ptr %651, align 4
  %5059 = or i32 %5058, 8388608
  %5060 = shl i32 %5059, 8
  store i32 %5060, ptr %651, align 4
  %5061 = load i32, ptr %651, align 4
  %5062 = load i32, ptr %650, align 4
  %5063 = sub nsw i32 0, %5062
  %5064 = lshr i32 %5061, %5063
  store i32 %5064, ptr %652, align 4
  %5065 = load i32, ptr %651, align 4
  %5066 = load i32, ptr %650, align 4
  %5067 = and i32 %5066, 31
  %5068 = shl i32 %5065, %5067
  %5069 = icmp ne i32 %5068, 0
  br i1 %5069, label %5070, label %5073

5070:                                             ; preds = %5057
  %5071 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5072 = or i32 %5071, 1
  store i32 %5072, ptr @movlite_inline_float_exception_flags, align 4
  br label %5073

5073:                                             ; preds = %5070, %5057
  %5074 = load i32, ptr %648, align 4
  %5075 = icmp ne i32 %5074, 0
  br i1 %5075, label %5076, label %5079

5076:                                             ; preds = %5073
  %5077 = load i32, ptr %652, align 4
  %5078 = sub nsw i32 0, %5077
  store i32 %5078, ptr %652, align 4
  br label %5079

5079:                                             ; preds = %5076, %5073
  %5080 = load i32, ptr %652, align 4
  store i32 %5080, ptr %646, align 4
  br label %float32_to_int32_round_to_zero.exit

float32_to_int32_round_to_zero.exit:              ; preds = %5042, %5044, %5056, %5079
  %5081 = load i32, ptr %646, align 4
  store i32 %5081, ptr %690, align 4
  %5082 = load i32, ptr %690, align 4
  %5083 = load i32, ptr %687, align 4
  %5084 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %5082, i32 noundef %5083)
  %5085 = load i32, ptr %690, align 4
  store i32 %5085, ptr %684, align 4
  %5086 = load i32, ptr %684, align 4
  %5087 = icmp eq i32 %5086, 0
  br i1 %5087, label %5088, label %5089

5088:                                             ; preds = %float32_to_int32_round_to_zero.exit
  store i32 0, ptr %683, align 4
  br label %int32_to_float32.exit

5089:                                             ; preds = %float32_to_int32_round_to_zero.exit
  %5090 = load i32, ptr %684, align 4
  %5091 = icmp eq i32 %5090, -2147483648
  br i1 %5091, label %5092, label %5100

5092:                                             ; preds = %5089
  store i32 1, ptr %653, align 4
  store i32 158, ptr %654, align 4
  store i32 0, ptr %655, align 4
  %5093 = load i32, ptr %653, align 4
  %5094 = shl i32 %5093, 31
  %5095 = load i32, ptr %654, align 4
  %5096 = shl i32 %5095, 23
  %5097 = add i32 %5094, %5096
  %5098 = load i32, ptr %655, align 4
  %5099 = add i32 %5097, %5098
  store i32 %5099, ptr %683, align 4
  br label %int32_to_float32.exit

5100:                                             ; preds = %5089
  %5101 = load i32, ptr %684, align 4
  %5102 = icmp slt i32 %5101, 0
  %5103 = zext i1 %5102 to i32
  store i32 %5103, ptr %685, align 4
  %5104 = load i32, ptr %685, align 4
  %5105 = load i32, ptr %685, align 4
  %5106 = icmp ne i32 %5105, 0
  br i1 %5106, label %5107, label %5110

5107:                                             ; preds = %5100
  %5108 = load i32, ptr %684, align 4
  %5109 = sub nsw i32 0, %5108
  br label %5112

5110:                                             ; preds = %5100
  %5111 = load i32, ptr %684, align 4
  br label %5112

5112:                                             ; preds = %5110, %5107
  %5113 = phi i32 [ %5109, %5107 ], [ %5111, %5110 ]
  store i32 %5104, ptr %679, align 4
  store i32 156, ptr %680, align 4
  store i32 %5113, ptr %681, align 4
  %5114 = load i32, ptr %681, align 4
  store i32 %5114, ptr %656, align 4
  store i32 0, ptr %657, align 4
  %5115 = load i32, ptr %656, align 4
  %5116 = icmp ult i32 %5115, 65536
  br i1 %5116, label %5117, label %5122

5117:                                             ; preds = %5112
  %5118 = load i32, ptr %657, align 4
  %5119 = add nsw i32 %5118, 16
  store i32 %5119, ptr %657, align 4
  %5120 = load i32, ptr %656, align 4
  %5121 = shl i32 %5120, 16
  store i32 %5121, ptr %656, align 4
  br label %5122

5122:                                             ; preds = %5117, %5112
  %5123 = load i32, ptr %656, align 4
  %5124 = icmp ult i32 %5123, 16777216
  br i1 %5124, label %5125, label %countLeadingZeros32.exit

5125:                                             ; preds = %5122
  %5126 = load i32, ptr %657, align 4
  %5127 = add nsw i32 %5126, 8
  store i32 %5127, ptr %657, align 4
  %5128 = load i32, ptr %656, align 4
  %5129 = shl i32 %5128, 8
  store i32 %5129, ptr %656, align 4
  br label %countLeadingZeros32.exit

countLeadingZeros32.exit:                         ; preds = %5122, %5125
  %5130 = load i32, ptr %656, align 4
  %5131 = lshr i32 %5130, 24
  %5132 = zext i32 %5131 to i64
  %5133 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %5132
  %5134 = load i32, ptr %5133, align 4
  %5135 = load i32, ptr %657, align 4
  %5136 = add nsw i32 %5135, %5134
  store i32 %5136, ptr %657, align 4
  %5137 = load i32, ptr %657, align 4
  %5138 = sub nsw i32 %5137, 1
  store i32 %5138, ptr %682, align 4
  %5139 = load i32, ptr %679, align 4
  %5140 = load i32, ptr %680, align 4
  %5141 = load i32, ptr %682, align 4
  %5142 = sub nsw i32 %5140, %5141
  %5143 = load i32, ptr %681, align 4
  %5144 = load i32, ptr %682, align 4
  %5145 = shl i32 %5143, %5144
  store i32 %5139, ptr %671, align 4
  store i32 %5142, ptr %672, align 4
  store i32 %5145, ptr %673, align 4
  %5146 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %5146, ptr %674, align 4
  %5147 = load i32, ptr %674, align 4
  %5148 = icmp eq i32 %5147, 0
  %5149 = zext i1 %5148 to i32
  store i32 %5149, ptr %675, align 4
  store i32 64, ptr %676, align 4
  %5150 = load i32, ptr %675, align 4
  %5151 = icmp ne i32 %5150, 0
  br i1 %5151, label %5171, label %5152

5152:                                             ; preds = %countLeadingZeros32.exit
  %5153 = load i32, ptr %674, align 4
  %5154 = icmp eq i32 %5153, 1
  br i1 %5154, label %5155, label %5156

5155:                                             ; preds = %5152
  store i32 0, ptr %676, align 4
  br label %5170

5156:                                             ; preds = %5152
  store i32 127, ptr %676, align 4
  %5157 = load i32, ptr %671, align 4
  %5158 = icmp ne i32 %5157, 0
  br i1 %5158, label %5159, label %5164

5159:                                             ; preds = %5156
  %5160 = load i32, ptr %674, align 4
  %5161 = icmp eq i32 %5160, 3
  br i1 %5161, label %5162, label %5163

5162:                                             ; preds = %5159
  store i32 0, ptr %676, align 4
  br label %5163

5163:                                             ; preds = %5162, %5159
  br label %5169

5164:                                             ; preds = %5156
  %5165 = load i32, ptr %674, align 4
  %5166 = icmp eq i32 %5165, 2
  br i1 %5166, label %5167, label %5168

5167:                                             ; preds = %5164
  store i32 0, ptr %676, align 4
  br label %5168

5168:                                             ; preds = %5167, %5164
  br label %5169

5169:                                             ; preds = %5168, %5163
  br label %5170

5170:                                             ; preds = %5169, %5155
  br label %5171

5171:                                             ; preds = %5170, %countLeadingZeros32.exit
  %5172 = load i32, ptr %673, align 4
  %5173 = and i32 %5172, 127
  store i32 %5173, ptr %677, align 4
  %5174 = load i32, ptr %672, align 4
  %5175 = trunc i32 %5174 to i16
  %5176 = zext i16 %5175 to i32
  %5177 = icmp sle i32 253, %5176
  br i1 %5177, label %5178, label %5264

5178:                                             ; preds = %5171
  %5179 = load i32, ptr %672, align 4
  %5180 = icmp slt i32 253, %5179
  br i1 %5180, label %5189, label %5181

5181:                                             ; preds = %5178
  %5182 = load i32, ptr %672, align 4
  %5183 = icmp eq i32 %5182, 253
  br i1 %5183, label %5184, label %5205

5184:                                             ; preds = %5181
  %5185 = load i32, ptr %673, align 4
  %5186 = load i32, ptr %676, align 4
  %5187 = add i32 %5185, %5186
  %5188 = icmp slt i32 %5187, 0
  br i1 %5188, label %5189, label %5205

5189:                                             ; preds = %5184, %5178
  store i32 5, ptr %658, align 4
  %5190 = load i32, ptr %658, align 4
  %5191 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5192 = or i32 %5191, %5190
  store i32 %5192, ptr @movlite_inline_float_exception_flags, align 4
  %5193 = load i32, ptr %671, align 4
  store i32 %5193, ptr %659, align 4
  store i32 255, ptr %660, align 4
  store i32 0, ptr %661, align 4
  %5194 = load i32, ptr %659, align 4
  %5195 = shl i32 %5194, 31
  %5196 = load i32, ptr %660, align 4
  %5197 = shl i32 %5196, 23
  %5198 = add i32 %5195, %5197
  %5199 = load i32, ptr %661, align 4
  %5200 = add i32 %5198, %5199
  %5201 = load i32, ptr %676, align 4
  %5202 = icmp eq i32 %5201, 0
  %5203 = zext i1 %5202 to i32
  %5204 = sub i32 %5200, %5203
  store i32 %5204, ptr %670, align 4
  br label %roundAndPackFloat32.exit

5205:                                             ; preds = %5184, %5181
  %5206 = load i32, ptr %672, align 4
  %5207 = icmp slt i32 %5206, 0
  br i1 %5207, label %5208, label %5263

5208:                                             ; preds = %5205
  %5209 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %5210 = icmp eq i32 %5209, 1
  br i1 %5210, label %5219, label %5211

5211:                                             ; preds = %5208
  %5212 = load i32, ptr %672, align 4
  %5213 = icmp slt i32 %5212, -1
  br i1 %5213, label %5219, label %5214

5214:                                             ; preds = %5211
  %5215 = load i32, ptr %673, align 4
  %5216 = load i32, ptr %676, align 4
  %5217 = add i32 %5215, %5216
  %5218 = icmp ult i32 %5217, -2147483648
  br label %5219

5219:                                             ; preds = %5214, %5211, %5208
  %5220 = phi i1 [ true, %5211 ], [ true, %5208 ], [ %5218, %5214 ]
  %5221 = zext i1 %5220 to i32
  store i32 %5221, ptr %678, align 4
  %5222 = load i32, ptr %673, align 4
  %5223 = load i32, ptr %672, align 4
  %5224 = sub nsw i32 0, %5223
  store i32 %5222, ptr %662, align 4
  store i32 %5224, ptr %663, align 4
  store ptr %673, ptr %664, align 8
  %5225 = load i32, ptr %663, align 4
  %5226 = icmp eq i32 %5225, 0
  br i1 %5226, label %5227, label %5229

5227:                                             ; preds = %5219
  %5228 = load i32, ptr %662, align 4
  store i32 %5228, ptr %665, align 4
  br label %shift32RightJamming.exit

5229:                                             ; preds = %5219
  %5230 = load i32, ptr %663, align 4
  %5231 = icmp slt i32 %5230, 32
  br i1 %5231, label %5232, label %5244

5232:                                             ; preds = %5229
  %5233 = load i32, ptr %662, align 4
  %5234 = load i32, ptr %663, align 4
  %5235 = lshr i32 %5233, %5234
  %5236 = load i32, ptr %662, align 4
  %5237 = load i32, ptr %663, align 4
  %5238 = sub nsw i32 0, %5237
  %5239 = and i32 %5238, 31
  %5240 = shl i32 %5236, %5239
  %5241 = icmp ne i32 %5240, 0
  %5242 = zext i1 %5241 to i32
  %5243 = or i32 %5235, %5242
  store i32 %5243, ptr %665, align 4
  br label %5248

5244:                                             ; preds = %5229
  %5245 = load i32, ptr %662, align 4
  %5246 = icmp ne i32 %5245, 0
  %5247 = zext i1 %5246 to i32
  store i32 %5247, ptr %665, align 4
  br label %5248

5248:                                             ; preds = %5244, %5232
  br label %shift32RightJamming.exit

shift32RightJamming.exit:                         ; preds = %5227, %5248
  %5249 = load i32, ptr %665, align 4
  %5250 = load ptr, ptr %664, align 8
  store i32 %5249, ptr %5250, align 4
  store i32 0, ptr %672, align 4
  %5251 = load i32, ptr %673, align 4
  %5252 = and i32 %5251, 127
  store i32 %5252, ptr %677, align 4
  %5253 = load i32, ptr %678, align 4
  %5254 = icmp ne i32 %5253, 0
  br i1 %5254, label %5255, label %5262

5255:                                             ; preds = %shift32RightJamming.exit
  %5256 = load i32, ptr %677, align 4
  %5257 = icmp ne i32 %5256, 0
  br i1 %5257, label %5258, label %5262

5258:                                             ; preds = %5255
  store i32 2, ptr %666, align 4
  %5259 = load i32, ptr %666, align 4
  %5260 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5261 = or i32 %5260, %5259
  store i32 %5261, ptr @movlite_inline_float_exception_flags, align 4
  br label %5262

5262:                                             ; preds = %5258, %5255, %shift32RightJamming.exit
  br label %5263

5263:                                             ; preds = %5262, %5205
  br label %5264

5264:                                             ; preds = %5263, %5171
  %5265 = load i32, ptr %677, align 4
  %5266 = icmp ne i32 %5265, 0
  br i1 %5266, label %5267, label %5270

5267:                                             ; preds = %5264
  %5268 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5269 = or i32 %5268, 1
  store i32 %5269, ptr @movlite_inline_float_exception_flags, align 4
  br label %5270

5270:                                             ; preds = %5267, %5264
  %5271 = load i32, ptr %673, align 4
  %5272 = load i32, ptr %676, align 4
  %5273 = add i32 %5271, %5272
  %5274 = lshr i32 %5273, 7
  store i32 %5274, ptr %673, align 4
  %5275 = load i32, ptr %677, align 4
  %5276 = xor i32 %5275, 64
  %5277 = icmp eq i32 %5276, 0
  %5278 = zext i1 %5277 to i32
  %5279 = load i32, ptr %675, align 4
  %5280 = and i32 %5278, %5279
  %5281 = xor i32 %5280, -1
  %5282 = load i32, ptr %673, align 4
  %5283 = and i32 %5282, %5281
  store i32 %5283, ptr %673, align 4
  %5284 = load i32, ptr %673, align 4
  %5285 = icmp eq i32 %5284, 0
  br i1 %5285, label %5286, label %5287

5286:                                             ; preds = %5270
  store i32 0, ptr %672, align 4
  br label %5287

5287:                                             ; preds = %5286, %5270
  %5288 = load i32, ptr %671, align 4
  %5289 = load i32, ptr %672, align 4
  %5290 = load i32, ptr %673, align 4
  store i32 %5288, ptr %667, align 4
  store i32 %5289, ptr %668, align 4
  store i32 %5290, ptr %669, align 4
  %5291 = load i32, ptr %667, align 4
  %5292 = shl i32 %5291, 31
  %5293 = load i32, ptr %668, align 4
  %5294 = shl i32 %5293, 23
  %5295 = add i32 %5292, %5294
  %5296 = load i32, ptr %669, align 4
  %5297 = add i32 %5295, %5296
  store i32 %5297, ptr %670, align 4
  br label %roundAndPackFloat32.exit

roundAndPackFloat32.exit:                         ; preds = %5189, %5287
  %5298 = load i32, ptr %670, align 4
  store i32 %5298, ptr %683, align 4
  br label %int32_to_float32.exit

int32_to_float32.exit:                            ; preds = %5088, %5092, %roundAndPackFloat32.exit
  %5299 = load i32, ptr %683, align 4
  %5300 = bitcast i32 %5299 to float
  store float %5300, ptr %688, align 4
  %5301 = load i32, ptr %690, align 4
  %5302 = load i32, ptr %688, align 4
  %5303 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %5301, i32 noundef %5302)
  ret i32 0
}

declare i32 @printf(ptr noundef, ...) #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

attributes #0 = { noinline nounwind optnone ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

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
