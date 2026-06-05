; ModuleID = '/Users/tg/code/LLVMmovfuscator/artifacts/movfuscator_validation/mandelbrot/mandelbrot.ll'
source_filename = "/Users/tg/code/LLVMmovfuscator/tests/cases/movfuscator_validation/mandelbrot.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@.str = private unnamed_addr constant [2 x i8] c"x\00", align 1
@.str.1 = private unnamed_addr constant [2 x i8] c".\00", align 1
@__stdoutp = external global ptr, align 8
@.str.2 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@arm_lite_block_table_main = private global [18 x ptr] [ptr @main, ptr blockaddress(@main, %2032), ptr blockaddress(@main, %2036), ptr blockaddress(@main, %4249), ptr blockaddress(@main, %4253), ptr blockaddress(@main, %7732), ptr blockaddress(@main, %7736), ptr blockaddress(@main, %9171), ptr blockaddress(@main, %9173), ptr blockaddress(@main, %15802), ptr blockaddress(@main, %15805), ptr blockaddress(@main, %15809), ptr blockaddress(@main, %15811), ptr blockaddress(@main, %15813), ptr blockaddress(@main, %15816), ptr blockaddress(@main, %15819), ptr blockaddress(@main, %15821), ptr blockaddress(@main, %15824)]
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
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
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
  %40 = alloca i32, align 4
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
  %63 = alloca i32, align 4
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
  %78 = alloca ptr, align 8
  %79 = alloca ptr, align 8
  %80 = alloca i32, align 4
  %81 = alloca i32, align 4
  %82 = alloca i32, align 4
  %83 = alloca i32, align 4
  %84 = alloca i32, align 4
  %85 = alloca i32, align 4
  %86 = alloca i32, align 4
  %87 = alloca ptr, align 8
  %88 = alloca ptr, align 8
  %89 = alloca i32, align 4
  %90 = alloca i32, align 4
  %91 = alloca i32, align 4
  %92 = alloca ptr, align 8
  %93 = alloca ptr, align 8
  %94 = alloca i16, align 2
  %95 = alloca i16, align 2
  %96 = alloca i16, align 2
  %97 = alloca i16, align 2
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
  %108 = alloca ptr, align 8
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
  %126 = alloca i32, align 4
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
  %142 = alloca i32, align 4
  %143 = alloca i32, align 4
  %144 = alloca i32, align 4
  %145 = alloca i32, align 4
  %146 = alloca i32, align 4
  %147 = alloca i32, align 4
  %148 = alloca i32, align 4
  %149 = alloca i32, align 4
  %150 = alloca i32, align 4
  %151 = alloca i32, align 4
  %152 = alloca i32, align 4
  %153 = alloca i32, align 4
  %154 = alloca i32, align 4
  %155 = alloca i32, align 4
  %156 = alloca ptr, align 8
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
  %175 = alloca ptr, align 8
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
  %198 = alloca ptr, align 8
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
  %226 = alloca i32, align 4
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
  %242 = alloca i32, align 4
  %243 = alloca i32, align 4
  %244 = alloca i32, align 4
  %245 = alloca i32, align 4
  %246 = alloca i32, align 4
  %247 = alloca i32, align 4
  %248 = alloca i32, align 4
  %249 = alloca i32, align 4
  %250 = alloca i32, align 4
  %251 = alloca i32, align 4
  %252 = alloca i32, align 4
  %253 = alloca i32, align 4
  %254 = alloca i32, align 4
  %255 = alloca i32, align 4
  %256 = alloca i32, align 4
  %257 = alloca i32, align 4
  %258 = alloca i32, align 4
  %259 = alloca i32, align 4
  %260 = alloca i32, align 4
  %261 = alloca ptr, align 8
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
  %277 = alloca ptr, align 8
  %278 = alloca i32, align 4
  %279 = alloca i32, align 4
  %280 = alloca i32, align 4
  %281 = alloca i32, align 4
  %282 = alloca i32, align 4
  %283 = alloca i32, align 4
  %284 = alloca i32, align 4
  %285 = alloca i32, align 4
  %286 = alloca i32, align 4
  %287 = alloca ptr, align 8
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
  %300 = alloca i32, align 4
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
  %319 = alloca i32, align 4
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
  %333 = alloca ptr, align 8
  %334 = alloca i32, align 4
  %335 = alloca i32, align 4
  %336 = alloca i32, align 4
  %337 = alloca i32, align 4
  %338 = alloca i32, align 4
  %339 = alloca i32, align 4
  %340 = alloca i32, align 4
  %341 = alloca i32, align 4
  %342 = alloca i32, align 4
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
  %399 = alloca ptr, align 8
  %400 = alloca ptr, align 8
  %401 = alloca i32, align 4
  %402 = alloca i32, align 4
  %403 = alloca i32, align 4
  %404 = alloca i32, align 4
  %405 = alloca i32, align 4
  %406 = alloca i32, align 4
  %407 = alloca i32, align 4
  %408 = alloca ptr, align 8
  %409 = alloca ptr, align 8
  %410 = alloca i32, align 4
  %411 = alloca i32, align 4
  %412 = alloca i32, align 4
  %413 = alloca ptr, align 8
  %414 = alloca ptr, align 8
  %415 = alloca i16, align 2
  %416 = alloca i16, align 2
  %417 = alloca i16, align 2
  %418 = alloca i16, align 2
  %419 = alloca i32, align 4
  %420 = alloca i32, align 4
  %421 = alloca i32, align 4
  %422 = alloca i32, align 4
  %423 = alloca i32, align 4
  %424 = alloca i32, align 4
  %425 = alloca i32, align 4
  %426 = alloca i32, align 4
  %427 = alloca i32, align 4
  %428 = alloca i32, align 4
  %429 = alloca ptr, align 8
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
  %441 = alloca i32, align 4
  %442 = alloca i32, align 4
  %443 = alloca i32, align 4
  %444 = alloca i32, align 4
  %445 = alloca i32, align 4
  %446 = alloca i32, align 4
  %447 = alloca i32, align 4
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
  %477 = alloca ptr, align 8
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
  %496 = alloca ptr, align 8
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
  %519 = alloca ptr, align 8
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
  %532 = alloca i32, align 4
  %533 = alloca i32, align 4
  %534 = alloca i32, align 4
  %535 = alloca i32, align 4
  %536 = alloca i32, align 4
  %537 = alloca i32, align 4
  %538 = alloca i32, align 4
  %539 = alloca i32, align 4
  %540 = alloca i32, align 4
  %541 = alloca i32, align 4
  %542 = alloca i32, align 4
  %543 = alloca i32, align 4
  %544 = alloca i32, align 4
  %545 = alloca i32, align 4
  %546 = alloca i32, align 4
  %547 = alloca i32, align 4
  %548 = alloca i32, align 4
  %549 = alloca i32, align 4
  %550 = alloca i32, align 4
  %551 = alloca i32, align 4
  %552 = alloca i32, align 4
  %553 = alloca i32, align 4
  %554 = alloca i32, align 4
  %555 = alloca i32, align 4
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
  %567 = alloca i32, align 4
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
  %583 = alloca i32, align 4
  %584 = alloca i32, align 4
  %585 = alloca i32, align 4
  %586 = alloca i32, align 4
  %587 = alloca i32, align 4
  %588 = alloca i32, align 4
  %589 = alloca i32, align 4
  %590 = alloca i32, align 4
  %591 = alloca i32, align 4
  %592 = alloca i32, align 4
  %593 = alloca i32, align 4
  %594 = alloca i32, align 4
  %595 = alloca i32, align 4
  %596 = alloca i32, align 4
  %597 = alloca i32, align 4
  %598 = alloca ptr, align 8
  %599 = alloca i32, align 4
  %600 = alloca i32, align 4
  %601 = alloca i32, align 4
  %602 = alloca i32, align 4
  %603 = alloca i32, align 4
  %604 = alloca i32, align 4
  %605 = alloca i32, align 4
  %606 = alloca i32, align 4
  %607 = alloca i32, align 4
  %608 = alloca ptr, align 8
  %609 = alloca i32, align 4
  %610 = alloca i32, align 4
  %611 = alloca i32, align 4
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
  %664 = alloca i32, align 4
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
  %687 = alloca ptr, align 8
  %688 = alloca ptr, align 8
  %689 = alloca i32, align 4
  %690 = alloca i32, align 4
  %691 = alloca i32, align 4
  %692 = alloca i32, align 4
  %693 = alloca i32, align 4
  %694 = alloca i32, align 4
  %695 = alloca i32, align 4
  %696 = alloca ptr, align 8
  %697 = alloca ptr, align 8
  %698 = alloca i32, align 4
  %699 = alloca i32, align 4
  %700 = alloca i32, align 4
  %701 = alloca ptr, align 8
  %702 = alloca ptr, align 8
  %703 = alloca i16, align 2
  %704 = alloca i16, align 2
  %705 = alloca i16, align 2
  %706 = alloca i16, align 2
  %707 = alloca i32, align 4
  %708 = alloca i32, align 4
  %709 = alloca i32, align 4
  %710 = alloca i32, align 4
  %711 = alloca i32, align 4
  %712 = alloca i32, align 4
  %713 = alloca i32, align 4
  %714 = alloca i32, align 4
  %715 = alloca i32, align 4
  %716 = alloca i32, align 4
  %717 = alloca ptr, align 8
  %718 = alloca i32, align 4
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
  %731 = alloca i32, align 4
  %732 = alloca i32, align 4
  %733 = alloca i32, align 4
  %734 = alloca i32, align 4
  %735 = alloca i32, align 4
  %736 = alloca i32, align 4
  %737 = alloca i32, align 4
  %738 = alloca i32, align 4
  %739 = alloca i32, align 4
  %740 = alloca i32, align 4
  %741 = alloca i32, align 4
  %742 = alloca i32, align 4
  %743 = alloca i32, align 4
  %744 = alloca i32, align 4
  %745 = alloca i32, align 4
  %746 = alloca i32, align 4
  %747 = alloca i32, align 4
  %748 = alloca i32, align 4
  %749 = alloca i32, align 4
  %750 = alloca i32, align 4
  %751 = alloca i32, align 4
  %752 = alloca i32, align 4
  %753 = alloca i32, align 4
  %754 = alloca i32, align 4
  %755 = alloca i32, align 4
  %756 = alloca i32, align 4
  %757 = alloca i32, align 4
  %758 = alloca i32, align 4
  %759 = alloca i32, align 4
  %760 = alloca i32, align 4
  %761 = alloca i32, align 4
  %762 = alloca i32, align 4
  %763 = alloca i32, align 4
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
  %778 = alloca i32, align 4
  %779 = alloca i32, align 4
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
  %794 = alloca i32, align 4
  %795 = alloca i32, align 4
  %796 = alloca i32, align 4
  %797 = alloca i32, align 4
  %798 = alloca ptr, align 8
  %799 = alloca ptr, align 8
  %800 = alloca i32, align 4
  %801 = alloca i32, align 4
  %802 = alloca i32, align 4
  %803 = alloca ptr, align 8
  %804 = alloca ptr, align 8
  %805 = alloca i16, align 2
  %806 = alloca i16, align 2
  %807 = alloca i16, align 2
  %808 = alloca i16, align 2
  %809 = alloca i32, align 4
  %810 = alloca i32, align 4
  %811 = alloca i32, align 4
  %812 = alloca i32, align 4
  %813 = alloca i32, align 4
  %814 = alloca i32, align 4
  %815 = alloca i32, align 4
  %816 = alloca i32, align 4
  %817 = alloca i32, align 4
  %818 = alloca i32, align 4
  %819 = alloca ptr, align 8
  %820 = alloca i32, align 4
  %821 = alloca i32, align 4
  %822 = alloca i32, align 4
  %823 = alloca i32, align 4
  %824 = alloca i32, align 4
  %825 = alloca i32, align 4
  %826 = alloca i32, align 4
  %827 = alloca i32, align 4
  %828 = alloca i32, align 4
  %829 = alloca i32, align 4
  %830 = alloca i32, align 4
  %831 = alloca i32, align 4
  %832 = alloca i32, align 4
  %833 = alloca i32, align 4
  %834 = alloca i32, align 4
  %835 = alloca i32, align 4
  %836 = alloca i32, align 4
  %837 = alloca i32, align 4
  %838 = alloca i32, align 4
  %839 = alloca i32, align 4
  %840 = alloca i32, align 4
  %841 = alloca i32, align 4
  %842 = alloca i32, align 4
  %843 = alloca i32, align 4
  %844 = alloca i32, align 4
  %845 = alloca i32, align 4
  %846 = alloca i32, align 4
  %847 = alloca i32, align 4
  %848 = alloca i32, align 4
  %849 = alloca i32, align 4
  %850 = alloca i32, align 4
  %851 = alloca i32, align 4
  %852 = alloca i32, align 4
  %853 = alloca i32, align 4
  %854 = alloca i32, align 4
  %855 = alloca i32, align 4
  %856 = alloca i32, align 4
  %857 = alloca i32, align 4
  %858 = alloca i32, align 4
  %859 = alloca i32, align 4
  %860 = alloca i32, align 4
  %861 = alloca i32, align 4
  %862 = alloca i32, align 4
  %863 = alloca i32, align 4
  %864 = alloca i32, align 4
  %865 = alloca i32, align 4
  %866 = alloca i32, align 4
  %867 = alloca ptr, align 8
  %868 = alloca i32, align 4
  %869 = alloca i32, align 4
  %870 = alloca i32, align 4
  %871 = alloca i32, align 4
  %872 = alloca i32, align 4
  %873 = alloca i32, align 4
  %874 = alloca i32, align 4
  %875 = alloca i32, align 4
  %876 = alloca i32, align 4
  %877 = alloca i32, align 4
  %878 = alloca i32, align 4
  %879 = alloca i32, align 4
  %880 = alloca i32, align 4
  %881 = alloca i32, align 4
  %882 = alloca i32, align 4
  %883 = alloca i32, align 4
  %884 = alloca i32, align 4
  %885 = alloca i32, align 4
  %886 = alloca ptr, align 8
  %887 = alloca i32, align 4
  %888 = alloca i32, align 4
  %889 = alloca i32, align 4
  %890 = alloca i32, align 4
  %891 = alloca i32, align 4
  %892 = alloca i32, align 4
  %893 = alloca i32, align 4
  %894 = alloca i32, align 4
  %895 = alloca i32, align 4
  %896 = alloca i32, align 4
  %897 = alloca i32, align 4
  %898 = alloca i32, align 4
  %899 = alloca i32, align 4
  %900 = alloca i32, align 4
  %901 = alloca i32, align 4
  %902 = alloca i32, align 4
  %903 = alloca i32, align 4
  %904 = alloca i32, align 4
  %905 = alloca i32, align 4
  %906 = alloca i32, align 4
  %907 = alloca i32, align 4
  %908 = alloca i32, align 4
  %909 = alloca ptr, align 8
  %910 = alloca i32, align 4
  %911 = alloca i32, align 4
  %912 = alloca i32, align 4
  %913 = alloca i32, align 4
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
  %925 = alloca i32, align 4
  %926 = alloca i32, align 4
  %927 = alloca i32, align 4
  %928 = alloca i32, align 4
  %929 = alloca i32, align 4
  %930 = alloca i32, align 4
  %931 = alloca i32, align 4
  %932 = alloca i32, align 4
  %933 = alloca i32, align 4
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
  %945 = alloca i32, align 4
  %946 = alloca i32, align 4
  %947 = alloca i32, align 4
  %948 = alloca i32, align 4
  %949 = alloca i32, align 4
  %950 = alloca i32, align 4
  %951 = alloca i32, align 4
  %952 = alloca i32, align 4
  %953 = alloca i32, align 4
  %954 = alloca i32, align 4
  %955 = alloca i32, align 4
  %956 = alloca i32, align 4
  %957 = alloca i32, align 4
  %958 = alloca i32, align 4
  %959 = alloca i32, align 4
  %960 = alloca i32, align 4
  %961 = alloca i32, align 4
  %962 = alloca i32, align 4
  %963 = alloca i32, align 4
  %964 = alloca i32, align 4
  %965 = alloca i32, align 4
  %966 = alloca i32, align 4
  %967 = alloca i32, align 4
  %968 = alloca i32, align 4
  %969 = alloca i32, align 4
  %970 = alloca i32, align 4
  %971 = alloca i32, align 4
  %972 = alloca ptr, align 8
  %973 = alloca i32, align 4
  %974 = alloca i32, align 4
  %975 = alloca i32, align 4
  %976 = alloca i32, align 4
  %977 = alloca i32, align 4
  %978 = alloca i32, align 4
  %979 = alloca i32, align 4
  %980 = alloca i32, align 4
  %981 = alloca i32, align 4
  %982 = alloca i32, align 4
  %983 = alloca i32, align 4
  %984 = alloca i32, align 4
  %985 = alloca i32, align 4
  %986 = alloca i32, align 4
  %987 = alloca i32, align 4
  %988 = alloca ptr, align 8
  %989 = alloca i32, align 4
  %990 = alloca i32, align 4
  %991 = alloca i32, align 4
  %992 = alloca i32, align 4
  %993 = alloca i32, align 4
  %994 = alloca i32, align 4
  %995 = alloca i32, align 4
  %996 = alloca i32, align 4
  %997 = alloca i32, align 4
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
  %1013 = alloca i32, align 4
  %1014 = alloca i32, align 4
  %1015 = alloca i32, align 4
  %1016 = alloca i32, align 4
  %1017 = alloca i32, align 4
  %1018 = alloca i32, align 4
  %1019 = alloca i32, align 4
  %1020 = alloca i32, align 4
  %1021 = alloca i32, align 4
  %1022 = alloca i32, align 4
  %1023 = alloca i32, align 4
  %1024 = alloca i32, align 4
  %1025 = alloca i32, align 4
  %1026 = alloca i32, align 4
  %1027 = alloca i32, align 4
  %1028 = alloca i32, align 4
  %1029 = alloca i32, align 4
  %1030 = alloca i32, align 4
  %1031 = alloca i32, align 4
  %1032 = alloca i32, align 4
  %1033 = alloca i32, align 4
  %1034 = alloca i32, align 4
  %1035 = alloca i32, align 4
  %1036 = alloca i32, align 4
  %1037 = alloca i32, align 4
  %1038 = alloca i32, align 4
  %1039 = alloca i32, align 4
  %1040 = alloca i32, align 4
  %1041 = alloca i32, align 4
  %1042 = alloca i32, align 4
  %1043 = alloca i32, align 4
  %1044 = alloca i32, align 4
  %1045 = alloca i32, align 4
  %1046 = alloca i32, align 4
  %1047 = alloca i32, align 4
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
  %1058 = alloca i32, align 4
  %1059 = alloca i32, align 4
  %1060 = alloca i32, align 4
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
  %1072 = alloca i32, align 4
  %1073 = alloca i32, align 4
  %1074 = alloca i32, align 4
  %1075 = alloca i32, align 4
  %1076 = alloca i32, align 4
  %1077 = alloca i32, align 4
  %1078 = alloca i32, align 4
  %1079 = alloca i32, align 4
  %1080 = alloca i32, align 4
  %1081 = alloca i32, align 4
  %1082 = alloca i32, align 4
  %1083 = alloca i32, align 4
  %1084 = alloca i32, align 4
  %1085 = alloca i32, align 4
  %1086 = alloca i32, align 4
  %1087 = alloca i32, align 4
  %1088 = alloca i32, align 4
  %1089 = alloca ptr, align 8
  %1090 = alloca ptr, align 8
  %1091 = alloca i32, align 4
  %1092 = alloca i32, align 4
  %1093 = alloca i32, align 4
  %1094 = alloca i32, align 4
  %1095 = alloca i32, align 4
  %1096 = alloca i32, align 4
  %1097 = alloca i32, align 4
  %1098 = alloca ptr, align 8
  %1099 = alloca ptr, align 8
  %1100 = alloca i32, align 4
  %1101 = alloca i32, align 4
  %1102 = alloca i32, align 4
  %1103 = alloca ptr, align 8
  %1104 = alloca ptr, align 8
  %1105 = alloca i16, align 2
  %1106 = alloca i16, align 2
  %1107 = alloca i16, align 2
  %1108 = alloca i16, align 2
  %1109 = alloca i32, align 4
  %1110 = alloca i32, align 4
  %1111 = alloca i32, align 4
  %1112 = alloca i32, align 4
  %1113 = alloca i32, align 4
  %1114 = alloca i32, align 4
  %1115 = alloca i32, align 4
  %1116 = alloca i32, align 4
  %1117 = alloca i32, align 4
  %1118 = alloca i32, align 4
  %1119 = alloca ptr, align 8
  %1120 = alloca i32, align 4
  %1121 = alloca i32, align 4
  %1122 = alloca i32, align 4
  %1123 = alloca i32, align 4
  %1124 = alloca i32, align 4
  %1125 = alloca i32, align 4
  %1126 = alloca i32, align 4
  %1127 = alloca i32, align 4
  %1128 = alloca i32, align 4
  %1129 = alloca i32, align 4
  %1130 = alloca i32, align 4
  %1131 = alloca i32, align 4
  %1132 = alloca i32, align 4
  %1133 = alloca i32, align 4
  %1134 = alloca i32, align 4
  %1135 = alloca i32, align 4
  %1136 = alloca i32, align 4
  %1137 = alloca i32, align 4
  %1138 = alloca i32, align 4
  %1139 = alloca i32, align 4
  %1140 = alloca i32, align 4
  %1141 = alloca i32, align 4
  %1142 = alloca i32, align 4
  %1143 = alloca i32, align 4
  %1144 = alloca i32, align 4
  %1145 = alloca i32, align 4
  %1146 = alloca i32, align 4
  %1147 = alloca i32, align 4
  %1148 = alloca i32, align 4
  %1149 = alloca i32, align 4
  %1150 = alloca i32, align 4
  %1151 = alloca i32, align 4
  %1152 = alloca i32, align 4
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
  %1163 = alloca i32, align 4
  %1164 = alloca i32, align 4
  %1165 = alloca i32, align 4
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
  %1177 = alloca i32, align 4
  %1178 = alloca i32, align 4
  %1179 = alloca i32, align 4
  %1180 = alloca i32, align 4
  %1181 = alloca i32, align 4
  %1182 = alloca i32, align 4
  %1183 = alloca i32, align 4
  %1184 = alloca i32, align 4
  %1185 = alloca i32, align 4
  %1186 = alloca i32, align 4
  %1187 = alloca i32, align 4
  %1188 = alloca i32, align 4
  %1189 = alloca i32, align 4
  %1190 = alloca i32, align 4
  %1191 = alloca ptr, align 8
  %1192 = alloca ptr, align 8
  %1193 = alloca i32, align 4
  %1194 = alloca i32, align 4
  %1195 = alloca i32, align 4
  %1196 = alloca i32, align 4
  %1197 = alloca i32, align 4
  %1198 = alloca i32, align 4
  %1199 = alloca i32, align 4
  %1200 = alloca ptr, align 8
  %1201 = alloca ptr, align 8
  %1202 = alloca i32, align 4
  %1203 = alloca i32, align 4
  %1204 = alloca i32, align 4
  %1205 = alloca ptr, align 8
  %1206 = alloca ptr, align 8
  %1207 = alloca i16, align 2
  %1208 = alloca i16, align 2
  %1209 = alloca i16, align 2
  %1210 = alloca i16, align 2
  %1211 = alloca i32, align 4
  %1212 = alloca i32, align 4
  %1213 = alloca i32, align 4
  %1214 = alloca i32, align 4
  %1215 = alloca i32, align 4
  %1216 = alloca i32, align 4
  %1217 = alloca i32, align 4
  %1218 = alloca i32, align 4
  %1219 = alloca i32, align 4
  %1220 = alloca i32, align 4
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
  %1231 = alloca i32, align 4
  %1232 = alloca i32, align 4
  %1233 = alloca i32, align 4
  %1234 = alloca i32, align 4
  %1235 = alloca i32, align 4
  %1236 = alloca i32, align 4
  %1237 = alloca i32, align 4
  %1238 = alloca i32, align 4
  %1239 = alloca i32, align 4
  %1240 = alloca i32, align 4
  %1241 = alloca i32, align 4
  %1242 = alloca i32, align 4
  %1243 = alloca i32, align 4
  %1244 = alloca i32, align 4
  %1245 = alloca i32, align 4
  %1246 = alloca i32, align 4
  %1247 = alloca i32, align 4
  %1248 = alloca i32, align 4
  %1249 = alloca i32, align 4
  %1250 = alloca i32, align 4
  %1251 = alloca i32, align 4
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
  %1269 = alloca ptr, align 8
  %1270 = alloca i32, align 4
  %1271 = alloca i32, align 4
  %1272 = alloca i32, align 4
  %1273 = alloca i32, align 4
  %1274 = alloca i32, align 4
  %1275 = alloca i32, align 4
  %1276 = alloca i32, align 4
  %1277 = alloca i32, align 4
  %1278 = alloca i32, align 4
  %1279 = alloca i32, align 4
  %1280 = alloca i32, align 4
  %1281 = alloca i32, align 4
  %1282 = alloca i32, align 4
  %1283 = alloca i32, align 4
  %1284 = alloca i32, align 4
  %1285 = alloca i32, align 4
  %1286 = alloca i32, align 4
  %1287 = alloca i32, align 4
  %1288 = alloca ptr, align 8
  %1289 = alloca i32, align 4
  %1290 = alloca i32, align 4
  %1291 = alloca i32, align 4
  %1292 = alloca i32, align 4
  %1293 = alloca i32, align 4
  %1294 = alloca i32, align 4
  %1295 = alloca i32, align 4
  %1296 = alloca i32, align 4
  %1297 = alloca i32, align 4
  %1298 = alloca i32, align 4
  %1299 = alloca i32, align 4
  %1300 = alloca i32, align 4
  %1301 = alloca i32, align 4
  %1302 = alloca i32, align 4
  %1303 = alloca i32, align 4
  %1304 = alloca i32, align 4
  %1305 = alloca i32, align 4
  %1306 = alloca i32, align 4
  %1307 = alloca i32, align 4
  %1308 = alloca i32, align 4
  %1309 = alloca i32, align 4
  %1310 = alloca i32, align 4
  %1311 = alloca ptr, align 8
  %1312 = alloca i32, align 4
  %1313 = alloca i32, align 4
  %1314 = alloca i32, align 4
  %1315 = alloca i32, align 4
  %1316 = alloca i32, align 4
  %1317 = alloca i32, align 4
  %1318 = alloca i32, align 4
  %1319 = alloca i32, align 4
  %1320 = alloca i32, align 4
  %1321 = alloca i32, align 4
  %1322 = alloca i32, align 4
  %1323 = alloca i32, align 4
  %1324 = alloca i32, align 4
  %1325 = alloca i32, align 4
  %1326 = alloca i32, align 4
  %1327 = alloca i32, align 4
  %1328 = alloca i32, align 4
  %1329 = alloca i32, align 4
  %1330 = alloca i32, align 4
  %1331 = alloca i32, align 4
  %1332 = alloca i32, align 4
  %1333 = alloca i32, align 4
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
  %1345 = alloca i32, align 4
  %1346 = alloca i32, align 4
  %1347 = alloca i32, align 4
  %1348 = alloca i32, align 4
  %1349 = alloca i32, align 4
  %1350 = alloca i32, align 4
  %1351 = alloca i32, align 4
  %1352 = alloca i32, align 4
  %1353 = alloca i32, align 4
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
  %1365 = alloca i32, align 4
  %1366 = alloca i32, align 4
  %1367 = alloca i32, align 4
  %1368 = alloca i32, align 4
  %1369 = alloca i32, align 4
  %1370 = alloca i32, align 4
  %1371 = alloca i32, align 4
  %1372 = alloca i32, align 4
  %1373 = alloca i32, align 4
  %1374 = alloca ptr, align 8
  %1375 = alloca i32, align 4
  %1376 = alloca i32, align 4
  %1377 = alloca i32, align 4
  %1378 = alloca i32, align 4
  %1379 = alloca i32, align 4
  %1380 = alloca i32, align 4
  %1381 = alloca i32, align 4
  %1382 = alloca i32, align 4
  %1383 = alloca i32, align 4
  %1384 = alloca i32, align 4
  %1385 = alloca i32, align 4
  %1386 = alloca i32, align 4
  %1387 = alloca i32, align 4
  %1388 = alloca i32, align 4
  %1389 = alloca i32, align 4
  %1390 = alloca ptr, align 8
  %1391 = alloca i32, align 4
  %1392 = alloca i32, align 4
  %1393 = alloca i32, align 4
  %1394 = alloca i32, align 4
  %1395 = alloca i32, align 4
  %1396 = alloca i32, align 4
  %1397 = alloca i32, align 4
  %1398 = alloca i32, align 4
  %1399 = alloca i32, align 4
  %1400 = alloca ptr, align 8
  %1401 = alloca i32, align 4
  %1402 = alloca i32, align 4
  %1403 = alloca i32, align 4
  %1404 = alloca i32, align 4
  %1405 = alloca i32, align 4
  %1406 = alloca i32, align 4
  %1407 = alloca i32, align 4
  %1408 = alloca i32, align 4
  %1409 = alloca i32, align 4
  %1410 = alloca i32, align 4
  %1411 = alloca i32, align 4
  %1412 = alloca i32, align 4
  %1413 = alloca i32, align 4
  %1414 = alloca i32, align 4
  %1415 = alloca i32, align 4
  %1416 = alloca i32, align 4
  %1417 = alloca i32, align 4
  %1418 = alloca i32, align 4
  %1419 = alloca i32, align 4
  %1420 = alloca i32, align 4
  %1421 = alloca i32, align 4
  %1422 = alloca i32, align 4
  %1423 = alloca i32, align 4
  %1424 = alloca i32, align 4
  %1425 = alloca i32, align 4
  %1426 = alloca i32, align 4
  %1427 = alloca i32, align 4
  %1428 = alloca i32, align 4
  %1429 = alloca i32, align 4
  %1430 = alloca i32, align 4
  %1431 = alloca i32, align 4
  %1432 = alloca i32, align 4
  %1433 = alloca i32, align 4
  %1434 = alloca i32, align 4
  %1435 = alloca i32, align 4
  %1436 = alloca i32, align 4
  %1437 = alloca i32, align 4
  %1438 = alloca i32, align 4
  %1439 = alloca i32, align 4
  %1440 = alloca i32, align 4
  %1441 = alloca i32, align 4
  %1442 = alloca i32, align 4
  %1443 = alloca i32, align 4
  %1444 = alloca i32, align 4
  %1445 = alloca i32, align 4
  %1446 = alloca i32, align 4
  %1447 = alloca i32, align 4
  %1448 = alloca i32, align 4
  %1449 = alloca i32, align 4
  %1450 = alloca i32, align 4
  %1451 = alloca i32, align 4
  %1452 = alloca i32, align 4
  %1453 = alloca i32, align 4
  %1454 = alloca i32, align 4
  %1455 = alloca i32, align 4
  %1456 = alloca i32, align 4
  %1457 = alloca i32, align 4
  %1458 = alloca i32, align 4
  %1459 = alloca i32, align 4
  %1460 = alloca i32, align 4
  %1461 = alloca i32, align 4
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
  %1472 = alloca i32, align 4
  %1473 = alloca i32, align 4
  %1474 = alloca ptr, align 8
  %1475 = alloca i32, align 4
  %1476 = alloca i32, align 4
  %1477 = alloca i32, align 4
  %1478 = alloca i32, align 4
  %1479 = alloca i32, align 4
  %1480 = alloca i32, align 4
  %1481 = alloca i32, align 4
  %1482 = alloca i32, align 4
  %1483 = alloca i32, align 4
  %1484 = alloca i32, align 4
  %1485 = alloca i32, align 4
  %1486 = alloca i32, align 4
  %1487 = alloca i32, align 4
  %1488 = alloca i32, align 4
  %1489 = alloca i32, align 4
  %1490 = alloca ptr, align 8
  %1491 = alloca i32, align 4
  %1492 = alloca i32, align 4
  %1493 = alloca i32, align 4
  %1494 = alloca i32, align 4
  %1495 = alloca i32, align 4
  %1496 = alloca i32, align 4
  %1497 = alloca i32, align 4
  %1498 = alloca i32, align 4
  %1499 = alloca i32, align 4
  %1500 = alloca ptr, align 8
  %1501 = alloca i32, align 4
  %1502 = alloca i32, align 4
  %1503 = alloca i32, align 4
  %1504 = alloca i32, align 4
  %1505 = alloca i32, align 4
  %1506 = alloca i32, align 4
  %1507 = alloca i32, align 4
  %1508 = alloca i32, align 4
  %1509 = alloca i32, align 4
  %1510 = alloca i32, align 4
  %1511 = alloca i32, align 4
  %1512 = alloca i32, align 4
  %1513 = alloca i32, align 4
  %1514 = alloca i32, align 4
  %1515 = alloca i32, align 4
  %1516 = alloca i32, align 4
  %1517 = alloca i32, align 4
  %1518 = alloca i32, align 4
  %1519 = alloca i32, align 4
  %1520 = alloca i32, align 4
  %1521 = alloca i32, align 4
  %1522 = alloca i32, align 4
  %1523 = alloca i32, align 4
  %1524 = alloca i32, align 4
  %1525 = alloca i32, align 4
  %1526 = alloca i32, align 4
  %1527 = alloca i32, align 4
  %1528 = alloca i32, align 4
  %1529 = alloca i32, align 4
  %1530 = alloca i32, align 4
  %1531 = alloca i32, align 4
  %1532 = alloca i32, align 4
  %1533 = alloca i32, align 4
  %1534 = alloca i32, align 4
  %1535 = alloca i32, align 4
  %1536 = alloca i32, align 4
  %1537 = alloca i32, align 4
  %1538 = alloca i32, align 4
  %1539 = alloca i32, align 4
  %1540 = alloca i32, align 4
  %1541 = alloca i32, align 4
  %1542 = alloca i32, align 4
  %1543 = alloca i32, align 4
  %1544 = alloca i32, align 4
  %1545 = alloca i32, align 4
  %1546 = alloca i32, align 4
  %1547 = alloca i32, align 4
  %1548 = alloca ptr, align 8
  %1549 = alloca i32, align 4
  %1550 = alloca i32, align 4
  %1551 = alloca i32, align 4
  %1552 = alloca i32, align 4
  %1553 = alloca i32, align 4
  %1554 = alloca i32, align 4
  %1555 = alloca i32, align 4
  %1556 = alloca i32, align 4
  %1557 = alloca i32, align 4
  %1558 = alloca i32, align 4
  %1559 = alloca i32, align 4
  %1560 = alloca i32, align 4
  %1561 = alloca i32, align 4
  %1562 = alloca i32, align 4
  %1563 = alloca i32, align 4
  %1564 = alloca i32, align 4
  %1565 = alloca i32, align 4
  %1566 = alloca i32, align 4
  %1567 = alloca ptr, align 8
  %1568 = alloca i32, align 4
  %1569 = alloca i32, align 4
  %1570 = alloca i32, align 4
  %1571 = alloca i32, align 4
  %1572 = alloca i32, align 4
  %1573 = alloca i32, align 4
  %1574 = alloca i32, align 4
  %1575 = alloca i32, align 4
  %1576 = alloca i32, align 4
  %1577 = alloca i32, align 4
  %1578 = alloca i32, align 4
  %1579 = alloca i32, align 4
  %1580 = alloca i32, align 4
  %1581 = alloca i32, align 4
  %1582 = alloca i32, align 4
  %1583 = alloca i32, align 4
  %1584 = alloca i32, align 4
  %1585 = alloca i32, align 4
  %1586 = alloca i32, align 4
  %1587 = alloca i32, align 4
  %1588 = alloca i32, align 4
  %1589 = alloca i32, align 4
  %1590 = alloca ptr, align 8
  %1591 = alloca i32, align 4
  %1592 = alloca i32, align 4
  %1593 = alloca i32, align 4
  %1594 = alloca i32, align 4
  %1595 = alloca i32, align 4
  %1596 = alloca i32, align 4
  %1597 = alloca i32, align 4
  %1598 = alloca i32, align 4
  %1599 = alloca i32, align 4
  %1600 = alloca i32, align 4
  %1601 = alloca i32, align 4
  %1602 = alloca i32, align 4
  %1603 = alloca i32, align 4
  %1604 = alloca i32, align 4
  %1605 = alloca i32, align 4
  %1606 = alloca i32, align 4
  %1607 = alloca i32, align 4
  %1608 = alloca i32, align 4
  %1609 = alloca i32, align 4
  %1610 = alloca i32, align 4
  %1611 = alloca i32, align 4
  %1612 = alloca i32, align 4
  %1613 = alloca i32, align 4
  %1614 = alloca i32, align 4
  %1615 = alloca i32, align 4
  %1616 = alloca i32, align 4
  %1617 = alloca i32, align 4
  %1618 = alloca i32, align 4
  %1619 = alloca i32, align 4
  %1620 = alloca i32, align 4
  %1621 = alloca i32, align 4
  %1622 = alloca i32, align 4
  %1623 = alloca i32, align 4
  %1624 = alloca i32, align 4
  %1625 = alloca i32, align 4
  %1626 = alloca i32, align 4
  %1627 = alloca i32, align 4
  %1628 = alloca i32, align 4
  %1629 = alloca i32, align 4
  %1630 = alloca i32, align 4
  %1631 = alloca i32, align 4
  %1632 = alloca i32, align 4
  %1633 = alloca i32, align 4
  %1634 = alloca i32, align 4
  %1635 = alloca i32, align 4
  %1636 = alloca i32, align 4
  %1637 = alloca i32, align 4
  %1638 = alloca i32, align 4
  %1639 = alloca i32, align 4
  %1640 = alloca i32, align 4
  %1641 = alloca ptr, align 8
  %1642 = alloca i32, align 4
  %1643 = alloca i32, align 4
  %1644 = alloca i32, align 4
  %1645 = alloca i32, align 4
  %1646 = alloca i32, align 4
  %1647 = alloca i32, align 4
  %1648 = alloca i32, align 4
  %1649 = alloca i32, align 4
  %1650 = alloca i32, align 4
  %1651 = alloca i32, align 4
  %1652 = alloca i32, align 4
  %1653 = alloca i32, align 4
  %1654 = alloca i32, align 4
  %1655 = alloca i32, align 4
  %1656 = alloca i32, align 4
  %1657 = alloca i32, align 4
  %1658 = alloca i32, align 4
  %1659 = alloca i32, align 4
  %1660 = alloca ptr, align 8
  %1661 = alloca i32, align 4
  %1662 = alloca i32, align 4
  %1663 = alloca i32, align 4
  %1664 = alloca i32, align 4
  %1665 = alloca i32, align 4
  %1666 = alloca i32, align 4
  %1667 = alloca i32, align 4
  %1668 = alloca i32, align 4
  %1669 = alloca i32, align 4
  %1670 = alloca i32, align 4
  %1671 = alloca i32, align 4
  %1672 = alloca i32, align 4
  %1673 = alloca i32, align 4
  %1674 = alloca i32, align 4
  %1675 = alloca i32, align 4
  %1676 = alloca i32, align 4
  %1677 = alloca i32, align 4
  %1678 = alloca i32, align 4
  %1679 = alloca i32, align 4
  %1680 = alloca i32, align 4
  %1681 = alloca i32, align 4
  %1682 = alloca i32, align 4
  %1683 = alloca ptr, align 8
  %1684 = alloca i32, align 4
  %1685 = alloca i32, align 4
  %1686 = alloca i32, align 4
  %1687 = alloca i32, align 4
  %1688 = alloca i32, align 4
  %1689 = alloca i32, align 4
  %1690 = alloca i32, align 4
  %1691 = alloca i32, align 4
  %1692 = alloca i32, align 4
  %1693 = alloca i32, align 4
  %1694 = alloca i32, align 4
  %1695 = alloca i32, align 4
  %1696 = alloca i32, align 4
  %1697 = alloca i32, align 4
  %1698 = alloca i32, align 4
  %1699 = alloca i32, align 4
  %1700 = alloca i32, align 4
  %1701 = alloca i32, align 4
  %1702 = alloca i32, align 4
  %1703 = alloca i32, align 4
  %1704 = alloca i32, align 4
  %1705 = alloca i32, align 4
  %1706 = alloca i32, align 4
  %1707 = alloca i32, align 4
  %1708 = alloca i32, align 4
  %1709 = alloca i32, align 4
  %1710 = alloca i32, align 4
  %1711 = alloca i32, align 4
  %1712 = alloca i32, align 4
  %1713 = alloca i32, align 4
  %1714 = alloca i32, align 4
  %1715 = alloca i32, align 4
  %1716 = alloca i32, align 4
  %1717 = alloca i32, align 4
  %1718 = alloca i32, align 4
  %1719 = alloca i32, align 4
  %1720 = alloca i32, align 4
  %1721 = alloca i32, align 4
  %1722 = alloca i32, align 4
  %1723 = alloca i32, align 4
  %1724 = alloca i32, align 4
  %1725 = alloca i32, align 4
  %1726 = alloca i32, align 4
  %1727 = alloca i32, align 4
  %1728 = alloca i32, align 4
  %1729 = alloca i32, align 4
  %1730 = alloca i32, align 4
  %1731 = alloca i32, align 4
  %1732 = alloca i32, align 4
  %1733 = alloca i32, align 4
  %1734 = alloca i32, align 4
  %1735 = alloca i32, align 4
  %1736 = alloca i32, align 4
  %1737 = alloca i32, align 4
  %1738 = alloca i32, align 4
  %1739 = alloca i32, align 4
  %1740 = alloca i32, align 4
  %1741 = alloca i32, align 4
  %1742 = alloca i32, align 4
  %1743 = alloca i32, align 4
  %1744 = alloca i32, align 4
  %1745 = alloca i32, align 4
  %1746 = alloca ptr, align 8
  %1747 = alloca i32, align 4
  %1748 = alloca i32, align 4
  %1749 = alloca i32, align 4
  %1750 = alloca i32, align 4
  %1751 = alloca i32, align 4
  %1752 = alloca i32, align 4
  %1753 = alloca i32, align 4
  %1754 = alloca i32, align 4
  %1755 = alloca i32, align 4
  %1756 = alloca i32, align 4
  %1757 = alloca i32, align 4
  %1758 = alloca i32, align 4
  %1759 = alloca i32, align 4
  %1760 = alloca i32, align 4
  %1761 = alloca i32, align 4
  %1762 = alloca ptr, align 8
  %1763 = alloca i32, align 4
  %1764 = alloca i32, align 4
  %1765 = alloca i32, align 4
  %1766 = alloca i32, align 4
  %1767 = alloca i32, align 4
  %1768 = alloca i32, align 4
  %1769 = alloca i32, align 4
  %1770 = alloca i32, align 4
  %1771 = alloca i32, align 4
  %1772 = alloca ptr, align 8
  %1773 = alloca i32, align 4
  %1774 = alloca i32, align 4
  %1775 = alloca i32, align 4
  %1776 = alloca i32, align 4
  %1777 = alloca i32, align 4
  %1778 = alloca i32, align 4
  %1779 = alloca i32, align 4
  %1780 = alloca i32, align 4
  %1781 = alloca i32, align 4
  %1782 = alloca i32, align 4
  %1783 = alloca i32, align 4
  %1784 = alloca i32, align 4
  %1785 = alloca i32, align 4
  %1786 = alloca i32, align 4
  %1787 = alloca i32, align 4
  %1788 = alloca i32, align 4
  %1789 = alloca i32, align 4
  %1790 = alloca i32, align 4
  %1791 = alloca i32, align 4
  %1792 = alloca i32, align 4
  %1793 = alloca i32, align 4
  %1794 = alloca i32, align 4
  %1795 = alloca i32, align 4
  %1796 = alloca i32, align 4
  %1797 = alloca i32, align 4
  %1798 = alloca i32, align 4
  %1799 = alloca i32, align 4
  %1800 = alloca i32, align 4
  %1801 = alloca i32, align 4
  %1802 = alloca i32, align 4
  %1803 = alloca i32, align 4
  %1804 = alloca i32, align 4
  %1805 = alloca i32, align 4
  %1806 = alloca i32, align 4
  %1807 = alloca i32, align 4
  %1808 = alloca i32, align 4
  %1809 = alloca i32, align 4
  %1810 = alloca i32, align 4
  %1811 = alloca i32, align 4
  %1812 = alloca i32, align 4
  %1813 = alloca i32, align 4
  %1814 = alloca i32, align 4
  %1815 = alloca i32, align 4
  %1816 = alloca i32, align 4
  %1817 = alloca i32, align 4
  %1818 = alloca i32, align 4
  %1819 = alloca i32, align 4
  %1820 = alloca i32, align 4
  %1821 = alloca i32, align 4
  %1822 = alloca i32, align 4
  %1823 = alloca i32, align 4
  %1824 = alloca i32, align 4
  %1825 = alloca i32, align 4
  %1826 = alloca i32, align 4
  %1827 = alloca i32, align 4
  %1828 = alloca i32, align 4
  %1829 = alloca i32, align 4
  %1830 = alloca i32, align 4
  %1831 = alloca i32, align 4
  %1832 = alloca i32, align 4
  %1833 = alloca i32, align 4
  %1834 = alloca i32, align 4
  %1835 = alloca i32, align 4
  %1836 = alloca i32, align 4
  %1837 = alloca i32, align 4
  %1838 = alloca i32, align 4
  %1839 = alloca i32, align 4
  %1840 = alloca i32, align 4
  %1841 = alloca i32, align 4
  %1842 = alloca i32, align 4
  %1843 = alloca i32, align 4
  %1844 = alloca i32, align 4
  %1845 = alloca i32, align 4
  %1846 = alloca i32, align 4
  %1847 = alloca i32, align 4
  %1848 = alloca i32, align 4
  %1849 = alloca i32, align 4
  %1850 = alloca i32, align 4
  %1851 = alloca ptr, align 8
  %1852 = alloca ptr, align 8
  %1853 = alloca i32, align 4
  %1854 = alloca i32, align 4
  %1855 = alloca i32, align 4
  %1856 = alloca i32, align 4
  %1857 = alloca i32, align 4
  %1858 = alloca i32, align 4
  %1859 = alloca i32, align 4
  %1860 = alloca ptr, align 8
  %1861 = alloca ptr, align 8
  %1862 = alloca i32, align 4
  %1863 = alloca i32, align 4
  %1864 = alloca i32, align 4
  %1865 = alloca ptr, align 8
  %1866 = alloca ptr, align 8
  %1867 = alloca i16, align 2
  %1868 = alloca i16, align 2
  %1869 = alloca i16, align 2
  %1870 = alloca i16, align 2
  %1871 = alloca i32, align 4
  %1872 = alloca i32, align 4
  %1873 = alloca i32, align 4
  %1874 = alloca i32, align 4
  %1875 = alloca i32, align 4
  %1876 = alloca i32, align 4
  %1877 = alloca i32, align 4
  %1878 = alloca i32, align 4
  %1879 = alloca i32, align 4
  %1880 = alloca i32, align 4
  %1881 = alloca ptr, align 8
  %1882 = alloca i32, align 4
  %1883 = alloca i32, align 4
  %1884 = alloca i32, align 4
  %1885 = alloca i32, align 4
  %1886 = alloca i32, align 4
  %1887 = alloca i32, align 4
  %1888 = alloca i32, align 4
  %1889 = alloca i32, align 4
  %1890 = alloca i32, align 4
  %1891 = alloca i32, align 4
  %1892 = alloca i32, align 4
  %1893 = alloca i32, align 4
  %1894 = alloca i32, align 4
  %1895 = alloca i32, align 4
  %1896 = alloca i32, align 4
  %1897 = alloca i32, align 4
  %1898 = alloca i32, align 4
  %1899 = alloca i32, align 4
  %1900 = alloca i32, align 4
  %1901 = alloca i32, align 4
  %1902 = alloca i32, align 4
  %1903 = alloca i32, align 4
  %1904 = alloca i32, align 4
  %1905 = alloca i32, align 4
  %1906 = alloca i32, align 4
  %1907 = alloca i32, align 4
  %1908 = alloca i32, align 4
  %1909 = alloca i32, align 4
  %1910 = alloca i32, align 4
  %1911 = alloca i32, align 4
  %1912 = alloca i32, align 4
  %1913 = alloca i32, align 4
  %1914 = alloca i32, align 4
  %1915 = alloca i32, align 4
  %1916 = alloca i32, align 4
  %1917 = alloca i32, align 4
  %1918 = alloca i32, align 4
  %1919 = alloca i32, align 4
  %1920 = alloca i32, align 4
  %1921 = alloca i32, align 4
  %1922 = alloca i32, align 4
  %1923 = alloca i32, align 4
  %1924 = alloca i32, align 4
  %1925 = alloca i32, align 4
  %1926 = alloca i32, align 4
  %1927 = alloca i32, align 4
  %1928 = alloca i32, align 4
  %1929 = alloca i32, align 4
  %1930 = alloca i32, align 4
  %1931 = alloca i32, align 4
  %1932 = alloca i32, align 4
  %1933 = alloca i32, align 4
  %1934 = alloca i32, align 4
  %1935 = alloca i32, align 4
  %1936 = alloca i32, align 4
  %1937 = alloca i32, align 4
  %1938 = alloca i32, align 4
  %1939 = alloca i32, align 4
  %1940 = alloca i32, align 4
  %1941 = alloca i32, align 4
  %1942 = alloca i32, align 4
  %1943 = alloca i32, align 4
  %1944 = alloca i32, align 4
  %1945 = alloca i32, align 4
  %1946 = alloca i32, align 4
  %1947 = alloca i32, align 4
  %1948 = alloca i32, align 4
  %1949 = alloca i32, align 4
  %1950 = alloca i32, align 4
  %1951 = alloca i32, align 4
  %1952 = alloca i32, align 4
  %1953 = alloca ptr, align 8
  %1954 = alloca ptr, align 8
  %1955 = alloca i32, align 4
  %1956 = alloca i32, align 4
  %1957 = alloca i32, align 4
  %1958 = alloca i32, align 4
  %1959 = alloca i32, align 4
  %1960 = alloca i32, align 4
  %1961 = alloca i32, align 4
  %1962 = alloca ptr, align 8
  %1963 = alloca ptr, align 8
  %1964 = alloca i32, align 4
  %1965 = alloca i32, align 4
  %1966 = alloca i32, align 4
  %1967 = alloca ptr, align 8
  %1968 = alloca ptr, align 8
  %1969 = alloca i16, align 2
  %1970 = alloca i16, align 2
  %1971 = alloca i16, align 2
  %1972 = alloca i16, align 2
  %1973 = alloca i32, align 4
  %1974 = alloca i32, align 4
  %1975 = alloca i32, align 4
  %1976 = alloca i32, align 4
  %1977 = alloca i32, align 4
  %1978 = alloca i32, align 4
  %1979 = alloca i32, align 4
  %1980 = alloca i32, align 4
  %1981 = alloca i32, align 4
  %1982 = alloca i32, align 4
  %1983 = alloca ptr, align 8
  %1984 = alloca i32, align 4
  %1985 = alloca i32, align 4
  %1986 = alloca i32, align 4
  %1987 = alloca i32, align 4
  %1988 = alloca i32, align 4
  %1989 = alloca i32, align 4
  %1990 = alloca i32, align 4
  %1991 = alloca i32, align 4
  %1992 = alloca i32, align 4
  %1993 = alloca i32, align 4
  %1994 = alloca i32, align 4
  %1995 = alloca i32, align 4
  %1996 = alloca i32, align 4
  %1997 = alloca i32, align 4
  %1998 = alloca i32, align 4
  %1999 = alloca i32, align 4
  %2000 = alloca i32, align 4
  %2001 = alloca i32, align 4
  %2002 = alloca i32, align 4
  %2003 = alloca i32, align 4
  %2004 = alloca i32, align 4
  %2005 = alloca i32, align 4
  %2006 = alloca i32, align 4
  %2007 = alloca i32, align 4
  %2008 = alloca i32, align 4
  %2009 = alloca i32, align 4
  %2010 = alloca i32, align 4
  %.reg2mem = alloca i1, align 1
  %2011 = alloca i32, align 4
  %2012 = alloca i32, align 4
  %2013 = alloca i32, align 4
  %2014 = alloca i32, align 4
  %2015 = alloca i32, align 4
  %2016 = alloca float, align 4
  %2017 = alloca float, align 4
  %2018 = alloca float, align 4
  %2019 = alloca float, align 4
  %2020 = alloca float, align 4
  %2021 = alloca float, align 4
  %2022 = alloca float, align 4
  %2023 = alloca float, align 4
  %2024 = alloca float, align 4
  %2025 = alloca float, align 4
  %2026 = alloca float, align 4
  %2027 = alloca float, align 4
  %2028 = alloca i32, align 4
  %2029 = alloca i32, align 4
  %2030 = alloca float, align 4
  %2031 = alloca float, align 4
  store i32 0, ptr %2011, align 4
  store i32 80, ptr %2014, align 4
  store i32 40, ptr %2015, align 4
  store float -2.500000e+00, ptr %2018, align 4
  store float 1.500000e+00, ptr %2019, align 4
  store float -1.000000e+00, ptr %2020, align 4
  store float 1.000000e+00, ptr %2021, align 4
  store float 0x3FA99999A0000000, ptr %2022, align 4
  store float 0x3FA99999A0000000, ptr %2023, align 4
  store i32 50, ptr %2029, align 4
  store float 2.000000e+00, ptr %2030, align 4
  store float 4.000000e+00, ptr %2031, align 4
  store i32 0, ptr %2013, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 1) #3
  br label %2032

2032:                                             ; preds = %15821, %0
  %2033 = load i32, ptr %2013, align 4
  %2034 = icmp slt i32 %2033, 40
  %2035 = zext i1 %2034 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %2035, i32 17, i32 2) #3
  br i1 %2034, label %2036, label %15824

2036:                                             ; preds = %2032
  %2037 = load i32, ptr %2013, align 4
  store i32 %2037, ptr %32, align 4
  %2038 = load i32, ptr %32, align 4
  %2039 = icmp eq i32 %2038, 0
  br i1 %2039, label %2040, label %2041

2040:                                             ; preds = %2036
  store i32 0, ptr %31, align 4
  br label %int32_to_float32.exit262

2041:                                             ; preds = %2036
  %2042 = load i32, ptr %32, align 4
  %2043 = icmp eq i32 %2042, -2147483648
  br i1 %2043, label %2044, label %2052

2044:                                             ; preds = %2041
  store i32 1, ptr %1, align 4
  store i32 158, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %2045 = load i32, ptr %1, align 4
  %2046 = shl i32 %2045, 31
  %2047 = load i32, ptr %2, align 4
  %2048 = shl i32 %2047, 23
  %2049 = add i32 %2046, %2048
  %2050 = load i32, ptr %3, align 4
  %2051 = add i32 %2049, %2050
  store i32 %2051, ptr %31, align 4
  br label %int32_to_float32.exit262

2052:                                             ; preds = %2041
  %2053 = load i32, ptr %32, align 4
  %2054 = icmp slt i32 %2053, 0
  %2055 = zext i1 %2054 to i32
  store i32 %2055, ptr %33, align 4
  %2056 = load i32, ptr %33, align 4
  %2057 = load i32, ptr %33, align 4
  %2058 = icmp ne i32 %2057, 0
  br i1 %2058, label %2059, label %2062

2059:                                             ; preds = %2052
  %2060 = load i32, ptr %32, align 4
  %2061 = sub nsw i32 0, %2060
  br label %2064

2062:                                             ; preds = %2052
  %2063 = load i32, ptr %32, align 4
  br label %2064

2064:                                             ; preds = %2062, %2059
  %2065 = phi i32 [ %2061, %2059 ], [ %2063, %2062 ]
  store i32 %2056, ptr %27, align 4
  store i32 156, ptr %28, align 4
  store i32 %2065, ptr %29, align 4
  %2066 = load i32, ptr %29, align 4
  store i32 %2066, ptr %4, align 4
  store i32 0, ptr %5, align 4
  %2067 = load i32, ptr %4, align 4
  %2068 = icmp ult i32 %2067, 65536
  br i1 %2068, label %2069, label %2074

2069:                                             ; preds = %2064
  %2070 = load i32, ptr %5, align 4
  %2071 = add nsw i32 %2070, 16
  store i32 %2071, ptr %5, align 4
  %2072 = load i32, ptr %4, align 4
  %2073 = shl i32 %2072, 16
  store i32 %2073, ptr %4, align 4
  br label %2074

2074:                                             ; preds = %2069, %2064
  %2075 = load i32, ptr %4, align 4
  %2076 = icmp ult i32 %2075, 16777216
  br i1 %2076, label %2077, label %countLeadingZeros32.exit265

2077:                                             ; preds = %2074
  %2078 = load i32, ptr %5, align 4
  %2079 = add nsw i32 %2078, 8
  store i32 %2079, ptr %5, align 4
  %2080 = load i32, ptr %4, align 4
  %2081 = shl i32 %2080, 8
  store i32 %2081, ptr %4, align 4
  br label %countLeadingZeros32.exit265

countLeadingZeros32.exit265:                      ; preds = %2074, %2077
  %2082 = load i32, ptr %4, align 4
  %2083 = lshr i32 %2082, 24
  %2084 = zext i32 %2083 to i64
  %2085 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %2084
  %2086 = load i32, ptr %2085, align 4
  %2087 = load i32, ptr %5, align 4
  %2088 = add nsw i32 %2087, %2086
  store i32 %2088, ptr %5, align 4
  %2089 = load i32, ptr %5, align 4
  %2090 = sub nsw i32 %2089, 1
  store i32 %2090, ptr %30, align 4
  %2091 = load i32, ptr %27, align 4
  %2092 = load i32, ptr %28, align 4
  %2093 = load i32, ptr %30, align 4
  %2094 = sub nsw i32 %2092, %2093
  %2095 = load i32, ptr %29, align 4
  %2096 = load i32, ptr %30, align 4
  %2097 = shl i32 %2095, %2096
  store i32 %2091, ptr %19, align 4
  store i32 %2094, ptr %20, align 4
  store i32 %2097, ptr %21, align 4
  %2098 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %2098, ptr %22, align 4
  %2099 = load i32, ptr %22, align 4
  %2100 = icmp eq i32 %2099, 0
  %2101 = zext i1 %2100 to i32
  store i32 %2101, ptr %23, align 4
  store i32 64, ptr %24, align 4
  %2102 = load i32, ptr %23, align 4
  %2103 = icmp ne i32 %2102, 0
  br i1 %2103, label %2123, label %2104

2104:                                             ; preds = %countLeadingZeros32.exit265
  %2105 = load i32, ptr %22, align 4
  %2106 = icmp eq i32 %2105, 1
  br i1 %2106, label %2107, label %2108

2107:                                             ; preds = %2104
  store i32 0, ptr %24, align 4
  br label %2122

2108:                                             ; preds = %2104
  store i32 127, ptr %24, align 4
  %2109 = load i32, ptr %19, align 4
  %2110 = icmp ne i32 %2109, 0
  br i1 %2110, label %2111, label %2116

2111:                                             ; preds = %2108
  %2112 = load i32, ptr %22, align 4
  %2113 = icmp eq i32 %2112, 3
  br i1 %2113, label %2114, label %2115

2114:                                             ; preds = %2111
  store i32 0, ptr %24, align 4
  br label %2115

2115:                                             ; preds = %2114, %2111
  br label %2121

2116:                                             ; preds = %2108
  %2117 = load i32, ptr %22, align 4
  %2118 = icmp eq i32 %2117, 2
  br i1 %2118, label %2119, label %2120

2119:                                             ; preds = %2116
  store i32 0, ptr %24, align 4
  br label %2120

2120:                                             ; preds = %2119, %2116
  br label %2121

2121:                                             ; preds = %2120, %2115
  br label %2122

2122:                                             ; preds = %2121, %2107
  br label %2123

2123:                                             ; preds = %2122, %countLeadingZeros32.exit265
  %2124 = load i32, ptr %21, align 4
  %2125 = and i32 %2124, 127
  store i32 %2125, ptr %25, align 4
  %2126 = load i32, ptr %20, align 4
  %2127 = trunc i32 %2126 to i16
  %2128 = zext i16 %2127 to i32
  %2129 = icmp sle i32 253, %2128
  br i1 %2129, label %2130, label %2216

2130:                                             ; preds = %2123
  %2131 = load i32, ptr %20, align 4
  %2132 = icmp slt i32 253, %2131
  br i1 %2132, label %2141, label %2133

2133:                                             ; preds = %2130
  %2134 = load i32, ptr %20, align 4
  %2135 = icmp eq i32 %2134, 253
  br i1 %2135, label %2136, label %2157

2136:                                             ; preds = %2133
  %2137 = load i32, ptr %21, align 4
  %2138 = load i32, ptr %24, align 4
  %2139 = add i32 %2137, %2138
  %2140 = icmp slt i32 %2139, 0
  br i1 %2140, label %2141, label %2157

2141:                                             ; preds = %2136, %2130
  store i32 5, ptr %6, align 4
  %2142 = load i32, ptr %6, align 4
  %2143 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2144 = or i32 %2143, %2142
  store i32 %2144, ptr @movlite_inline_float_exception_flags, align 4
  %2145 = load i32, ptr %19, align 4
  store i32 %2145, ptr %7, align 4
  store i32 255, ptr %8, align 4
  store i32 0, ptr %9, align 4
  %2146 = load i32, ptr %7, align 4
  %2147 = shl i32 %2146, 31
  %2148 = load i32, ptr %8, align 4
  %2149 = shl i32 %2148, 23
  %2150 = add i32 %2147, %2149
  %2151 = load i32, ptr %9, align 4
  %2152 = add i32 %2150, %2151
  %2153 = load i32, ptr %24, align 4
  %2154 = icmp eq i32 %2153, 0
  %2155 = zext i1 %2154 to i32
  %2156 = sub i32 %2152, %2155
  store i32 %2156, ptr %18, align 4
  br label %roundAndPackFloat32.exit263

2157:                                             ; preds = %2136, %2133
  %2158 = load i32, ptr %20, align 4
  %2159 = icmp slt i32 %2158, 0
  br i1 %2159, label %2160, label %2215

2160:                                             ; preds = %2157
  %2161 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %2162 = icmp eq i32 %2161, 1
  br i1 %2162, label %2171, label %2163

2163:                                             ; preds = %2160
  %2164 = load i32, ptr %20, align 4
  %2165 = icmp slt i32 %2164, -1
  br i1 %2165, label %2171, label %2166

2166:                                             ; preds = %2163
  %2167 = load i32, ptr %21, align 4
  %2168 = load i32, ptr %24, align 4
  %2169 = add i32 %2167, %2168
  %2170 = icmp ult i32 %2169, -2147483648
  br label %2171

2171:                                             ; preds = %2166, %2163, %2160
  %2172 = phi i1 [ true, %2163 ], [ true, %2160 ], [ %2170, %2166 ]
  %2173 = zext i1 %2172 to i32
  store i32 %2173, ptr %26, align 4
  %2174 = load i32, ptr %21, align 4
  %2175 = load i32, ptr %20, align 4
  %2176 = sub nsw i32 0, %2175
  store i32 %2174, ptr %10, align 4
  store i32 %2176, ptr %11, align 4
  store ptr %21, ptr %12, align 8
  %2177 = load i32, ptr %11, align 4
  %2178 = icmp eq i32 %2177, 0
  br i1 %2178, label %2179, label %2181

2179:                                             ; preds = %2171
  %2180 = load i32, ptr %10, align 4
  store i32 %2180, ptr %13, align 4
  br label %shift32RightJamming.exit264

2181:                                             ; preds = %2171
  %2182 = load i32, ptr %11, align 4
  %2183 = icmp slt i32 %2182, 32
  br i1 %2183, label %2184, label %2196

2184:                                             ; preds = %2181
  %2185 = load i32, ptr %10, align 4
  %2186 = load i32, ptr %11, align 4
  %2187 = lshr i32 %2185, %2186
  %2188 = load i32, ptr %10, align 4
  %2189 = load i32, ptr %11, align 4
  %2190 = sub nsw i32 0, %2189
  %2191 = and i32 %2190, 31
  %2192 = shl i32 %2188, %2191
  %2193 = icmp ne i32 %2192, 0
  %2194 = zext i1 %2193 to i32
  %2195 = or i32 %2187, %2194
  store i32 %2195, ptr %13, align 4
  br label %2200

2196:                                             ; preds = %2181
  %2197 = load i32, ptr %10, align 4
  %2198 = icmp ne i32 %2197, 0
  %2199 = zext i1 %2198 to i32
  store i32 %2199, ptr %13, align 4
  br label %2200

2200:                                             ; preds = %2196, %2184
  br label %shift32RightJamming.exit264

shift32RightJamming.exit264:                      ; preds = %2179, %2200
  %2201 = load i32, ptr %13, align 4
  %2202 = load ptr, ptr %12, align 8
  store i32 %2201, ptr %2202, align 4
  store i32 0, ptr %20, align 4
  %2203 = load i32, ptr %21, align 4
  %2204 = and i32 %2203, 127
  store i32 %2204, ptr %25, align 4
  %2205 = load i32, ptr %26, align 4
  %2206 = icmp ne i32 %2205, 0
  br i1 %2206, label %2207, label %2214

2207:                                             ; preds = %shift32RightJamming.exit264
  %2208 = load i32, ptr %25, align 4
  %2209 = icmp ne i32 %2208, 0
  br i1 %2209, label %2210, label %2214

2210:                                             ; preds = %2207
  store i32 2, ptr %14, align 4
  %2211 = load i32, ptr %14, align 4
  %2212 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2213 = or i32 %2212, %2211
  store i32 %2213, ptr @movlite_inline_float_exception_flags, align 4
  br label %2214

2214:                                             ; preds = %2210, %2207, %shift32RightJamming.exit264
  br label %2215

2215:                                             ; preds = %2214, %2157
  br label %2216

2216:                                             ; preds = %2215, %2123
  %2217 = load i32, ptr %25, align 4
  %2218 = icmp ne i32 %2217, 0
  br i1 %2218, label %2219, label %2222

2219:                                             ; preds = %2216
  %2220 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2221 = or i32 %2220, 1
  store i32 %2221, ptr @movlite_inline_float_exception_flags, align 4
  br label %2222

2222:                                             ; preds = %2219, %2216
  %2223 = load i32, ptr %21, align 4
  %2224 = load i32, ptr %24, align 4
  %2225 = add i32 %2223, %2224
  %2226 = lshr i32 %2225, 7
  store i32 %2226, ptr %21, align 4
  %2227 = load i32, ptr %25, align 4
  %2228 = xor i32 %2227, 64
  %2229 = icmp eq i32 %2228, 0
  %2230 = zext i1 %2229 to i32
  %2231 = load i32, ptr %23, align 4
  %2232 = and i32 %2230, %2231
  %2233 = xor i32 %2232, -1
  %2234 = load i32, ptr %21, align 4
  %2235 = and i32 %2234, %2233
  store i32 %2235, ptr %21, align 4
  %2236 = load i32, ptr %21, align 4
  %2237 = icmp eq i32 %2236, 0
  br i1 %2237, label %2238, label %2239

2238:                                             ; preds = %2222
  store i32 0, ptr %20, align 4
  br label %2239

2239:                                             ; preds = %2238, %2222
  %2240 = load i32, ptr %19, align 4
  %2241 = load i32, ptr %20, align 4
  %2242 = load i32, ptr %21, align 4
  store i32 %2240, ptr %15, align 4
  store i32 %2241, ptr %16, align 4
  store i32 %2242, ptr %17, align 4
  %2243 = load i32, ptr %15, align 4
  %2244 = shl i32 %2243, 31
  %2245 = load i32, ptr %16, align 4
  %2246 = shl i32 %2245, 23
  %2247 = add i32 %2244, %2246
  %2248 = load i32, ptr %17, align 4
  %2249 = add i32 %2247, %2248
  store i32 %2249, ptr %18, align 4
  br label %roundAndPackFloat32.exit263

roundAndPackFloat32.exit263:                      ; preds = %2141, %2239
  %2250 = load i32, ptr %18, align 4
  store i32 %2250, ptr %31, align 4
  br label %int32_to_float32.exit262

int32_to_float32.exit262:                         ; preds = %2040, %2044, %roundAndPackFloat32.exit263
  %2251 = load i32, ptr %31, align 4
  %2252 = bitcast i32 %2251 to float
  %2253 = load float, ptr %2023, align 4
  %2254 = bitcast float %2252 to i32
  %2255 = bitcast float %2253 to i32
  store i32 %2254, ptr %124, align 4
  store i32 %2255, ptr %125, align 4
  %2256 = load i32, ptr %124, align 4
  store i32 %2256, ptr %34, align 4
  %2257 = load i32, ptr %34, align 4
  %2258 = and i32 %2257, 8388607
  store i32 %2258, ptr %132, align 4
  %2259 = load i32, ptr %124, align 4
  store i32 %2259, ptr %35, align 4
  %2260 = load i32, ptr %35, align 4
  %2261 = lshr i32 %2260, 23
  %2262 = and i32 %2261, 255
  store i32 %2262, ptr %129, align 4
  %2263 = load i32, ptr %124, align 4
  store i32 %2263, ptr %36, align 4
  %2264 = load i32, ptr %36, align 4
  %2265 = lshr i32 %2264, 31
  store i32 %2265, ptr %126, align 4
  %2266 = load i32, ptr %125, align 4
  store i32 %2266, ptr %37, align 4
  %2267 = load i32, ptr %37, align 4
  %2268 = and i32 %2267, 8388607
  store i32 %2268, ptr %133, align 4
  %2269 = load i32, ptr %125, align 4
  store i32 %2269, ptr %38, align 4
  %2270 = load i32, ptr %38, align 4
  %2271 = lshr i32 %2270, 23
  %2272 = and i32 %2271, 255
  store i32 %2272, ptr %130, align 4
  %2273 = load i32, ptr %125, align 4
  store i32 %2273, ptr %39, align 4
  %2274 = load i32, ptr %39, align 4
  %2275 = lshr i32 %2274, 31
  store i32 %2275, ptr %127, align 4
  %2276 = load i32, ptr %126, align 4
  %2277 = load i32, ptr %127, align 4
  %2278 = xor i32 %2276, %2277
  store i32 %2278, ptr %128, align 4
  %2279 = load i32, ptr %129, align 4
  %2280 = icmp eq i32 %2279, 255
  br i1 %2280, label %2281, label %2414

2281:                                             ; preds = %int32_to_float32.exit262
  %2282 = load i32, ptr %132, align 4
  %2283 = icmp ne i32 %2282, 0
  br i1 %2283, label %2290, label %2284

2284:                                             ; preds = %2281
  %2285 = load i32, ptr %130, align 4
  %2286 = icmp eq i32 %2285, 255
  br i1 %2286, label %2287, label %2396

2287:                                             ; preds = %2284
  %2288 = load i32, ptr %133, align 4
  %2289 = icmp ne i32 %2288, 0
  br i1 %2289, label %2290, label %2396

2290:                                             ; preds = %2287, %2281
  %2291 = load i32, ptr %124, align 4
  %2292 = load i32, ptr %125, align 4
  store i32 %2291, ptr %46, align 4
  store i32 %2292, ptr %47, align 4
  %2293 = load i32, ptr %46, align 4
  store i32 %2293, ptr %40, align 4
  %2294 = load i32, ptr %40, align 4
  %2295 = shl i32 %2294, 1
  %2296 = icmp ult i32 -16777216, %2295
  %2297 = zext i1 %2296 to i32
  store i32 %2297, ptr %48, align 4
  %2298 = load i32, ptr %46, align 4
  store i32 %2298, ptr %41, align 4
  %2299 = load i32, ptr %41, align 4
  %2300 = lshr i32 %2299, 22
  %2301 = and i32 %2300, 511
  %2302 = icmp eq i32 %2301, 510
  br i1 %2302, label %2303, label %float32_is_signaling_nan.exit261

2303:                                             ; preds = %2290
  %2304 = load i32, ptr %41, align 4
  %2305 = and i32 %2304, 4194303
  %2306 = icmp ne i32 %2305, 0
  br label %float32_is_signaling_nan.exit261

float32_is_signaling_nan.exit261:                 ; preds = %2290, %2303
  %2307 = phi i1 [ false, %2290 ], [ %2306, %2303 ]
  %2308 = zext i1 %2307 to i32
  store i32 %2308, ptr %49, align 4
  %2309 = load i32, ptr %47, align 4
  store i32 %2309, ptr %42, align 4
  %2310 = load i32, ptr %42, align 4
  %2311 = shl i32 %2310, 1
  %2312 = icmp ult i32 -16777216, %2311
  %2313 = zext i1 %2312 to i32
  store i32 %2313, ptr %50, align 4
  %2314 = load i32, ptr %47, align 4
  store i32 %2314, ptr %43, align 4
  %2315 = load i32, ptr %43, align 4
  %2316 = lshr i32 %2315, 22
  %2317 = and i32 %2316, 511
  %2318 = icmp eq i32 %2317, 510
  br i1 %2318, label %2319, label %float32_is_signaling_nan.exit260

2319:                                             ; preds = %float32_is_signaling_nan.exit261
  %2320 = load i32, ptr %43, align 4
  %2321 = and i32 %2320, 4194303
  %2322 = icmp ne i32 %2321, 0
  br label %float32_is_signaling_nan.exit260

float32_is_signaling_nan.exit260:                 ; preds = %float32_is_signaling_nan.exit261, %2319
  %2323 = phi i1 [ false, %float32_is_signaling_nan.exit261 ], [ %2322, %2319 ]
  %2324 = zext i1 %2323 to i32
  store i32 %2324, ptr %51, align 4
  %2325 = load i32, ptr %46, align 4
  %2326 = or i32 %2325, 4194304
  store i32 %2326, ptr %46, align 4
  %2327 = load i32, ptr %47, align 4
  %2328 = or i32 %2327, 4194304
  store i32 %2328, ptr %47, align 4
  %2329 = load i32, ptr %49, align 4
  %2330 = load i32, ptr %51, align 4
  %2331 = or i32 %2329, %2330
  %2332 = icmp ne i32 %2331, 0
  br i1 %2332, label %2333, label %2337

2333:                                             ; preds = %float32_is_signaling_nan.exit260
  store i32 16, ptr %44, align 4
  %2334 = load i32, ptr %44, align 4
  %2335 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2336 = or i32 %2335, %2334
  store i32 %2336, ptr @movlite_inline_float_exception_flags, align 4
  br label %2337

2337:                                             ; preds = %2333, %float32_is_signaling_nan.exit260
  %2338 = load i32, ptr %49, align 4
  %2339 = icmp ne i32 %2338, 0
  br i1 %2339, label %2340, label %2353

2340:                                             ; preds = %2337
  %2341 = load i32, ptr %51, align 4
  %2342 = icmp ne i32 %2341, 0
  br i1 %2342, label %2343, label %2344

2343:                                             ; preds = %2340
  br label %2367

2344:                                             ; preds = %2340
  %2345 = load i32, ptr %50, align 4
  %2346 = icmp ne i32 %2345, 0
  br i1 %2346, label %2347, label %2349

2347:                                             ; preds = %2344
  %2348 = load i32, ptr %47, align 4
  br label %2351

2349:                                             ; preds = %2344
  %2350 = load i32, ptr %46, align 4
  br label %2351

2351:                                             ; preds = %2349, %2347
  %2352 = phi i32 [ %2348, %2347 ], [ %2350, %2349 ]
  store i32 %2352, ptr %45, align 4
  br label %propagateFloat32NaN.exit259

2353:                                             ; preds = %2337
  %2354 = load i32, ptr %48, align 4
  %2355 = icmp ne i32 %2354, 0
  br i1 %2355, label %2356, label %2393

2356:                                             ; preds = %2353
  %2357 = load i32, ptr %51, align 4
  %2358 = load i32, ptr %50, align 4
  %2359 = icmp ne i32 %2358, 0
  %2360 = xor i1 %2359, true
  %2361 = zext i1 %2360 to i32
  %2362 = or i32 %2357, %2361
  %2363 = icmp ne i32 %2362, 0
  br i1 %2363, label %2364, label %2366

2364:                                             ; preds = %2356
  %2365 = load i32, ptr %46, align 4
  store i32 %2365, ptr %45, align 4
  br label %propagateFloat32NaN.exit259

2366:                                             ; preds = %2356
  br label %2367

2367:                                             ; preds = %2366, %2343
  %2368 = load i32, ptr %46, align 4
  %2369 = shl i32 %2368, 1
  %2370 = load i32, ptr %47, align 4
  %2371 = shl i32 %2370, 1
  %2372 = icmp ult i32 %2369, %2371
  br i1 %2372, label %2373, label %2375

2373:                                             ; preds = %2367
  %2374 = load i32, ptr %47, align 4
  store i32 %2374, ptr %45, align 4
  br label %propagateFloat32NaN.exit259

2375:                                             ; preds = %2367
  %2376 = load i32, ptr %47, align 4
  %2377 = shl i32 %2376, 1
  %2378 = load i32, ptr %46, align 4
  %2379 = shl i32 %2378, 1
  %2380 = icmp ult i32 %2377, %2379
  br i1 %2380, label %2381, label %2383

2381:                                             ; preds = %2375
  %2382 = load i32, ptr %46, align 4
  store i32 %2382, ptr %45, align 4
  br label %propagateFloat32NaN.exit259

2383:                                             ; preds = %2375
  %2384 = load i32, ptr %46, align 4
  %2385 = load i32, ptr %47, align 4
  %2386 = icmp ult i32 %2384, %2385
  br i1 %2386, label %2387, label %2389

2387:                                             ; preds = %2383
  %2388 = load i32, ptr %46, align 4
  br label %2391

2389:                                             ; preds = %2383
  %2390 = load i32, ptr %47, align 4
  br label %2391

2391:                                             ; preds = %2389, %2387
  %2392 = phi i32 [ %2388, %2387 ], [ %2390, %2389 ]
  store i32 %2392, ptr %45, align 4
  br label %propagateFloat32NaN.exit259

2393:                                             ; preds = %2353
  %2394 = load i32, ptr %47, align 4
  store i32 %2394, ptr %45, align 4
  br label %propagateFloat32NaN.exit259

propagateFloat32NaN.exit259:                      ; preds = %2351, %2364, %2373, %2381, %2391, %2393
  %2395 = load i32, ptr %45, align 4
  store i32 %2395, ptr %123, align 4
  br label %float32_mul.exit251

2396:                                             ; preds = %2287, %2284
  %2397 = load i32, ptr %130, align 4
  %2398 = load i32, ptr %133, align 4
  %2399 = or i32 %2397, %2398
  %2400 = icmp eq i32 %2399, 0
  br i1 %2400, label %2401, label %2405

2401:                                             ; preds = %2396
  store i32 16, ptr %52, align 4
  %2402 = load i32, ptr %52, align 4
  %2403 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2404 = or i32 %2403, %2402
  store i32 %2404, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %123, align 4
  br label %float32_mul.exit251

2405:                                             ; preds = %2396
  %2406 = load i32, ptr %128, align 4
  store i32 %2406, ptr %53, align 4
  store i32 255, ptr %54, align 4
  store i32 0, ptr %55, align 4
  %2407 = load i32, ptr %53, align 4
  %2408 = shl i32 %2407, 31
  %2409 = load i32, ptr %54, align 4
  %2410 = shl i32 %2409, 23
  %2411 = add i32 %2408, %2410
  %2412 = load i32, ptr %55, align 4
  %2413 = add i32 %2411, %2412
  store i32 %2413, ptr %123, align 4
  br label %float32_mul.exit251

2414:                                             ; preds = %int32_to_float32.exit262
  %2415 = load i32, ptr %130, align 4
  %2416 = icmp eq i32 %2415, 255
  br i1 %2416, label %2417, label %2544

2417:                                             ; preds = %2414
  %2418 = load i32, ptr %133, align 4
  %2419 = icmp ne i32 %2418, 0
  br i1 %2419, label %2420, label %2526

2420:                                             ; preds = %2417
  %2421 = load i32, ptr %124, align 4
  %2422 = load i32, ptr %125, align 4
  store i32 %2421, ptr %62, align 4
  store i32 %2422, ptr %63, align 4
  %2423 = load i32, ptr %62, align 4
  store i32 %2423, ptr %56, align 4
  %2424 = load i32, ptr %56, align 4
  %2425 = shl i32 %2424, 1
  %2426 = icmp ult i32 -16777216, %2425
  %2427 = zext i1 %2426 to i32
  store i32 %2427, ptr %64, align 4
  %2428 = load i32, ptr %62, align 4
  store i32 %2428, ptr %57, align 4
  %2429 = load i32, ptr %57, align 4
  %2430 = lshr i32 %2429, 22
  %2431 = and i32 %2430, 511
  %2432 = icmp eq i32 %2431, 510
  br i1 %2432, label %2433, label %float32_is_signaling_nan.exit258

2433:                                             ; preds = %2420
  %2434 = load i32, ptr %57, align 4
  %2435 = and i32 %2434, 4194303
  %2436 = icmp ne i32 %2435, 0
  br label %float32_is_signaling_nan.exit258

float32_is_signaling_nan.exit258:                 ; preds = %2420, %2433
  %2437 = phi i1 [ false, %2420 ], [ %2436, %2433 ]
  %2438 = zext i1 %2437 to i32
  store i32 %2438, ptr %65, align 4
  %2439 = load i32, ptr %63, align 4
  store i32 %2439, ptr %58, align 4
  %2440 = load i32, ptr %58, align 4
  %2441 = shl i32 %2440, 1
  %2442 = icmp ult i32 -16777216, %2441
  %2443 = zext i1 %2442 to i32
  store i32 %2443, ptr %66, align 4
  %2444 = load i32, ptr %63, align 4
  store i32 %2444, ptr %59, align 4
  %2445 = load i32, ptr %59, align 4
  %2446 = lshr i32 %2445, 22
  %2447 = and i32 %2446, 511
  %2448 = icmp eq i32 %2447, 510
  br i1 %2448, label %2449, label %float32_is_signaling_nan.exit257

2449:                                             ; preds = %float32_is_signaling_nan.exit258
  %2450 = load i32, ptr %59, align 4
  %2451 = and i32 %2450, 4194303
  %2452 = icmp ne i32 %2451, 0
  br label %float32_is_signaling_nan.exit257

float32_is_signaling_nan.exit257:                 ; preds = %float32_is_signaling_nan.exit258, %2449
  %2453 = phi i1 [ false, %float32_is_signaling_nan.exit258 ], [ %2452, %2449 ]
  %2454 = zext i1 %2453 to i32
  store i32 %2454, ptr %67, align 4
  %2455 = load i32, ptr %62, align 4
  %2456 = or i32 %2455, 4194304
  store i32 %2456, ptr %62, align 4
  %2457 = load i32, ptr %63, align 4
  %2458 = or i32 %2457, 4194304
  store i32 %2458, ptr %63, align 4
  %2459 = load i32, ptr %65, align 4
  %2460 = load i32, ptr %67, align 4
  %2461 = or i32 %2459, %2460
  %2462 = icmp ne i32 %2461, 0
  br i1 %2462, label %2463, label %2467

2463:                                             ; preds = %float32_is_signaling_nan.exit257
  store i32 16, ptr %60, align 4
  %2464 = load i32, ptr %60, align 4
  %2465 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2466 = or i32 %2465, %2464
  store i32 %2466, ptr @movlite_inline_float_exception_flags, align 4
  br label %2467

2467:                                             ; preds = %2463, %float32_is_signaling_nan.exit257
  %2468 = load i32, ptr %65, align 4
  %2469 = icmp ne i32 %2468, 0
  br i1 %2469, label %2470, label %2483

2470:                                             ; preds = %2467
  %2471 = load i32, ptr %67, align 4
  %2472 = icmp ne i32 %2471, 0
  br i1 %2472, label %2473, label %2474

2473:                                             ; preds = %2470
  br label %2497

2474:                                             ; preds = %2470
  %2475 = load i32, ptr %66, align 4
  %2476 = icmp ne i32 %2475, 0
  br i1 %2476, label %2477, label %2479

2477:                                             ; preds = %2474
  %2478 = load i32, ptr %63, align 4
  br label %2481

2479:                                             ; preds = %2474
  %2480 = load i32, ptr %62, align 4
  br label %2481

2481:                                             ; preds = %2479, %2477
  %2482 = phi i32 [ %2478, %2477 ], [ %2480, %2479 ]
  store i32 %2482, ptr %61, align 4
  br label %propagateFloat32NaN.exit256

2483:                                             ; preds = %2467
  %2484 = load i32, ptr %64, align 4
  %2485 = icmp ne i32 %2484, 0
  br i1 %2485, label %2486, label %2523

2486:                                             ; preds = %2483
  %2487 = load i32, ptr %67, align 4
  %2488 = load i32, ptr %66, align 4
  %2489 = icmp ne i32 %2488, 0
  %2490 = xor i1 %2489, true
  %2491 = zext i1 %2490 to i32
  %2492 = or i32 %2487, %2491
  %2493 = icmp ne i32 %2492, 0
  br i1 %2493, label %2494, label %2496

2494:                                             ; preds = %2486
  %2495 = load i32, ptr %62, align 4
  store i32 %2495, ptr %61, align 4
  br label %propagateFloat32NaN.exit256

2496:                                             ; preds = %2486
  br label %2497

2497:                                             ; preds = %2496, %2473
  %2498 = load i32, ptr %62, align 4
  %2499 = shl i32 %2498, 1
  %2500 = load i32, ptr %63, align 4
  %2501 = shl i32 %2500, 1
  %2502 = icmp ult i32 %2499, %2501
  br i1 %2502, label %2503, label %2505

2503:                                             ; preds = %2497
  %2504 = load i32, ptr %63, align 4
  store i32 %2504, ptr %61, align 4
  br label %propagateFloat32NaN.exit256

2505:                                             ; preds = %2497
  %2506 = load i32, ptr %63, align 4
  %2507 = shl i32 %2506, 1
  %2508 = load i32, ptr %62, align 4
  %2509 = shl i32 %2508, 1
  %2510 = icmp ult i32 %2507, %2509
  br i1 %2510, label %2511, label %2513

2511:                                             ; preds = %2505
  %2512 = load i32, ptr %62, align 4
  store i32 %2512, ptr %61, align 4
  br label %propagateFloat32NaN.exit256

2513:                                             ; preds = %2505
  %2514 = load i32, ptr %62, align 4
  %2515 = load i32, ptr %63, align 4
  %2516 = icmp ult i32 %2514, %2515
  br i1 %2516, label %2517, label %2519

2517:                                             ; preds = %2513
  %2518 = load i32, ptr %62, align 4
  br label %2521

2519:                                             ; preds = %2513
  %2520 = load i32, ptr %63, align 4
  br label %2521

2521:                                             ; preds = %2519, %2517
  %2522 = phi i32 [ %2518, %2517 ], [ %2520, %2519 ]
  store i32 %2522, ptr %61, align 4
  br label %propagateFloat32NaN.exit256

2523:                                             ; preds = %2483
  %2524 = load i32, ptr %63, align 4
  store i32 %2524, ptr %61, align 4
  br label %propagateFloat32NaN.exit256

propagateFloat32NaN.exit256:                      ; preds = %2481, %2494, %2503, %2511, %2521, %2523
  %2525 = load i32, ptr %61, align 4
  store i32 %2525, ptr %123, align 4
  br label %float32_mul.exit251

2526:                                             ; preds = %2417
  %2527 = load i32, ptr %129, align 4
  %2528 = load i32, ptr %132, align 4
  %2529 = or i32 %2527, %2528
  %2530 = icmp eq i32 %2529, 0
  br i1 %2530, label %2531, label %2535

2531:                                             ; preds = %2526
  store i32 16, ptr %68, align 4
  %2532 = load i32, ptr %68, align 4
  %2533 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2534 = or i32 %2533, %2532
  store i32 %2534, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %123, align 4
  br label %float32_mul.exit251

2535:                                             ; preds = %2526
  %2536 = load i32, ptr %128, align 4
  store i32 %2536, ptr %69, align 4
  store i32 255, ptr %70, align 4
  store i32 0, ptr %71, align 4
  %2537 = load i32, ptr %69, align 4
  %2538 = shl i32 %2537, 31
  %2539 = load i32, ptr %70, align 4
  %2540 = shl i32 %2539, 23
  %2541 = add i32 %2538, %2540
  %2542 = load i32, ptr %71, align 4
  %2543 = add i32 %2541, %2542
  store i32 %2543, ptr %123, align 4
  br label %float32_mul.exit251

2544:                                             ; preds = %2414
  %2545 = load i32, ptr %129, align 4
  %2546 = icmp eq i32 %2545, 0
  br i1 %2546, label %2547, label %2593

2547:                                             ; preds = %2544
  %2548 = load i32, ptr %132, align 4
  %2549 = icmp eq i32 %2548, 0
  br i1 %2549, label %2550, label %2559

2550:                                             ; preds = %2547
  %2551 = load i32, ptr %128, align 4
  store i32 %2551, ptr %72, align 4
  store i32 0, ptr %73, align 4
  store i32 0, ptr %74, align 4
  %2552 = load i32, ptr %72, align 4
  %2553 = shl i32 %2552, 31
  %2554 = load i32, ptr %73, align 4
  %2555 = shl i32 %2554, 23
  %2556 = add i32 %2553, %2555
  %2557 = load i32, ptr %74, align 4
  %2558 = add i32 %2556, %2557
  store i32 %2558, ptr %123, align 4
  br label %float32_mul.exit251

2559:                                             ; preds = %2547
  %2560 = load i32, ptr %132, align 4
  store i32 %2560, ptr %77, align 4
  store ptr %129, ptr %78, align 8
  store ptr %132, ptr %79, align 8
  %2561 = load i32, ptr %77, align 4
  store i32 %2561, ptr %75, align 4
  store i32 0, ptr %76, align 4
  %2562 = load i32, ptr %75, align 4
  %2563 = icmp ult i32 %2562, 65536
  br i1 %2563, label %2564, label %2569

2564:                                             ; preds = %2559
  %2565 = load i32, ptr %76, align 4
  %2566 = add nsw i32 %2565, 16
  store i32 %2566, ptr %76, align 4
  %2567 = load i32, ptr %75, align 4
  %2568 = shl i32 %2567, 16
  store i32 %2568, ptr %75, align 4
  br label %2569

2569:                                             ; preds = %2564, %2559
  %2570 = load i32, ptr %75, align 4
  %2571 = icmp ult i32 %2570, 16777216
  br i1 %2571, label %2572, label %countLeadingZeros32.exit255

2572:                                             ; preds = %2569
  %2573 = load i32, ptr %76, align 4
  %2574 = add nsw i32 %2573, 8
  store i32 %2574, ptr %76, align 4
  %2575 = load i32, ptr %75, align 4
  %2576 = shl i32 %2575, 8
  store i32 %2576, ptr %75, align 4
  br label %countLeadingZeros32.exit255

countLeadingZeros32.exit255:                      ; preds = %2569, %2572
  %2577 = load i32, ptr %75, align 4
  %2578 = lshr i32 %2577, 24
  %2579 = zext i32 %2578 to i64
  %2580 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %2579
  %2581 = load i32, ptr %2580, align 4
  %2582 = load i32, ptr %76, align 4
  %2583 = add nsw i32 %2582, %2581
  store i32 %2583, ptr %76, align 4
  %2584 = load i32, ptr %76, align 4
  %2585 = sub nsw i32 %2584, 8
  store i32 %2585, ptr %80, align 4
  %2586 = load i32, ptr %77, align 4
  %2587 = load i32, ptr %80, align 4
  %2588 = shl i32 %2586, %2587
  %2589 = load ptr, ptr %79, align 8
  store i32 %2588, ptr %2589, align 4
  %2590 = load i32, ptr %80, align 4
  %2591 = sub nsw i32 1, %2590
  %2592 = load ptr, ptr %78, align 8
  store i32 %2591, ptr %2592, align 4
  br label %2593

2593:                                             ; preds = %countLeadingZeros32.exit255, %2544
  %2594 = load i32, ptr %130, align 4
  %2595 = icmp eq i32 %2594, 0
  br i1 %2595, label %2596, label %2642

2596:                                             ; preds = %2593
  %2597 = load i32, ptr %133, align 4
  %2598 = icmp eq i32 %2597, 0
  br i1 %2598, label %2599, label %2608

2599:                                             ; preds = %2596
  %2600 = load i32, ptr %128, align 4
  store i32 %2600, ptr %81, align 4
  store i32 0, ptr %82, align 4
  store i32 0, ptr %83, align 4
  %2601 = load i32, ptr %81, align 4
  %2602 = shl i32 %2601, 31
  %2603 = load i32, ptr %82, align 4
  %2604 = shl i32 %2603, 23
  %2605 = add i32 %2602, %2604
  %2606 = load i32, ptr %83, align 4
  %2607 = add i32 %2605, %2606
  store i32 %2607, ptr %123, align 4
  br label %float32_mul.exit251

2608:                                             ; preds = %2596
  %2609 = load i32, ptr %133, align 4
  store i32 %2609, ptr %86, align 4
  store ptr %130, ptr %87, align 8
  store ptr %133, ptr %88, align 8
  %2610 = load i32, ptr %86, align 4
  store i32 %2610, ptr %84, align 4
  store i32 0, ptr %85, align 4
  %2611 = load i32, ptr %84, align 4
  %2612 = icmp ult i32 %2611, 65536
  br i1 %2612, label %2613, label %2618

2613:                                             ; preds = %2608
  %2614 = load i32, ptr %85, align 4
  %2615 = add nsw i32 %2614, 16
  store i32 %2615, ptr %85, align 4
  %2616 = load i32, ptr %84, align 4
  %2617 = shl i32 %2616, 16
  store i32 %2617, ptr %84, align 4
  br label %2618

2618:                                             ; preds = %2613, %2608
  %2619 = load i32, ptr %84, align 4
  %2620 = icmp ult i32 %2619, 16777216
  br i1 %2620, label %2621, label %countLeadingZeros32.exit254

2621:                                             ; preds = %2618
  %2622 = load i32, ptr %85, align 4
  %2623 = add nsw i32 %2622, 8
  store i32 %2623, ptr %85, align 4
  %2624 = load i32, ptr %84, align 4
  %2625 = shl i32 %2624, 8
  store i32 %2625, ptr %84, align 4
  br label %countLeadingZeros32.exit254

countLeadingZeros32.exit254:                      ; preds = %2618, %2621
  %2626 = load i32, ptr %84, align 4
  %2627 = lshr i32 %2626, 24
  %2628 = zext i32 %2627 to i64
  %2629 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %2628
  %2630 = load i32, ptr %2629, align 4
  %2631 = load i32, ptr %85, align 4
  %2632 = add nsw i32 %2631, %2630
  store i32 %2632, ptr %85, align 4
  %2633 = load i32, ptr %85, align 4
  %2634 = sub nsw i32 %2633, 8
  store i32 %2634, ptr %89, align 4
  %2635 = load i32, ptr %86, align 4
  %2636 = load i32, ptr %89, align 4
  %2637 = shl i32 %2635, %2636
  %2638 = load ptr, ptr %88, align 8
  store i32 %2637, ptr %2638, align 4
  %2639 = load i32, ptr %89, align 4
  %2640 = sub nsw i32 1, %2639
  %2641 = load ptr, ptr %87, align 8
  store i32 %2640, ptr %2641, align 4
  br label %2642

2642:                                             ; preds = %countLeadingZeros32.exit254, %2593
  %2643 = load i32, ptr %129, align 4
  %2644 = load i32, ptr %130, align 4
  %2645 = add nsw i32 %2643, %2644
  %2646 = sub nsw i32 %2645, 127
  store i32 %2646, ptr %131, align 4
  %2647 = load i32, ptr %132, align 4
  %2648 = or i32 %2647, 8388608
  %2649 = shl i32 %2648, 7
  store i32 %2649, ptr %132, align 4
  %2650 = load i32, ptr %133, align 4
  %2651 = or i32 %2650, 8388608
  %2652 = shl i32 %2651, 8
  store i32 %2652, ptr %133, align 4
  %2653 = load i32, ptr %132, align 4
  %2654 = load i32, ptr %133, align 4
  store i32 %2653, ptr %90, align 4
  store i32 %2654, ptr %91, align 4
  store ptr %134, ptr %92, align 8
  store ptr %135, ptr %93, align 8
  %2655 = load i32, ptr %90, align 4
  %2656 = trunc i32 %2655 to i16
  store i16 %2656, ptr %95, align 2
  %2657 = load i32, ptr %90, align 4
  %2658 = lshr i32 %2657, 16
  %2659 = trunc i32 %2658 to i16
  store i16 %2659, ptr %94, align 2
  %2660 = load i32, ptr %91, align 4
  %2661 = trunc i32 %2660 to i16
  store i16 %2661, ptr %97, align 2
  %2662 = load i32, ptr %91, align 4
  %2663 = lshr i32 %2662, 16
  %2664 = trunc i32 %2663 to i16
  store i16 %2664, ptr %96, align 2
  %2665 = load i16, ptr %95, align 2
  %2666 = zext i16 %2665 to i32
  %2667 = load i16, ptr %97, align 2
  %2668 = zext i16 %2667 to i32
  %2669 = mul i32 %2666, %2668
  store i32 %2669, ptr %101, align 4
  %2670 = load i16, ptr %95, align 2
  %2671 = zext i16 %2670 to i32
  %2672 = load i16, ptr %96, align 2
  %2673 = zext i16 %2672 to i32
  %2674 = mul i32 %2671, %2673
  store i32 %2674, ptr %99, align 4
  %2675 = load i16, ptr %94, align 2
  %2676 = zext i16 %2675 to i32
  %2677 = load i16, ptr %97, align 2
  %2678 = zext i16 %2677 to i32
  %2679 = mul i32 %2676, %2678
  store i32 %2679, ptr %100, align 4
  %2680 = load i16, ptr %94, align 2
  %2681 = zext i16 %2680 to i32
  %2682 = load i16, ptr %96, align 2
  %2683 = zext i16 %2682 to i32
  %2684 = mul i32 %2681, %2683
  store i32 %2684, ptr %98, align 4
  %2685 = load i32, ptr %100, align 4
  %2686 = load i32, ptr %99, align 4
  %2687 = add i32 %2686, %2685
  store i32 %2687, ptr %99, align 4
  %2688 = load i32, ptr %99, align 4
  %2689 = load i32, ptr %100, align 4
  %2690 = icmp ult i32 %2688, %2689
  %2691 = zext i1 %2690 to i32
  %2692 = shl i32 %2691, 16
  %2693 = load i32, ptr %99, align 4
  %2694 = lshr i32 %2693, 16
  %2695 = add i32 %2692, %2694
  %2696 = load i32, ptr %98, align 4
  %2697 = add i32 %2696, %2695
  store i32 %2697, ptr %98, align 4
  %2698 = load i32, ptr %99, align 4
  %2699 = shl i32 %2698, 16
  store i32 %2699, ptr %99, align 4
  %2700 = load i32, ptr %99, align 4
  %2701 = load i32, ptr %101, align 4
  %2702 = add i32 %2701, %2700
  store i32 %2702, ptr %101, align 4
  %2703 = load i32, ptr %101, align 4
  %2704 = load i32, ptr %99, align 4
  %2705 = icmp ult i32 %2703, %2704
  %2706 = zext i1 %2705 to i32
  %2707 = load i32, ptr %98, align 4
  %2708 = add i32 %2707, %2706
  store i32 %2708, ptr %98, align 4
  %2709 = load i32, ptr %101, align 4
  %2710 = load ptr, ptr %93, align 8
  store i32 %2709, ptr %2710, align 4
  %2711 = load i32, ptr %98, align 4
  %2712 = load ptr, ptr %92, align 8
  store i32 %2711, ptr %2712, align 4
  %2713 = load i32, ptr %135, align 4
  %2714 = icmp ne i32 %2713, 0
  %2715 = zext i1 %2714 to i32
  %2716 = load i32, ptr %134, align 4
  %2717 = or i32 %2716, %2715
  store i32 %2717, ptr %134, align 4
  %2718 = load i32, ptr %134, align 4
  %2719 = shl i32 %2718, 1
  %2720 = icmp sle i32 0, %2719
  br i1 %2720, label %2721, label %2726

2721:                                             ; preds = %2642
  %2722 = load i32, ptr %134, align 4
  %2723 = shl i32 %2722, 1
  store i32 %2723, ptr %134, align 4
  %2724 = load i32, ptr %131, align 4
  %2725 = add nsw i32 %2724, -1
  store i32 %2725, ptr %131, align 4
  br label %2726

2726:                                             ; preds = %2721, %2642
  %2727 = load i32, ptr %128, align 4
  %2728 = load i32, ptr %131, align 4
  %2729 = load i32, ptr %134, align 4
  store i32 %2727, ptr %115, align 4
  store i32 %2728, ptr %116, align 4
  store i32 %2729, ptr %117, align 4
  %2730 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %2730, ptr %118, align 4
  %2731 = load i32, ptr %118, align 4
  %2732 = icmp eq i32 %2731, 0
  %2733 = zext i1 %2732 to i32
  store i32 %2733, ptr %119, align 4
  store i32 64, ptr %120, align 4
  %2734 = load i32, ptr %119, align 4
  %2735 = icmp ne i32 %2734, 0
  br i1 %2735, label %2755, label %2736

2736:                                             ; preds = %2726
  %2737 = load i32, ptr %118, align 4
  %2738 = icmp eq i32 %2737, 1
  br i1 %2738, label %2739, label %2740

2739:                                             ; preds = %2736
  store i32 0, ptr %120, align 4
  br label %2754

2740:                                             ; preds = %2736
  store i32 127, ptr %120, align 4
  %2741 = load i32, ptr %115, align 4
  %2742 = icmp ne i32 %2741, 0
  br i1 %2742, label %2743, label %2748

2743:                                             ; preds = %2740
  %2744 = load i32, ptr %118, align 4
  %2745 = icmp eq i32 %2744, 3
  br i1 %2745, label %2746, label %2747

2746:                                             ; preds = %2743
  store i32 0, ptr %120, align 4
  br label %2747

2747:                                             ; preds = %2746, %2743
  br label %2753

2748:                                             ; preds = %2740
  %2749 = load i32, ptr %118, align 4
  %2750 = icmp eq i32 %2749, 2
  br i1 %2750, label %2751, label %2752

2751:                                             ; preds = %2748
  store i32 0, ptr %120, align 4
  br label %2752

2752:                                             ; preds = %2751, %2748
  br label %2753

2753:                                             ; preds = %2752, %2747
  br label %2754

2754:                                             ; preds = %2753, %2739
  br label %2755

2755:                                             ; preds = %2754, %2726
  %2756 = load i32, ptr %117, align 4
  %2757 = and i32 %2756, 127
  store i32 %2757, ptr %121, align 4
  %2758 = load i32, ptr %116, align 4
  %2759 = trunc i32 %2758 to i16
  %2760 = zext i16 %2759 to i32
  %2761 = icmp sle i32 253, %2760
  br i1 %2761, label %2762, label %2848

2762:                                             ; preds = %2755
  %2763 = load i32, ptr %116, align 4
  %2764 = icmp slt i32 253, %2763
  br i1 %2764, label %2773, label %2765

2765:                                             ; preds = %2762
  %2766 = load i32, ptr %116, align 4
  %2767 = icmp eq i32 %2766, 253
  br i1 %2767, label %2768, label %2789

2768:                                             ; preds = %2765
  %2769 = load i32, ptr %117, align 4
  %2770 = load i32, ptr %120, align 4
  %2771 = add i32 %2769, %2770
  %2772 = icmp slt i32 %2771, 0
  br i1 %2772, label %2773, label %2789

2773:                                             ; preds = %2768, %2762
  store i32 5, ptr %102, align 4
  %2774 = load i32, ptr %102, align 4
  %2775 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2776 = or i32 %2775, %2774
  store i32 %2776, ptr @movlite_inline_float_exception_flags, align 4
  %2777 = load i32, ptr %115, align 4
  store i32 %2777, ptr %103, align 4
  store i32 255, ptr %104, align 4
  store i32 0, ptr %105, align 4
  %2778 = load i32, ptr %103, align 4
  %2779 = shl i32 %2778, 31
  %2780 = load i32, ptr %104, align 4
  %2781 = shl i32 %2780, 23
  %2782 = add i32 %2779, %2781
  %2783 = load i32, ptr %105, align 4
  %2784 = add i32 %2782, %2783
  %2785 = load i32, ptr %120, align 4
  %2786 = icmp eq i32 %2785, 0
  %2787 = zext i1 %2786 to i32
  %2788 = sub i32 %2784, %2787
  store i32 %2788, ptr %114, align 4
  br label %roundAndPackFloat32.exit252

2789:                                             ; preds = %2768, %2765
  %2790 = load i32, ptr %116, align 4
  %2791 = icmp slt i32 %2790, 0
  br i1 %2791, label %2792, label %2847

2792:                                             ; preds = %2789
  %2793 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %2794 = icmp eq i32 %2793, 1
  br i1 %2794, label %2803, label %2795

2795:                                             ; preds = %2792
  %2796 = load i32, ptr %116, align 4
  %2797 = icmp slt i32 %2796, -1
  br i1 %2797, label %2803, label %2798

2798:                                             ; preds = %2795
  %2799 = load i32, ptr %117, align 4
  %2800 = load i32, ptr %120, align 4
  %2801 = add i32 %2799, %2800
  %2802 = icmp ult i32 %2801, -2147483648
  br label %2803

2803:                                             ; preds = %2798, %2795, %2792
  %2804 = phi i1 [ true, %2795 ], [ true, %2792 ], [ %2802, %2798 ]
  %2805 = zext i1 %2804 to i32
  store i32 %2805, ptr %122, align 4
  %2806 = load i32, ptr %117, align 4
  %2807 = load i32, ptr %116, align 4
  %2808 = sub nsw i32 0, %2807
  store i32 %2806, ptr %106, align 4
  store i32 %2808, ptr %107, align 4
  store ptr %117, ptr %108, align 8
  %2809 = load i32, ptr %107, align 4
  %2810 = icmp eq i32 %2809, 0
  br i1 %2810, label %2811, label %2813

2811:                                             ; preds = %2803
  %2812 = load i32, ptr %106, align 4
  store i32 %2812, ptr %109, align 4
  br label %shift32RightJamming.exit253

2813:                                             ; preds = %2803
  %2814 = load i32, ptr %107, align 4
  %2815 = icmp slt i32 %2814, 32
  br i1 %2815, label %2816, label %2828

2816:                                             ; preds = %2813
  %2817 = load i32, ptr %106, align 4
  %2818 = load i32, ptr %107, align 4
  %2819 = lshr i32 %2817, %2818
  %2820 = load i32, ptr %106, align 4
  %2821 = load i32, ptr %107, align 4
  %2822 = sub nsw i32 0, %2821
  %2823 = and i32 %2822, 31
  %2824 = shl i32 %2820, %2823
  %2825 = icmp ne i32 %2824, 0
  %2826 = zext i1 %2825 to i32
  %2827 = or i32 %2819, %2826
  store i32 %2827, ptr %109, align 4
  br label %2832

2828:                                             ; preds = %2813
  %2829 = load i32, ptr %106, align 4
  %2830 = icmp ne i32 %2829, 0
  %2831 = zext i1 %2830 to i32
  store i32 %2831, ptr %109, align 4
  br label %2832

2832:                                             ; preds = %2828, %2816
  br label %shift32RightJamming.exit253

shift32RightJamming.exit253:                      ; preds = %2811, %2832
  %2833 = load i32, ptr %109, align 4
  %2834 = load ptr, ptr %108, align 8
  store i32 %2833, ptr %2834, align 4
  store i32 0, ptr %116, align 4
  %2835 = load i32, ptr %117, align 4
  %2836 = and i32 %2835, 127
  store i32 %2836, ptr %121, align 4
  %2837 = load i32, ptr %122, align 4
  %2838 = icmp ne i32 %2837, 0
  br i1 %2838, label %2839, label %2846

2839:                                             ; preds = %shift32RightJamming.exit253
  %2840 = load i32, ptr %121, align 4
  %2841 = icmp ne i32 %2840, 0
  br i1 %2841, label %2842, label %2846

2842:                                             ; preds = %2839
  store i32 2, ptr %110, align 4
  %2843 = load i32, ptr %110, align 4
  %2844 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2845 = or i32 %2844, %2843
  store i32 %2845, ptr @movlite_inline_float_exception_flags, align 4
  br label %2846

2846:                                             ; preds = %2842, %2839, %shift32RightJamming.exit253
  br label %2847

2847:                                             ; preds = %2846, %2789
  br label %2848

2848:                                             ; preds = %2847, %2755
  %2849 = load i32, ptr %121, align 4
  %2850 = icmp ne i32 %2849, 0
  br i1 %2850, label %2851, label %2854

2851:                                             ; preds = %2848
  %2852 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2853 = or i32 %2852, 1
  store i32 %2853, ptr @movlite_inline_float_exception_flags, align 4
  br label %2854

2854:                                             ; preds = %2851, %2848
  %2855 = load i32, ptr %117, align 4
  %2856 = load i32, ptr %120, align 4
  %2857 = add i32 %2855, %2856
  %2858 = lshr i32 %2857, 7
  store i32 %2858, ptr %117, align 4
  %2859 = load i32, ptr %121, align 4
  %2860 = xor i32 %2859, 64
  %2861 = icmp eq i32 %2860, 0
  %2862 = zext i1 %2861 to i32
  %2863 = load i32, ptr %119, align 4
  %2864 = and i32 %2862, %2863
  %2865 = xor i32 %2864, -1
  %2866 = load i32, ptr %117, align 4
  %2867 = and i32 %2866, %2865
  store i32 %2867, ptr %117, align 4
  %2868 = load i32, ptr %117, align 4
  %2869 = icmp eq i32 %2868, 0
  br i1 %2869, label %2870, label %2871

2870:                                             ; preds = %2854
  store i32 0, ptr %116, align 4
  br label %2871

2871:                                             ; preds = %2870, %2854
  %2872 = load i32, ptr %115, align 4
  %2873 = load i32, ptr %116, align 4
  %2874 = load i32, ptr %117, align 4
  store i32 %2872, ptr %111, align 4
  store i32 %2873, ptr %112, align 4
  store i32 %2874, ptr %113, align 4
  %2875 = load i32, ptr %111, align 4
  %2876 = shl i32 %2875, 31
  %2877 = load i32, ptr %112, align 4
  %2878 = shl i32 %2877, 23
  %2879 = add i32 %2876, %2878
  %2880 = load i32, ptr %113, align 4
  %2881 = add i32 %2879, %2880
  store i32 %2881, ptr %114, align 4
  br label %roundAndPackFloat32.exit252

roundAndPackFloat32.exit252:                      ; preds = %2773, %2871
  %2882 = load i32, ptr %114, align 4
  store i32 %2882, ptr %123, align 4
  br label %float32_mul.exit251

float32_mul.exit251:                              ; preds = %propagateFloat32NaN.exit259, %2401, %2405, %propagateFloat32NaN.exit256, %2531, %2535, %2550, %2599, %roundAndPackFloat32.exit252
  %2883 = load i32, ptr %123, align 4
  %2884 = bitcast i32 %2883 to float
  %2885 = bitcast float %2884 to i32
  store i32 -1082130432, ptr %318, align 4
  store i32 %2885, ptr %319, align 4
  %2886 = load i32, ptr %318, align 4
  store i32 %2886, ptr %136, align 4
  %2887 = load i32, ptr %136, align 4
  %2888 = lshr i32 %2887, 31
  store i32 %2888, ptr %320, align 4
  %2889 = load i32, ptr %319, align 4
  store i32 %2889, ptr %137, align 4
  %2890 = load i32, ptr %137, align 4
  %2891 = lshr i32 %2890, 31
  store i32 %2891, ptr %321, align 4
  %2892 = load i32, ptr %320, align 4
  %2893 = load i32, ptr %321, align 4
  %2894 = icmp eq i32 %2892, %2893
  br i1 %2894, label %2895, label %3553

2895:                                             ; preds = %float32_mul.exit251
  %2896 = load i32, ptr %318, align 4
  %2897 = load i32, ptr %319, align 4
  %2898 = load i32, ptr %320, align 4
  store i32 %2896, ptr %214, align 4
  store i32 %2897, ptr %215, align 4
  store i32 %2898, ptr %216, align 4
  %2899 = load i32, ptr %214, align 4
  store i32 %2899, ptr %138, align 4
  %2900 = load i32, ptr %138, align 4
  %2901 = and i32 %2900, 8388607
  store i32 %2901, ptr %220, align 4
  %2902 = load i32, ptr %214, align 4
  store i32 %2902, ptr %139, align 4
  %2903 = load i32, ptr %139, align 4
  %2904 = lshr i32 %2903, 23
  %2905 = and i32 %2904, 255
  store i32 %2905, ptr %217, align 4
  %2906 = load i32, ptr %215, align 4
  store i32 %2906, ptr %140, align 4
  %2907 = load i32, ptr %140, align 4
  %2908 = and i32 %2907, 8388607
  store i32 %2908, ptr %221, align 4
  %2909 = load i32, ptr %215, align 4
  store i32 %2909, ptr %141, align 4
  %2910 = load i32, ptr %141, align 4
  %2911 = lshr i32 %2910, 23
  %2912 = and i32 %2911, 255
  store i32 %2912, ptr %218, align 4
  %2913 = load i32, ptr %217, align 4
  %2914 = load i32, ptr %218, align 4
  %2915 = sub nsw i32 %2913, %2914
  store i32 %2915, ptr %223, align 4
  %2916 = load i32, ptr %220, align 4
  %2917 = shl i32 %2916, 6
  store i32 %2917, ptr %220, align 4
  %2918 = load i32, ptr %221, align 4
  %2919 = shl i32 %2918, 6
  store i32 %2919, ptr %221, align 4
  %2920 = load i32, ptr %223, align 4
  %2921 = icmp slt i32 0, %2920
  br i1 %2921, label %2922, label %3075

2922:                                             ; preds = %2895
  %2923 = load i32, ptr %217, align 4
  %2924 = icmp eq i32 %2923, 255
  br i1 %2924, label %2925, label %3036

2925:                                             ; preds = %2922
  %2926 = load i32, ptr %220, align 4
  %2927 = icmp ne i32 %2926, 0
  br i1 %2927, label %2928, label %3034

2928:                                             ; preds = %2925
  %2929 = load i32, ptr %214, align 4
  %2930 = load i32, ptr %215, align 4
  store i32 %2929, ptr %148, align 4
  store i32 %2930, ptr %149, align 4
  %2931 = load i32, ptr %148, align 4
  store i32 %2931, ptr %142, align 4
  %2932 = load i32, ptr %142, align 4
  %2933 = shl i32 %2932, 1
  %2934 = icmp ult i32 -16777216, %2933
  %2935 = zext i1 %2934 to i32
  store i32 %2935, ptr %150, align 4
  %2936 = load i32, ptr %148, align 4
  store i32 %2936, ptr %143, align 4
  %2937 = load i32, ptr %143, align 4
  %2938 = lshr i32 %2937, 22
  %2939 = and i32 %2938, 511
  %2940 = icmp eq i32 %2939, 510
  br i1 %2940, label %2941, label %float32_is_signaling_nan.exit250

2941:                                             ; preds = %2928
  %2942 = load i32, ptr %143, align 4
  %2943 = and i32 %2942, 4194303
  %2944 = icmp ne i32 %2943, 0
  br label %float32_is_signaling_nan.exit250

float32_is_signaling_nan.exit250:                 ; preds = %2928, %2941
  %2945 = phi i1 [ false, %2928 ], [ %2944, %2941 ]
  %2946 = zext i1 %2945 to i32
  store i32 %2946, ptr %151, align 4
  %2947 = load i32, ptr %149, align 4
  store i32 %2947, ptr %144, align 4
  %2948 = load i32, ptr %144, align 4
  %2949 = shl i32 %2948, 1
  %2950 = icmp ult i32 -16777216, %2949
  %2951 = zext i1 %2950 to i32
  store i32 %2951, ptr %152, align 4
  %2952 = load i32, ptr %149, align 4
  store i32 %2952, ptr %145, align 4
  %2953 = load i32, ptr %145, align 4
  %2954 = lshr i32 %2953, 22
  %2955 = and i32 %2954, 511
  %2956 = icmp eq i32 %2955, 510
  br i1 %2956, label %2957, label %float32_is_signaling_nan.exit249

2957:                                             ; preds = %float32_is_signaling_nan.exit250
  %2958 = load i32, ptr %145, align 4
  %2959 = and i32 %2958, 4194303
  %2960 = icmp ne i32 %2959, 0
  br label %float32_is_signaling_nan.exit249

float32_is_signaling_nan.exit249:                 ; preds = %float32_is_signaling_nan.exit250, %2957
  %2961 = phi i1 [ false, %float32_is_signaling_nan.exit250 ], [ %2960, %2957 ]
  %2962 = zext i1 %2961 to i32
  store i32 %2962, ptr %153, align 4
  %2963 = load i32, ptr %148, align 4
  %2964 = or i32 %2963, 4194304
  store i32 %2964, ptr %148, align 4
  %2965 = load i32, ptr %149, align 4
  %2966 = or i32 %2965, 4194304
  store i32 %2966, ptr %149, align 4
  %2967 = load i32, ptr %151, align 4
  %2968 = load i32, ptr %153, align 4
  %2969 = or i32 %2967, %2968
  %2970 = icmp ne i32 %2969, 0
  br i1 %2970, label %2971, label %2975

2971:                                             ; preds = %float32_is_signaling_nan.exit249
  store i32 16, ptr %146, align 4
  %2972 = load i32, ptr %146, align 4
  %2973 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %2974 = or i32 %2973, %2972
  store i32 %2974, ptr @movlite_inline_float_exception_flags, align 4
  br label %2975

2975:                                             ; preds = %2971, %float32_is_signaling_nan.exit249
  %2976 = load i32, ptr %151, align 4
  %2977 = icmp ne i32 %2976, 0
  br i1 %2977, label %2978, label %2991

2978:                                             ; preds = %2975
  %2979 = load i32, ptr %153, align 4
  %2980 = icmp ne i32 %2979, 0
  br i1 %2980, label %2981, label %2982

2981:                                             ; preds = %2978
  br label %3005

2982:                                             ; preds = %2978
  %2983 = load i32, ptr %152, align 4
  %2984 = icmp ne i32 %2983, 0
  br i1 %2984, label %2985, label %2987

2985:                                             ; preds = %2982
  %2986 = load i32, ptr %149, align 4
  br label %2989

2987:                                             ; preds = %2982
  %2988 = load i32, ptr %148, align 4
  br label %2989

2989:                                             ; preds = %2987, %2985
  %2990 = phi i32 [ %2986, %2985 ], [ %2988, %2987 ]
  store i32 %2990, ptr %147, align 4
  br label %propagateFloat32NaN.exit248

2991:                                             ; preds = %2975
  %2992 = load i32, ptr %150, align 4
  %2993 = icmp ne i32 %2992, 0
  br i1 %2993, label %2994, label %3031

2994:                                             ; preds = %2991
  %2995 = load i32, ptr %153, align 4
  %2996 = load i32, ptr %152, align 4
  %2997 = icmp ne i32 %2996, 0
  %2998 = xor i1 %2997, true
  %2999 = zext i1 %2998 to i32
  %3000 = or i32 %2995, %2999
  %3001 = icmp ne i32 %3000, 0
  br i1 %3001, label %3002, label %3004

3002:                                             ; preds = %2994
  %3003 = load i32, ptr %148, align 4
  store i32 %3003, ptr %147, align 4
  br label %propagateFloat32NaN.exit248

3004:                                             ; preds = %2994
  br label %3005

3005:                                             ; preds = %3004, %2981
  %3006 = load i32, ptr %148, align 4
  %3007 = shl i32 %3006, 1
  %3008 = load i32, ptr %149, align 4
  %3009 = shl i32 %3008, 1
  %3010 = icmp ult i32 %3007, %3009
  br i1 %3010, label %3011, label %3013

3011:                                             ; preds = %3005
  %3012 = load i32, ptr %149, align 4
  store i32 %3012, ptr %147, align 4
  br label %propagateFloat32NaN.exit248

3013:                                             ; preds = %3005
  %3014 = load i32, ptr %149, align 4
  %3015 = shl i32 %3014, 1
  %3016 = load i32, ptr %148, align 4
  %3017 = shl i32 %3016, 1
  %3018 = icmp ult i32 %3015, %3017
  br i1 %3018, label %3019, label %3021

3019:                                             ; preds = %3013
  %3020 = load i32, ptr %148, align 4
  store i32 %3020, ptr %147, align 4
  br label %propagateFloat32NaN.exit248

3021:                                             ; preds = %3013
  %3022 = load i32, ptr %148, align 4
  %3023 = load i32, ptr %149, align 4
  %3024 = icmp ult i32 %3022, %3023
  br i1 %3024, label %3025, label %3027

3025:                                             ; preds = %3021
  %3026 = load i32, ptr %148, align 4
  br label %3029

3027:                                             ; preds = %3021
  %3028 = load i32, ptr %149, align 4
  br label %3029

3029:                                             ; preds = %3027, %3025
  %3030 = phi i32 [ %3026, %3025 ], [ %3028, %3027 ]
  store i32 %3030, ptr %147, align 4
  br label %propagateFloat32NaN.exit248

3031:                                             ; preds = %2991
  %3032 = load i32, ptr %149, align 4
  store i32 %3032, ptr %147, align 4
  br label %propagateFloat32NaN.exit248

propagateFloat32NaN.exit248:                      ; preds = %2989, %3002, %3011, %3019, %3029, %3031
  %3033 = load i32, ptr %147, align 4
  store i32 %3033, ptr %213, align 4
  br label %addFloat32Sigs.exit237

3034:                                             ; preds = %2925
  %3035 = load i32, ptr %214, align 4
  store i32 %3035, ptr %213, align 4
  br label %addFloat32Sigs.exit237

3036:                                             ; preds = %2922
  %3037 = load i32, ptr %218, align 4
  %3038 = icmp eq i32 %3037, 0
  br i1 %3038, label %3039, label %3042

3039:                                             ; preds = %3036
  %3040 = load i32, ptr %223, align 4
  %3041 = add nsw i32 %3040, -1
  store i32 %3041, ptr %223, align 4
  br label %3045

3042:                                             ; preds = %3036
  %3043 = load i32, ptr %221, align 4
  %3044 = or i32 %3043, 536870912
  store i32 %3044, ptr %221, align 4
  br label %3045

3045:                                             ; preds = %3042, %3039
  %3046 = load i32, ptr %221, align 4
  %3047 = load i32, ptr %223, align 4
  store i32 %3046, ptr %154, align 4
  store i32 %3047, ptr %155, align 4
  store ptr %221, ptr %156, align 8
  %3048 = load i32, ptr %155, align 4
  %3049 = icmp eq i32 %3048, 0
  br i1 %3049, label %3050, label %3052

3050:                                             ; preds = %3045
  %3051 = load i32, ptr %154, align 4
  store i32 %3051, ptr %157, align 4
  br label %shift32RightJamming.exit247

3052:                                             ; preds = %3045
  %3053 = load i32, ptr %155, align 4
  %3054 = icmp slt i32 %3053, 32
  br i1 %3054, label %3055, label %3067

3055:                                             ; preds = %3052
  %3056 = load i32, ptr %154, align 4
  %3057 = load i32, ptr %155, align 4
  %3058 = lshr i32 %3056, %3057
  %3059 = load i32, ptr %154, align 4
  %3060 = load i32, ptr %155, align 4
  %3061 = sub nsw i32 0, %3060
  %3062 = and i32 %3061, 31
  %3063 = shl i32 %3059, %3062
  %3064 = icmp ne i32 %3063, 0
  %3065 = zext i1 %3064 to i32
  %3066 = or i32 %3058, %3065
  store i32 %3066, ptr %157, align 4
  br label %3071

3067:                                             ; preds = %3052
  %3068 = load i32, ptr %154, align 4
  %3069 = icmp ne i32 %3068, 0
  %3070 = zext i1 %3069 to i32
  store i32 %3070, ptr %157, align 4
  br label %3071

3071:                                             ; preds = %3067, %3055
  br label %shift32RightJamming.exit247

shift32RightJamming.exit247:                      ; preds = %3050, %3071
  %3072 = load i32, ptr %157, align 4
  %3073 = load ptr, ptr %156, align 8
  store i32 %3072, ptr %3073, align 4
  %3074 = load i32, ptr %217, align 4
  store i32 %3074, ptr %219, align 4
  br label %3377

3075:                                             ; preds = %2895
  %3076 = load i32, ptr %223, align 4
  %3077 = icmp slt i32 %3076, 0
  br i1 %3077, label %3078, label %3239

3078:                                             ; preds = %3075
  %3079 = load i32, ptr %218, align 4
  %3080 = icmp eq i32 %3079, 255
  br i1 %3080, label %3081, label %3199

3081:                                             ; preds = %3078
  %3082 = load i32, ptr %221, align 4
  %3083 = icmp ne i32 %3082, 0
  br i1 %3083, label %3084, label %3190

3084:                                             ; preds = %3081
  %3085 = load i32, ptr %214, align 4
  %3086 = load i32, ptr %215, align 4
  store i32 %3085, ptr %164, align 4
  store i32 %3086, ptr %165, align 4
  %3087 = load i32, ptr %164, align 4
  store i32 %3087, ptr %158, align 4
  %3088 = load i32, ptr %158, align 4
  %3089 = shl i32 %3088, 1
  %3090 = icmp ult i32 -16777216, %3089
  %3091 = zext i1 %3090 to i32
  store i32 %3091, ptr %166, align 4
  %3092 = load i32, ptr %164, align 4
  store i32 %3092, ptr %159, align 4
  %3093 = load i32, ptr %159, align 4
  %3094 = lshr i32 %3093, 22
  %3095 = and i32 %3094, 511
  %3096 = icmp eq i32 %3095, 510
  br i1 %3096, label %3097, label %float32_is_signaling_nan.exit246

3097:                                             ; preds = %3084
  %3098 = load i32, ptr %159, align 4
  %3099 = and i32 %3098, 4194303
  %3100 = icmp ne i32 %3099, 0
  br label %float32_is_signaling_nan.exit246

float32_is_signaling_nan.exit246:                 ; preds = %3084, %3097
  %3101 = phi i1 [ false, %3084 ], [ %3100, %3097 ]
  %3102 = zext i1 %3101 to i32
  store i32 %3102, ptr %167, align 4
  %3103 = load i32, ptr %165, align 4
  store i32 %3103, ptr %160, align 4
  %3104 = load i32, ptr %160, align 4
  %3105 = shl i32 %3104, 1
  %3106 = icmp ult i32 -16777216, %3105
  %3107 = zext i1 %3106 to i32
  store i32 %3107, ptr %168, align 4
  %3108 = load i32, ptr %165, align 4
  store i32 %3108, ptr %161, align 4
  %3109 = load i32, ptr %161, align 4
  %3110 = lshr i32 %3109, 22
  %3111 = and i32 %3110, 511
  %3112 = icmp eq i32 %3111, 510
  br i1 %3112, label %3113, label %float32_is_signaling_nan.exit245

3113:                                             ; preds = %float32_is_signaling_nan.exit246
  %3114 = load i32, ptr %161, align 4
  %3115 = and i32 %3114, 4194303
  %3116 = icmp ne i32 %3115, 0
  br label %float32_is_signaling_nan.exit245

float32_is_signaling_nan.exit245:                 ; preds = %float32_is_signaling_nan.exit246, %3113
  %3117 = phi i1 [ false, %float32_is_signaling_nan.exit246 ], [ %3116, %3113 ]
  %3118 = zext i1 %3117 to i32
  store i32 %3118, ptr %169, align 4
  %3119 = load i32, ptr %164, align 4
  %3120 = or i32 %3119, 4194304
  store i32 %3120, ptr %164, align 4
  %3121 = load i32, ptr %165, align 4
  %3122 = or i32 %3121, 4194304
  store i32 %3122, ptr %165, align 4
  %3123 = load i32, ptr %167, align 4
  %3124 = load i32, ptr %169, align 4
  %3125 = or i32 %3123, %3124
  %3126 = icmp ne i32 %3125, 0
  br i1 %3126, label %3127, label %3131

3127:                                             ; preds = %float32_is_signaling_nan.exit245
  store i32 16, ptr %162, align 4
  %3128 = load i32, ptr %162, align 4
  %3129 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3130 = or i32 %3129, %3128
  store i32 %3130, ptr @movlite_inline_float_exception_flags, align 4
  br label %3131

3131:                                             ; preds = %3127, %float32_is_signaling_nan.exit245
  %3132 = load i32, ptr %167, align 4
  %3133 = icmp ne i32 %3132, 0
  br i1 %3133, label %3134, label %3147

3134:                                             ; preds = %3131
  %3135 = load i32, ptr %169, align 4
  %3136 = icmp ne i32 %3135, 0
  br i1 %3136, label %3137, label %3138

3137:                                             ; preds = %3134
  br label %3161

3138:                                             ; preds = %3134
  %3139 = load i32, ptr %168, align 4
  %3140 = icmp ne i32 %3139, 0
  br i1 %3140, label %3141, label %3143

3141:                                             ; preds = %3138
  %3142 = load i32, ptr %165, align 4
  br label %3145

3143:                                             ; preds = %3138
  %3144 = load i32, ptr %164, align 4
  br label %3145

3145:                                             ; preds = %3143, %3141
  %3146 = phi i32 [ %3142, %3141 ], [ %3144, %3143 ]
  store i32 %3146, ptr %163, align 4
  br label %propagateFloat32NaN.exit244

3147:                                             ; preds = %3131
  %3148 = load i32, ptr %166, align 4
  %3149 = icmp ne i32 %3148, 0
  br i1 %3149, label %3150, label %3187

3150:                                             ; preds = %3147
  %3151 = load i32, ptr %169, align 4
  %3152 = load i32, ptr %168, align 4
  %3153 = icmp ne i32 %3152, 0
  %3154 = xor i1 %3153, true
  %3155 = zext i1 %3154 to i32
  %3156 = or i32 %3151, %3155
  %3157 = icmp ne i32 %3156, 0
  br i1 %3157, label %3158, label %3160

3158:                                             ; preds = %3150
  %3159 = load i32, ptr %164, align 4
  store i32 %3159, ptr %163, align 4
  br label %propagateFloat32NaN.exit244

3160:                                             ; preds = %3150
  br label %3161

3161:                                             ; preds = %3160, %3137
  %3162 = load i32, ptr %164, align 4
  %3163 = shl i32 %3162, 1
  %3164 = load i32, ptr %165, align 4
  %3165 = shl i32 %3164, 1
  %3166 = icmp ult i32 %3163, %3165
  br i1 %3166, label %3167, label %3169

3167:                                             ; preds = %3161
  %3168 = load i32, ptr %165, align 4
  store i32 %3168, ptr %163, align 4
  br label %propagateFloat32NaN.exit244

3169:                                             ; preds = %3161
  %3170 = load i32, ptr %165, align 4
  %3171 = shl i32 %3170, 1
  %3172 = load i32, ptr %164, align 4
  %3173 = shl i32 %3172, 1
  %3174 = icmp ult i32 %3171, %3173
  br i1 %3174, label %3175, label %3177

3175:                                             ; preds = %3169
  %3176 = load i32, ptr %164, align 4
  store i32 %3176, ptr %163, align 4
  br label %propagateFloat32NaN.exit244

3177:                                             ; preds = %3169
  %3178 = load i32, ptr %164, align 4
  %3179 = load i32, ptr %165, align 4
  %3180 = icmp ult i32 %3178, %3179
  br i1 %3180, label %3181, label %3183

3181:                                             ; preds = %3177
  %3182 = load i32, ptr %164, align 4
  br label %3185

3183:                                             ; preds = %3177
  %3184 = load i32, ptr %165, align 4
  br label %3185

3185:                                             ; preds = %3183, %3181
  %3186 = phi i32 [ %3182, %3181 ], [ %3184, %3183 ]
  store i32 %3186, ptr %163, align 4
  br label %propagateFloat32NaN.exit244

3187:                                             ; preds = %3147
  %3188 = load i32, ptr %165, align 4
  store i32 %3188, ptr %163, align 4
  br label %propagateFloat32NaN.exit244

propagateFloat32NaN.exit244:                      ; preds = %3145, %3158, %3167, %3175, %3185, %3187
  %3189 = load i32, ptr %163, align 4
  store i32 %3189, ptr %213, align 4
  br label %addFloat32Sigs.exit237

3190:                                             ; preds = %3081
  %3191 = load i32, ptr %216, align 4
  store i32 %3191, ptr %170, align 4
  store i32 255, ptr %171, align 4
  store i32 0, ptr %172, align 4
  %3192 = load i32, ptr %170, align 4
  %3193 = shl i32 %3192, 31
  %3194 = load i32, ptr %171, align 4
  %3195 = shl i32 %3194, 23
  %3196 = add i32 %3193, %3195
  %3197 = load i32, ptr %172, align 4
  %3198 = add i32 %3196, %3197
  store i32 %3198, ptr %213, align 4
  br label %addFloat32Sigs.exit237

3199:                                             ; preds = %3078
  %3200 = load i32, ptr %217, align 4
  %3201 = icmp eq i32 %3200, 0
  br i1 %3201, label %3202, label %3205

3202:                                             ; preds = %3199
  %3203 = load i32, ptr %223, align 4
  %3204 = add nsw i32 %3203, 1
  store i32 %3204, ptr %223, align 4
  br label %3208

3205:                                             ; preds = %3199
  %3206 = load i32, ptr %220, align 4
  %3207 = or i32 %3206, 536870912
  store i32 %3207, ptr %220, align 4
  br label %3208

3208:                                             ; preds = %3205, %3202
  %3209 = load i32, ptr %220, align 4
  %3210 = load i32, ptr %223, align 4
  %3211 = sub nsw i32 0, %3210
  store i32 %3209, ptr %173, align 4
  store i32 %3211, ptr %174, align 4
  store ptr %220, ptr %175, align 8
  %3212 = load i32, ptr %174, align 4
  %3213 = icmp eq i32 %3212, 0
  br i1 %3213, label %3214, label %3216

3214:                                             ; preds = %3208
  %3215 = load i32, ptr %173, align 4
  store i32 %3215, ptr %176, align 4
  br label %shift32RightJamming.exit243

3216:                                             ; preds = %3208
  %3217 = load i32, ptr %174, align 4
  %3218 = icmp slt i32 %3217, 32
  br i1 %3218, label %3219, label %3231

3219:                                             ; preds = %3216
  %3220 = load i32, ptr %173, align 4
  %3221 = load i32, ptr %174, align 4
  %3222 = lshr i32 %3220, %3221
  %3223 = load i32, ptr %173, align 4
  %3224 = load i32, ptr %174, align 4
  %3225 = sub nsw i32 0, %3224
  %3226 = and i32 %3225, 31
  %3227 = shl i32 %3223, %3226
  %3228 = icmp ne i32 %3227, 0
  %3229 = zext i1 %3228 to i32
  %3230 = or i32 %3222, %3229
  store i32 %3230, ptr %176, align 4
  br label %3235

3231:                                             ; preds = %3216
  %3232 = load i32, ptr %173, align 4
  %3233 = icmp ne i32 %3232, 0
  %3234 = zext i1 %3233 to i32
  store i32 %3234, ptr %176, align 4
  br label %3235

3235:                                             ; preds = %3231, %3219
  br label %shift32RightJamming.exit243

shift32RightJamming.exit243:                      ; preds = %3214, %3235
  %3236 = load i32, ptr %176, align 4
  %3237 = load ptr, ptr %175, align 8
  store i32 %3236, ptr %3237, align 4
  %3238 = load i32, ptr %218, align 4
  store i32 %3238, ptr %219, align 4
  br label %3377

3239:                                             ; preds = %3075
  %3240 = load i32, ptr %217, align 4
  %3241 = icmp eq i32 %3240, 255
  br i1 %3241, label %3242, label %3355

3242:                                             ; preds = %3239
  %3243 = load i32, ptr %220, align 4
  %3244 = load i32, ptr %221, align 4
  %3245 = or i32 %3243, %3244
  %3246 = icmp ne i32 %3245, 0
  br i1 %3246, label %3247, label %3353

3247:                                             ; preds = %3242
  %3248 = load i32, ptr %214, align 4
  %3249 = load i32, ptr %215, align 4
  store i32 %3248, ptr %183, align 4
  store i32 %3249, ptr %184, align 4
  %3250 = load i32, ptr %183, align 4
  store i32 %3250, ptr %177, align 4
  %3251 = load i32, ptr %177, align 4
  %3252 = shl i32 %3251, 1
  %3253 = icmp ult i32 -16777216, %3252
  %3254 = zext i1 %3253 to i32
  store i32 %3254, ptr %185, align 4
  %3255 = load i32, ptr %183, align 4
  store i32 %3255, ptr %178, align 4
  %3256 = load i32, ptr %178, align 4
  %3257 = lshr i32 %3256, 22
  %3258 = and i32 %3257, 511
  %3259 = icmp eq i32 %3258, 510
  br i1 %3259, label %3260, label %float32_is_signaling_nan.exit242

3260:                                             ; preds = %3247
  %3261 = load i32, ptr %178, align 4
  %3262 = and i32 %3261, 4194303
  %3263 = icmp ne i32 %3262, 0
  br label %float32_is_signaling_nan.exit242

float32_is_signaling_nan.exit242:                 ; preds = %3247, %3260
  %3264 = phi i1 [ false, %3247 ], [ %3263, %3260 ]
  %3265 = zext i1 %3264 to i32
  store i32 %3265, ptr %186, align 4
  %3266 = load i32, ptr %184, align 4
  store i32 %3266, ptr %179, align 4
  %3267 = load i32, ptr %179, align 4
  %3268 = shl i32 %3267, 1
  %3269 = icmp ult i32 -16777216, %3268
  %3270 = zext i1 %3269 to i32
  store i32 %3270, ptr %187, align 4
  %3271 = load i32, ptr %184, align 4
  store i32 %3271, ptr %180, align 4
  %3272 = load i32, ptr %180, align 4
  %3273 = lshr i32 %3272, 22
  %3274 = and i32 %3273, 511
  %3275 = icmp eq i32 %3274, 510
  br i1 %3275, label %3276, label %float32_is_signaling_nan.exit241

3276:                                             ; preds = %float32_is_signaling_nan.exit242
  %3277 = load i32, ptr %180, align 4
  %3278 = and i32 %3277, 4194303
  %3279 = icmp ne i32 %3278, 0
  br label %float32_is_signaling_nan.exit241

float32_is_signaling_nan.exit241:                 ; preds = %float32_is_signaling_nan.exit242, %3276
  %3280 = phi i1 [ false, %float32_is_signaling_nan.exit242 ], [ %3279, %3276 ]
  %3281 = zext i1 %3280 to i32
  store i32 %3281, ptr %188, align 4
  %3282 = load i32, ptr %183, align 4
  %3283 = or i32 %3282, 4194304
  store i32 %3283, ptr %183, align 4
  %3284 = load i32, ptr %184, align 4
  %3285 = or i32 %3284, 4194304
  store i32 %3285, ptr %184, align 4
  %3286 = load i32, ptr %186, align 4
  %3287 = load i32, ptr %188, align 4
  %3288 = or i32 %3286, %3287
  %3289 = icmp ne i32 %3288, 0
  br i1 %3289, label %3290, label %3294

3290:                                             ; preds = %float32_is_signaling_nan.exit241
  store i32 16, ptr %181, align 4
  %3291 = load i32, ptr %181, align 4
  %3292 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3293 = or i32 %3292, %3291
  store i32 %3293, ptr @movlite_inline_float_exception_flags, align 4
  br label %3294

3294:                                             ; preds = %3290, %float32_is_signaling_nan.exit241
  %3295 = load i32, ptr %186, align 4
  %3296 = icmp ne i32 %3295, 0
  br i1 %3296, label %3297, label %3310

3297:                                             ; preds = %3294
  %3298 = load i32, ptr %188, align 4
  %3299 = icmp ne i32 %3298, 0
  br i1 %3299, label %3300, label %3301

3300:                                             ; preds = %3297
  br label %3324

3301:                                             ; preds = %3297
  %3302 = load i32, ptr %187, align 4
  %3303 = icmp ne i32 %3302, 0
  br i1 %3303, label %3304, label %3306

3304:                                             ; preds = %3301
  %3305 = load i32, ptr %184, align 4
  br label %3308

3306:                                             ; preds = %3301
  %3307 = load i32, ptr %183, align 4
  br label %3308

3308:                                             ; preds = %3306, %3304
  %3309 = phi i32 [ %3305, %3304 ], [ %3307, %3306 ]
  store i32 %3309, ptr %182, align 4
  br label %propagateFloat32NaN.exit240

3310:                                             ; preds = %3294
  %3311 = load i32, ptr %185, align 4
  %3312 = icmp ne i32 %3311, 0
  br i1 %3312, label %3313, label %3350

3313:                                             ; preds = %3310
  %3314 = load i32, ptr %188, align 4
  %3315 = load i32, ptr %187, align 4
  %3316 = icmp ne i32 %3315, 0
  %3317 = xor i1 %3316, true
  %3318 = zext i1 %3317 to i32
  %3319 = or i32 %3314, %3318
  %3320 = icmp ne i32 %3319, 0
  br i1 %3320, label %3321, label %3323

3321:                                             ; preds = %3313
  %3322 = load i32, ptr %183, align 4
  store i32 %3322, ptr %182, align 4
  br label %propagateFloat32NaN.exit240

3323:                                             ; preds = %3313
  br label %3324

3324:                                             ; preds = %3323, %3300
  %3325 = load i32, ptr %183, align 4
  %3326 = shl i32 %3325, 1
  %3327 = load i32, ptr %184, align 4
  %3328 = shl i32 %3327, 1
  %3329 = icmp ult i32 %3326, %3328
  br i1 %3329, label %3330, label %3332

3330:                                             ; preds = %3324
  %3331 = load i32, ptr %184, align 4
  store i32 %3331, ptr %182, align 4
  br label %propagateFloat32NaN.exit240

3332:                                             ; preds = %3324
  %3333 = load i32, ptr %184, align 4
  %3334 = shl i32 %3333, 1
  %3335 = load i32, ptr %183, align 4
  %3336 = shl i32 %3335, 1
  %3337 = icmp ult i32 %3334, %3336
  br i1 %3337, label %3338, label %3340

3338:                                             ; preds = %3332
  %3339 = load i32, ptr %183, align 4
  store i32 %3339, ptr %182, align 4
  br label %propagateFloat32NaN.exit240

3340:                                             ; preds = %3332
  %3341 = load i32, ptr %183, align 4
  %3342 = load i32, ptr %184, align 4
  %3343 = icmp ult i32 %3341, %3342
  br i1 %3343, label %3344, label %3346

3344:                                             ; preds = %3340
  %3345 = load i32, ptr %183, align 4
  br label %3348

3346:                                             ; preds = %3340
  %3347 = load i32, ptr %184, align 4
  br label %3348

3348:                                             ; preds = %3346, %3344
  %3349 = phi i32 [ %3345, %3344 ], [ %3347, %3346 ]
  store i32 %3349, ptr %182, align 4
  br label %propagateFloat32NaN.exit240

3350:                                             ; preds = %3310
  %3351 = load i32, ptr %184, align 4
  store i32 %3351, ptr %182, align 4
  br label %propagateFloat32NaN.exit240

propagateFloat32NaN.exit240:                      ; preds = %3308, %3321, %3330, %3338, %3348, %3350
  %3352 = load i32, ptr %182, align 4
  store i32 %3352, ptr %213, align 4
  br label %addFloat32Sigs.exit237

3353:                                             ; preds = %3242
  %3354 = load i32, ptr %214, align 4
  store i32 %3354, ptr %213, align 4
  br label %addFloat32Sigs.exit237

3355:                                             ; preds = %3239
  %3356 = load i32, ptr %217, align 4
  %3357 = icmp eq i32 %3356, 0
  br i1 %3357, label %3358, label %3371

3358:                                             ; preds = %3355
  %3359 = load i32, ptr %216, align 4
  %3360 = load i32, ptr %220, align 4
  %3361 = load i32, ptr %221, align 4
  %3362 = add i32 %3360, %3361
  %3363 = lshr i32 %3362, 6
  store i32 %3359, ptr %189, align 4
  store i32 0, ptr %190, align 4
  store i32 %3363, ptr %191, align 4
  %3364 = load i32, ptr %189, align 4
  %3365 = shl i32 %3364, 31
  %3366 = load i32, ptr %190, align 4
  %3367 = shl i32 %3366, 23
  %3368 = add i32 %3365, %3367
  %3369 = load i32, ptr %191, align 4
  %3370 = add i32 %3368, %3369
  store i32 %3370, ptr %213, align 4
  br label %addFloat32Sigs.exit237

3371:                                             ; preds = %3355
  %3372 = load i32, ptr %220, align 4
  %3373 = add i32 1073741824, %3372
  %3374 = load i32, ptr %221, align 4
  %3375 = add i32 %3373, %3374
  store i32 %3375, ptr %222, align 4
  %3376 = load i32, ptr %217, align 4
  store i32 %3376, ptr %219, align 4
  br label %3395

3377:                                             ; preds = %shift32RightJamming.exit243, %shift32RightJamming.exit247
  %3378 = load i32, ptr %220, align 4
  %3379 = or i32 %3378, 536870912
  store i32 %3379, ptr %220, align 4
  %3380 = load i32, ptr %220, align 4
  %3381 = load i32, ptr %221, align 4
  %3382 = add i32 %3380, %3381
  %3383 = shl i32 %3382, 1
  store i32 %3383, ptr %222, align 4
  %3384 = load i32, ptr %219, align 4
  %3385 = add nsw i32 %3384, -1
  store i32 %3385, ptr %219, align 4
  %3386 = load i32, ptr %222, align 4
  %3387 = icmp slt i32 %3386, 0
  br i1 %3387, label %3388, label %3394

3388:                                             ; preds = %3377
  %3389 = load i32, ptr %220, align 4
  %3390 = load i32, ptr %221, align 4
  %3391 = add i32 %3389, %3390
  store i32 %3391, ptr %222, align 4
  %3392 = load i32, ptr %219, align 4
  %3393 = add nsw i32 %3392, 1
  store i32 %3393, ptr %219, align 4
  br label %3394

3394:                                             ; preds = %3388, %3377
  br label %3395

3395:                                             ; preds = %3394, %3371
  %3396 = load i32, ptr %216, align 4
  %3397 = load i32, ptr %219, align 4
  %3398 = load i32, ptr %222, align 4
  store i32 %3396, ptr %205, align 4
  store i32 %3397, ptr %206, align 4
  store i32 %3398, ptr %207, align 4
  %3399 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %3399, ptr %208, align 4
  %3400 = load i32, ptr %208, align 4
  %3401 = icmp eq i32 %3400, 0
  %3402 = zext i1 %3401 to i32
  store i32 %3402, ptr %209, align 4
  store i32 64, ptr %210, align 4
  %3403 = load i32, ptr %209, align 4
  %3404 = icmp ne i32 %3403, 0
  br i1 %3404, label %3424, label %3405

3405:                                             ; preds = %3395
  %3406 = load i32, ptr %208, align 4
  %3407 = icmp eq i32 %3406, 1
  br i1 %3407, label %3408, label %3409

3408:                                             ; preds = %3405
  store i32 0, ptr %210, align 4
  br label %3423

3409:                                             ; preds = %3405
  store i32 127, ptr %210, align 4
  %3410 = load i32, ptr %205, align 4
  %3411 = icmp ne i32 %3410, 0
  br i1 %3411, label %3412, label %3417

3412:                                             ; preds = %3409
  %3413 = load i32, ptr %208, align 4
  %3414 = icmp eq i32 %3413, 3
  br i1 %3414, label %3415, label %3416

3415:                                             ; preds = %3412
  store i32 0, ptr %210, align 4
  br label %3416

3416:                                             ; preds = %3415, %3412
  br label %3422

3417:                                             ; preds = %3409
  %3418 = load i32, ptr %208, align 4
  %3419 = icmp eq i32 %3418, 2
  br i1 %3419, label %3420, label %3421

3420:                                             ; preds = %3417
  store i32 0, ptr %210, align 4
  br label %3421

3421:                                             ; preds = %3420, %3417
  br label %3422

3422:                                             ; preds = %3421, %3416
  br label %3423

3423:                                             ; preds = %3422, %3408
  br label %3424

3424:                                             ; preds = %3423, %3395
  %3425 = load i32, ptr %207, align 4
  %3426 = and i32 %3425, 127
  store i32 %3426, ptr %211, align 4
  %3427 = load i32, ptr %206, align 4
  %3428 = trunc i32 %3427 to i16
  %3429 = zext i16 %3428 to i32
  %3430 = icmp sle i32 253, %3429
  br i1 %3430, label %3431, label %3517

3431:                                             ; preds = %3424
  %3432 = load i32, ptr %206, align 4
  %3433 = icmp slt i32 253, %3432
  br i1 %3433, label %3442, label %3434

3434:                                             ; preds = %3431
  %3435 = load i32, ptr %206, align 4
  %3436 = icmp eq i32 %3435, 253
  br i1 %3436, label %3437, label %3458

3437:                                             ; preds = %3434
  %3438 = load i32, ptr %207, align 4
  %3439 = load i32, ptr %210, align 4
  %3440 = add i32 %3438, %3439
  %3441 = icmp slt i32 %3440, 0
  br i1 %3441, label %3442, label %3458

3442:                                             ; preds = %3437, %3431
  store i32 5, ptr %192, align 4
  %3443 = load i32, ptr %192, align 4
  %3444 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3445 = or i32 %3444, %3443
  store i32 %3445, ptr @movlite_inline_float_exception_flags, align 4
  %3446 = load i32, ptr %205, align 4
  store i32 %3446, ptr %193, align 4
  store i32 255, ptr %194, align 4
  store i32 0, ptr %195, align 4
  %3447 = load i32, ptr %193, align 4
  %3448 = shl i32 %3447, 31
  %3449 = load i32, ptr %194, align 4
  %3450 = shl i32 %3449, 23
  %3451 = add i32 %3448, %3450
  %3452 = load i32, ptr %195, align 4
  %3453 = add i32 %3451, %3452
  %3454 = load i32, ptr %210, align 4
  %3455 = icmp eq i32 %3454, 0
  %3456 = zext i1 %3455 to i32
  %3457 = sub i32 %3453, %3456
  store i32 %3457, ptr %204, align 4
  br label %roundAndPackFloat32.exit238

3458:                                             ; preds = %3437, %3434
  %3459 = load i32, ptr %206, align 4
  %3460 = icmp slt i32 %3459, 0
  br i1 %3460, label %3461, label %3516

3461:                                             ; preds = %3458
  %3462 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %3463 = icmp eq i32 %3462, 1
  br i1 %3463, label %3472, label %3464

3464:                                             ; preds = %3461
  %3465 = load i32, ptr %206, align 4
  %3466 = icmp slt i32 %3465, -1
  br i1 %3466, label %3472, label %3467

3467:                                             ; preds = %3464
  %3468 = load i32, ptr %207, align 4
  %3469 = load i32, ptr %210, align 4
  %3470 = add i32 %3468, %3469
  %3471 = icmp ult i32 %3470, -2147483648
  br label %3472

3472:                                             ; preds = %3467, %3464, %3461
  %3473 = phi i1 [ true, %3464 ], [ true, %3461 ], [ %3471, %3467 ]
  %3474 = zext i1 %3473 to i32
  store i32 %3474, ptr %212, align 4
  %3475 = load i32, ptr %207, align 4
  %3476 = load i32, ptr %206, align 4
  %3477 = sub nsw i32 0, %3476
  store i32 %3475, ptr %196, align 4
  store i32 %3477, ptr %197, align 4
  store ptr %207, ptr %198, align 8
  %3478 = load i32, ptr %197, align 4
  %3479 = icmp eq i32 %3478, 0
  br i1 %3479, label %3480, label %3482

3480:                                             ; preds = %3472
  %3481 = load i32, ptr %196, align 4
  store i32 %3481, ptr %199, align 4
  br label %shift32RightJamming.exit239

3482:                                             ; preds = %3472
  %3483 = load i32, ptr %197, align 4
  %3484 = icmp slt i32 %3483, 32
  br i1 %3484, label %3485, label %3497

3485:                                             ; preds = %3482
  %3486 = load i32, ptr %196, align 4
  %3487 = load i32, ptr %197, align 4
  %3488 = lshr i32 %3486, %3487
  %3489 = load i32, ptr %196, align 4
  %3490 = load i32, ptr %197, align 4
  %3491 = sub nsw i32 0, %3490
  %3492 = and i32 %3491, 31
  %3493 = shl i32 %3489, %3492
  %3494 = icmp ne i32 %3493, 0
  %3495 = zext i1 %3494 to i32
  %3496 = or i32 %3488, %3495
  store i32 %3496, ptr %199, align 4
  br label %3501

3497:                                             ; preds = %3482
  %3498 = load i32, ptr %196, align 4
  %3499 = icmp ne i32 %3498, 0
  %3500 = zext i1 %3499 to i32
  store i32 %3500, ptr %199, align 4
  br label %3501

3501:                                             ; preds = %3497, %3485
  br label %shift32RightJamming.exit239

shift32RightJamming.exit239:                      ; preds = %3480, %3501
  %3502 = load i32, ptr %199, align 4
  %3503 = load ptr, ptr %198, align 8
  store i32 %3502, ptr %3503, align 4
  store i32 0, ptr %206, align 4
  %3504 = load i32, ptr %207, align 4
  %3505 = and i32 %3504, 127
  store i32 %3505, ptr %211, align 4
  %3506 = load i32, ptr %212, align 4
  %3507 = icmp ne i32 %3506, 0
  br i1 %3507, label %3508, label %3515

3508:                                             ; preds = %shift32RightJamming.exit239
  %3509 = load i32, ptr %211, align 4
  %3510 = icmp ne i32 %3509, 0
  br i1 %3510, label %3511, label %3515

3511:                                             ; preds = %3508
  store i32 2, ptr %200, align 4
  %3512 = load i32, ptr %200, align 4
  %3513 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3514 = or i32 %3513, %3512
  store i32 %3514, ptr @movlite_inline_float_exception_flags, align 4
  br label %3515

3515:                                             ; preds = %3511, %3508, %shift32RightJamming.exit239
  br label %3516

3516:                                             ; preds = %3515, %3458
  br label %3517

3517:                                             ; preds = %3516, %3424
  %3518 = load i32, ptr %211, align 4
  %3519 = icmp ne i32 %3518, 0
  br i1 %3519, label %3520, label %3523

3520:                                             ; preds = %3517
  %3521 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3522 = or i32 %3521, 1
  store i32 %3522, ptr @movlite_inline_float_exception_flags, align 4
  br label %3523

3523:                                             ; preds = %3520, %3517
  %3524 = load i32, ptr %207, align 4
  %3525 = load i32, ptr %210, align 4
  %3526 = add i32 %3524, %3525
  %3527 = lshr i32 %3526, 7
  store i32 %3527, ptr %207, align 4
  %3528 = load i32, ptr %211, align 4
  %3529 = xor i32 %3528, 64
  %3530 = icmp eq i32 %3529, 0
  %3531 = zext i1 %3530 to i32
  %3532 = load i32, ptr %209, align 4
  %3533 = and i32 %3531, %3532
  %3534 = xor i32 %3533, -1
  %3535 = load i32, ptr %207, align 4
  %3536 = and i32 %3535, %3534
  store i32 %3536, ptr %207, align 4
  %3537 = load i32, ptr %207, align 4
  %3538 = icmp eq i32 %3537, 0
  br i1 %3538, label %3539, label %3540

3539:                                             ; preds = %3523
  store i32 0, ptr %206, align 4
  br label %3540

3540:                                             ; preds = %3539, %3523
  %3541 = load i32, ptr %205, align 4
  %3542 = load i32, ptr %206, align 4
  %3543 = load i32, ptr %207, align 4
  store i32 %3541, ptr %201, align 4
  store i32 %3542, ptr %202, align 4
  store i32 %3543, ptr %203, align 4
  %3544 = load i32, ptr %201, align 4
  %3545 = shl i32 %3544, 31
  %3546 = load i32, ptr %202, align 4
  %3547 = shl i32 %3546, 23
  %3548 = add i32 %3545, %3547
  %3549 = load i32, ptr %203, align 4
  %3550 = add i32 %3548, %3549
  store i32 %3550, ptr %204, align 4
  br label %roundAndPackFloat32.exit238

roundAndPackFloat32.exit238:                      ; preds = %3442, %3540
  %3551 = load i32, ptr %204, align 4
  store i32 %3551, ptr %213, align 4
  br label %addFloat32Sigs.exit237

addFloat32Sigs.exit237:                           ; preds = %propagateFloat32NaN.exit248, %3034, %propagateFloat32NaN.exit244, %3190, %propagateFloat32NaN.exit240, %3353, %3358, %roundAndPackFloat32.exit238
  %3552 = load i32, ptr %213, align 4
  store i32 %3552, ptr %317, align 4
  br label %float32_add.exit221

3553:                                             ; preds = %float32_mul.exit251
  %3554 = load i32, ptr %318, align 4
  %3555 = load i32, ptr %319, align 4
  %3556 = load i32, ptr %320, align 4
  store i32 %3554, ptr %307, align 4
  store i32 %3555, ptr %308, align 4
  store i32 %3556, ptr %309, align 4
  %3557 = load i32, ptr %307, align 4
  store i32 %3557, ptr %224, align 4
  %3558 = load i32, ptr %224, align 4
  %3559 = and i32 %3558, 8388607
  store i32 %3559, ptr %313, align 4
  %3560 = load i32, ptr %307, align 4
  store i32 %3560, ptr %225, align 4
  %3561 = load i32, ptr %225, align 4
  %3562 = lshr i32 %3561, 23
  %3563 = and i32 %3562, 255
  store i32 %3563, ptr %310, align 4
  %3564 = load i32, ptr %308, align 4
  store i32 %3564, ptr %226, align 4
  %3565 = load i32, ptr %226, align 4
  %3566 = and i32 %3565, 8388607
  store i32 %3566, ptr %314, align 4
  %3567 = load i32, ptr %308, align 4
  store i32 %3567, ptr %227, align 4
  %3568 = load i32, ptr %227, align 4
  %3569 = lshr i32 %3568, 23
  %3570 = and i32 %3569, 255
  store i32 %3570, ptr %311, align 4
  %3571 = load i32, ptr %310, align 4
  %3572 = load i32, ptr %311, align 4
  %3573 = sub nsw i32 %3571, %3572
  store i32 %3573, ptr %316, align 4
  %3574 = load i32, ptr %313, align 4
  %3575 = shl i32 %3574, 7
  store i32 %3575, ptr %313, align 4
  %3576 = load i32, ptr %314, align 4
  %3577 = shl i32 %3576, 7
  store i32 %3577, ptr %314, align 4
  %3578 = load i32, ptr %316, align 4
  %3579 = icmp slt i32 0, %3578
  br i1 %3579, label %3580, label %3583

3580:                                             ; preds = %3553
  %3581 = load i32, ptr %310, align 4
  %3582 = icmp eq i32 %3581, 255
  br i1 %3582, label %3899, label %4010

3583:                                             ; preds = %3553
  %3584 = load i32, ptr %316, align 4
  %3585 = icmp slt i32 %3584, 0
  br i1 %3585, label %3586, label %3589

3586:                                             ; preds = %3583
  %3587 = load i32, ptr %311, align 4
  %3588 = icmp eq i32 %3587, 255
  br i1 %3588, label %3732, label %3851

3589:                                             ; preds = %3583
  %3590 = load i32, ptr %310, align 4
  %3591 = icmp eq i32 %3590, 255
  br i1 %3591, label %3592, label %3707

3592:                                             ; preds = %3589
  %3593 = load i32, ptr %313, align 4
  %3594 = load i32, ptr %314, align 4
  %3595 = or i32 %3593, %3594
  %3596 = icmp ne i32 %3595, 0
  br i1 %3596, label %3597, label %3703

3597:                                             ; preds = %3592
  %3598 = load i32, ptr %307, align 4
  %3599 = load i32, ptr %308, align 4
  store i32 %3598, ptr %234, align 4
  store i32 %3599, ptr %235, align 4
  %3600 = load i32, ptr %234, align 4
  store i32 %3600, ptr %228, align 4
  %3601 = load i32, ptr %228, align 4
  %3602 = shl i32 %3601, 1
  %3603 = icmp ult i32 -16777216, %3602
  %3604 = zext i1 %3603 to i32
  store i32 %3604, ptr %236, align 4
  %3605 = load i32, ptr %234, align 4
  store i32 %3605, ptr %229, align 4
  %3606 = load i32, ptr %229, align 4
  %3607 = lshr i32 %3606, 22
  %3608 = and i32 %3607, 511
  %3609 = icmp eq i32 %3608, 510
  br i1 %3609, label %3610, label %float32_is_signaling_nan.exit236

3610:                                             ; preds = %3597
  %3611 = load i32, ptr %229, align 4
  %3612 = and i32 %3611, 4194303
  %3613 = icmp ne i32 %3612, 0
  br label %float32_is_signaling_nan.exit236

float32_is_signaling_nan.exit236:                 ; preds = %3597, %3610
  %3614 = phi i1 [ false, %3597 ], [ %3613, %3610 ]
  %3615 = zext i1 %3614 to i32
  store i32 %3615, ptr %237, align 4
  %3616 = load i32, ptr %235, align 4
  store i32 %3616, ptr %230, align 4
  %3617 = load i32, ptr %230, align 4
  %3618 = shl i32 %3617, 1
  %3619 = icmp ult i32 -16777216, %3618
  %3620 = zext i1 %3619 to i32
  store i32 %3620, ptr %238, align 4
  %3621 = load i32, ptr %235, align 4
  store i32 %3621, ptr %231, align 4
  %3622 = load i32, ptr %231, align 4
  %3623 = lshr i32 %3622, 22
  %3624 = and i32 %3623, 511
  %3625 = icmp eq i32 %3624, 510
  br i1 %3625, label %3626, label %float32_is_signaling_nan.exit235

3626:                                             ; preds = %float32_is_signaling_nan.exit236
  %3627 = load i32, ptr %231, align 4
  %3628 = and i32 %3627, 4194303
  %3629 = icmp ne i32 %3628, 0
  br label %float32_is_signaling_nan.exit235

float32_is_signaling_nan.exit235:                 ; preds = %float32_is_signaling_nan.exit236, %3626
  %3630 = phi i1 [ false, %float32_is_signaling_nan.exit236 ], [ %3629, %3626 ]
  %3631 = zext i1 %3630 to i32
  store i32 %3631, ptr %239, align 4
  %3632 = load i32, ptr %234, align 4
  %3633 = or i32 %3632, 4194304
  store i32 %3633, ptr %234, align 4
  %3634 = load i32, ptr %235, align 4
  %3635 = or i32 %3634, 4194304
  store i32 %3635, ptr %235, align 4
  %3636 = load i32, ptr %237, align 4
  %3637 = load i32, ptr %239, align 4
  %3638 = or i32 %3636, %3637
  %3639 = icmp ne i32 %3638, 0
  br i1 %3639, label %3640, label %3644

3640:                                             ; preds = %float32_is_signaling_nan.exit235
  store i32 16, ptr %232, align 4
  %3641 = load i32, ptr %232, align 4
  %3642 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3643 = or i32 %3642, %3641
  store i32 %3643, ptr @movlite_inline_float_exception_flags, align 4
  br label %3644

3644:                                             ; preds = %3640, %float32_is_signaling_nan.exit235
  %3645 = load i32, ptr %237, align 4
  %3646 = icmp ne i32 %3645, 0
  br i1 %3646, label %3647, label %3660

3647:                                             ; preds = %3644
  %3648 = load i32, ptr %239, align 4
  %3649 = icmp ne i32 %3648, 0
  br i1 %3649, label %3650, label %3651

3650:                                             ; preds = %3647
  br label %3674

3651:                                             ; preds = %3647
  %3652 = load i32, ptr %238, align 4
  %3653 = icmp ne i32 %3652, 0
  br i1 %3653, label %3654, label %3656

3654:                                             ; preds = %3651
  %3655 = load i32, ptr %235, align 4
  br label %3658

3656:                                             ; preds = %3651
  %3657 = load i32, ptr %234, align 4
  br label %3658

3658:                                             ; preds = %3656, %3654
  %3659 = phi i32 [ %3655, %3654 ], [ %3657, %3656 ]
  store i32 %3659, ptr %233, align 4
  br label %propagateFloat32NaN.exit234

3660:                                             ; preds = %3644
  %3661 = load i32, ptr %236, align 4
  %3662 = icmp ne i32 %3661, 0
  br i1 %3662, label %3663, label %3700

3663:                                             ; preds = %3660
  %3664 = load i32, ptr %239, align 4
  %3665 = load i32, ptr %238, align 4
  %3666 = icmp ne i32 %3665, 0
  %3667 = xor i1 %3666, true
  %3668 = zext i1 %3667 to i32
  %3669 = or i32 %3664, %3668
  %3670 = icmp ne i32 %3669, 0
  br i1 %3670, label %3671, label %3673

3671:                                             ; preds = %3663
  %3672 = load i32, ptr %234, align 4
  store i32 %3672, ptr %233, align 4
  br label %propagateFloat32NaN.exit234

3673:                                             ; preds = %3663
  br label %3674

3674:                                             ; preds = %3673, %3650
  %3675 = load i32, ptr %234, align 4
  %3676 = shl i32 %3675, 1
  %3677 = load i32, ptr %235, align 4
  %3678 = shl i32 %3677, 1
  %3679 = icmp ult i32 %3676, %3678
  br i1 %3679, label %3680, label %3682

3680:                                             ; preds = %3674
  %3681 = load i32, ptr %235, align 4
  store i32 %3681, ptr %233, align 4
  br label %propagateFloat32NaN.exit234

3682:                                             ; preds = %3674
  %3683 = load i32, ptr %235, align 4
  %3684 = shl i32 %3683, 1
  %3685 = load i32, ptr %234, align 4
  %3686 = shl i32 %3685, 1
  %3687 = icmp ult i32 %3684, %3686
  br i1 %3687, label %3688, label %3690

3688:                                             ; preds = %3682
  %3689 = load i32, ptr %234, align 4
  store i32 %3689, ptr %233, align 4
  br label %propagateFloat32NaN.exit234

3690:                                             ; preds = %3682
  %3691 = load i32, ptr %234, align 4
  %3692 = load i32, ptr %235, align 4
  %3693 = icmp ult i32 %3691, %3692
  br i1 %3693, label %3694, label %3696

3694:                                             ; preds = %3690
  %3695 = load i32, ptr %234, align 4
  br label %3698

3696:                                             ; preds = %3690
  %3697 = load i32, ptr %235, align 4
  br label %3698

3698:                                             ; preds = %3696, %3694
  %3699 = phi i32 [ %3695, %3694 ], [ %3697, %3696 ]
  store i32 %3699, ptr %233, align 4
  br label %propagateFloat32NaN.exit234

3700:                                             ; preds = %3660
  %3701 = load i32, ptr %235, align 4
  store i32 %3701, ptr %233, align 4
  br label %propagateFloat32NaN.exit234

propagateFloat32NaN.exit234:                      ; preds = %3658, %3671, %3680, %3688, %3698, %3700
  %3702 = load i32, ptr %233, align 4
  store i32 %3702, ptr %306, align 4
  br label %subFloat32Sigs.exit222

3703:                                             ; preds = %3592
  store i32 16, ptr %240, align 4
  %3704 = load i32, ptr %240, align 4
  %3705 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3706 = or i32 %3705, %3704
  store i32 %3706, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %306, align 4
  br label %subFloat32Sigs.exit222

3707:                                             ; preds = %3589
  %3708 = load i32, ptr %310, align 4
  %3709 = icmp eq i32 %3708, 0
  br i1 %3709, label %3710, label %3711

3710:                                             ; preds = %3707
  store i32 1, ptr %310, align 4
  store i32 1, ptr %311, align 4
  br label %3711

3711:                                             ; preds = %3710, %3707
  %3712 = load i32, ptr %314, align 4
  %3713 = load i32, ptr %313, align 4
  %3714 = icmp ult i32 %3712, %3713
  br i1 %3714, label %3715, label %3716

3715:                                             ; preds = %3711
  br label %4050

3716:                                             ; preds = %3711
  %3717 = load i32, ptr %313, align 4
  %3718 = load i32, ptr %314, align 4
  %3719 = icmp ult i32 %3717, %3718
  br i1 %3719, label %3720, label %3721

3720:                                             ; preds = %3716
  br label %3892

3721:                                             ; preds = %3716
  %3722 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  %3723 = icmp eq i32 %3722, 2
  %3724 = zext i1 %3723 to i32
  store i32 %3724, ptr %241, align 4
  store i32 0, ptr %242, align 4
  store i32 0, ptr %243, align 4
  %3725 = load i32, ptr %241, align 4
  %3726 = shl i32 %3725, 31
  %3727 = load i32, ptr %242, align 4
  %3728 = shl i32 %3727, 23
  %3729 = add i32 %3726, %3728
  %3730 = load i32, ptr %243, align 4
  %3731 = add i32 %3729, %3730
  store i32 %3731, ptr %306, align 4
  br label %subFloat32Sigs.exit222

3732:                                             ; preds = %3586
  %3733 = load i32, ptr %314, align 4
  %3734 = icmp ne i32 %3733, 0
  br i1 %3734, label %3735, label %3841

3735:                                             ; preds = %3732
  %3736 = load i32, ptr %307, align 4
  %3737 = load i32, ptr %308, align 4
  store i32 %3736, ptr %250, align 4
  store i32 %3737, ptr %251, align 4
  %3738 = load i32, ptr %250, align 4
  store i32 %3738, ptr %244, align 4
  %3739 = load i32, ptr %244, align 4
  %3740 = shl i32 %3739, 1
  %3741 = icmp ult i32 -16777216, %3740
  %3742 = zext i1 %3741 to i32
  store i32 %3742, ptr %252, align 4
  %3743 = load i32, ptr %250, align 4
  store i32 %3743, ptr %245, align 4
  %3744 = load i32, ptr %245, align 4
  %3745 = lshr i32 %3744, 22
  %3746 = and i32 %3745, 511
  %3747 = icmp eq i32 %3746, 510
  br i1 %3747, label %3748, label %float32_is_signaling_nan.exit233

3748:                                             ; preds = %3735
  %3749 = load i32, ptr %245, align 4
  %3750 = and i32 %3749, 4194303
  %3751 = icmp ne i32 %3750, 0
  br label %float32_is_signaling_nan.exit233

float32_is_signaling_nan.exit233:                 ; preds = %3735, %3748
  %3752 = phi i1 [ false, %3735 ], [ %3751, %3748 ]
  %3753 = zext i1 %3752 to i32
  store i32 %3753, ptr %253, align 4
  %3754 = load i32, ptr %251, align 4
  store i32 %3754, ptr %246, align 4
  %3755 = load i32, ptr %246, align 4
  %3756 = shl i32 %3755, 1
  %3757 = icmp ult i32 -16777216, %3756
  %3758 = zext i1 %3757 to i32
  store i32 %3758, ptr %254, align 4
  %3759 = load i32, ptr %251, align 4
  store i32 %3759, ptr %247, align 4
  %3760 = load i32, ptr %247, align 4
  %3761 = lshr i32 %3760, 22
  %3762 = and i32 %3761, 511
  %3763 = icmp eq i32 %3762, 510
  br i1 %3763, label %3764, label %float32_is_signaling_nan.exit232

3764:                                             ; preds = %float32_is_signaling_nan.exit233
  %3765 = load i32, ptr %247, align 4
  %3766 = and i32 %3765, 4194303
  %3767 = icmp ne i32 %3766, 0
  br label %float32_is_signaling_nan.exit232

float32_is_signaling_nan.exit232:                 ; preds = %float32_is_signaling_nan.exit233, %3764
  %3768 = phi i1 [ false, %float32_is_signaling_nan.exit233 ], [ %3767, %3764 ]
  %3769 = zext i1 %3768 to i32
  store i32 %3769, ptr %255, align 4
  %3770 = load i32, ptr %250, align 4
  %3771 = or i32 %3770, 4194304
  store i32 %3771, ptr %250, align 4
  %3772 = load i32, ptr %251, align 4
  %3773 = or i32 %3772, 4194304
  store i32 %3773, ptr %251, align 4
  %3774 = load i32, ptr %253, align 4
  %3775 = load i32, ptr %255, align 4
  %3776 = or i32 %3774, %3775
  %3777 = icmp ne i32 %3776, 0
  br i1 %3777, label %3778, label %3782

3778:                                             ; preds = %float32_is_signaling_nan.exit232
  store i32 16, ptr %248, align 4
  %3779 = load i32, ptr %248, align 4
  %3780 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3781 = or i32 %3780, %3779
  store i32 %3781, ptr @movlite_inline_float_exception_flags, align 4
  br label %3782

3782:                                             ; preds = %3778, %float32_is_signaling_nan.exit232
  %3783 = load i32, ptr %253, align 4
  %3784 = icmp ne i32 %3783, 0
  br i1 %3784, label %3785, label %3798

3785:                                             ; preds = %3782
  %3786 = load i32, ptr %255, align 4
  %3787 = icmp ne i32 %3786, 0
  br i1 %3787, label %3788, label %3789

3788:                                             ; preds = %3785
  br label %3812

3789:                                             ; preds = %3785
  %3790 = load i32, ptr %254, align 4
  %3791 = icmp ne i32 %3790, 0
  br i1 %3791, label %3792, label %3794

3792:                                             ; preds = %3789
  %3793 = load i32, ptr %251, align 4
  br label %3796

3794:                                             ; preds = %3789
  %3795 = load i32, ptr %250, align 4
  br label %3796

3796:                                             ; preds = %3794, %3792
  %3797 = phi i32 [ %3793, %3792 ], [ %3795, %3794 ]
  store i32 %3797, ptr %249, align 4
  br label %propagateFloat32NaN.exit231

3798:                                             ; preds = %3782
  %3799 = load i32, ptr %252, align 4
  %3800 = icmp ne i32 %3799, 0
  br i1 %3800, label %3801, label %3838

3801:                                             ; preds = %3798
  %3802 = load i32, ptr %255, align 4
  %3803 = load i32, ptr %254, align 4
  %3804 = icmp ne i32 %3803, 0
  %3805 = xor i1 %3804, true
  %3806 = zext i1 %3805 to i32
  %3807 = or i32 %3802, %3806
  %3808 = icmp ne i32 %3807, 0
  br i1 %3808, label %3809, label %3811

3809:                                             ; preds = %3801
  %3810 = load i32, ptr %250, align 4
  store i32 %3810, ptr %249, align 4
  br label %propagateFloat32NaN.exit231

3811:                                             ; preds = %3801
  br label %3812

3812:                                             ; preds = %3811, %3788
  %3813 = load i32, ptr %250, align 4
  %3814 = shl i32 %3813, 1
  %3815 = load i32, ptr %251, align 4
  %3816 = shl i32 %3815, 1
  %3817 = icmp ult i32 %3814, %3816
  br i1 %3817, label %3818, label %3820

3818:                                             ; preds = %3812
  %3819 = load i32, ptr %251, align 4
  store i32 %3819, ptr %249, align 4
  br label %propagateFloat32NaN.exit231

3820:                                             ; preds = %3812
  %3821 = load i32, ptr %251, align 4
  %3822 = shl i32 %3821, 1
  %3823 = load i32, ptr %250, align 4
  %3824 = shl i32 %3823, 1
  %3825 = icmp ult i32 %3822, %3824
  br i1 %3825, label %3826, label %3828

3826:                                             ; preds = %3820
  %3827 = load i32, ptr %250, align 4
  store i32 %3827, ptr %249, align 4
  br label %propagateFloat32NaN.exit231

3828:                                             ; preds = %3820
  %3829 = load i32, ptr %250, align 4
  %3830 = load i32, ptr %251, align 4
  %3831 = icmp ult i32 %3829, %3830
  br i1 %3831, label %3832, label %3834

3832:                                             ; preds = %3828
  %3833 = load i32, ptr %250, align 4
  br label %3836

3834:                                             ; preds = %3828
  %3835 = load i32, ptr %251, align 4
  br label %3836

3836:                                             ; preds = %3834, %3832
  %3837 = phi i32 [ %3833, %3832 ], [ %3835, %3834 ]
  store i32 %3837, ptr %249, align 4
  br label %propagateFloat32NaN.exit231

3838:                                             ; preds = %3798
  %3839 = load i32, ptr %251, align 4
  store i32 %3839, ptr %249, align 4
  br label %propagateFloat32NaN.exit231

propagateFloat32NaN.exit231:                      ; preds = %3796, %3809, %3818, %3826, %3836, %3838
  %3840 = load i32, ptr %249, align 4
  store i32 %3840, ptr %306, align 4
  br label %subFloat32Sigs.exit222

3841:                                             ; preds = %3732
  %3842 = load i32, ptr %309, align 4
  %3843 = xor i32 %3842, 1
  store i32 %3843, ptr %256, align 4
  store i32 255, ptr %257, align 4
  store i32 0, ptr %258, align 4
  %3844 = load i32, ptr %256, align 4
  %3845 = shl i32 %3844, 31
  %3846 = load i32, ptr %257, align 4
  %3847 = shl i32 %3846, 23
  %3848 = add i32 %3845, %3847
  %3849 = load i32, ptr %258, align 4
  %3850 = add i32 %3848, %3849
  store i32 %3850, ptr %306, align 4
  br label %subFloat32Sigs.exit222

3851:                                             ; preds = %3586
  %3852 = load i32, ptr %310, align 4
  %3853 = icmp eq i32 %3852, 0
  br i1 %3853, label %3854, label %3857

3854:                                             ; preds = %3851
  %3855 = load i32, ptr %316, align 4
  %3856 = add nsw i32 %3855, 1
  store i32 %3856, ptr %316, align 4
  br label %3860

3857:                                             ; preds = %3851
  %3858 = load i32, ptr %313, align 4
  %3859 = or i32 %3858, 1073741824
  store i32 %3859, ptr %313, align 4
  br label %3860

3860:                                             ; preds = %3857, %3854
  %3861 = load i32, ptr %313, align 4
  %3862 = load i32, ptr %316, align 4
  %3863 = sub nsw i32 0, %3862
  store i32 %3861, ptr %259, align 4
  store i32 %3863, ptr %260, align 4
  store ptr %313, ptr %261, align 8
  %3864 = load i32, ptr %260, align 4
  %3865 = icmp eq i32 %3864, 0
  br i1 %3865, label %3866, label %3868

3866:                                             ; preds = %3860
  %3867 = load i32, ptr %259, align 4
  store i32 %3867, ptr %262, align 4
  br label %shift32RightJamming.exit230

3868:                                             ; preds = %3860
  %3869 = load i32, ptr %260, align 4
  %3870 = icmp slt i32 %3869, 32
  br i1 %3870, label %3871, label %3883

3871:                                             ; preds = %3868
  %3872 = load i32, ptr %259, align 4
  %3873 = load i32, ptr %260, align 4
  %3874 = lshr i32 %3872, %3873
  %3875 = load i32, ptr %259, align 4
  %3876 = load i32, ptr %260, align 4
  %3877 = sub nsw i32 0, %3876
  %3878 = and i32 %3877, 31
  %3879 = shl i32 %3875, %3878
  %3880 = icmp ne i32 %3879, 0
  %3881 = zext i1 %3880 to i32
  %3882 = or i32 %3874, %3881
  store i32 %3882, ptr %262, align 4
  br label %3887

3883:                                             ; preds = %3868
  %3884 = load i32, ptr %259, align 4
  %3885 = icmp ne i32 %3884, 0
  %3886 = zext i1 %3885 to i32
  store i32 %3886, ptr %262, align 4
  br label %3887

3887:                                             ; preds = %3883, %3871
  br label %shift32RightJamming.exit230

shift32RightJamming.exit230:                      ; preds = %3866, %3887
  %3888 = load i32, ptr %262, align 4
  %3889 = load ptr, ptr %261, align 8
  store i32 %3888, ptr %3889, align 4
  %3890 = load i32, ptr %314, align 4
  %3891 = or i32 %3890, 1073741824
  store i32 %3891, ptr %314, align 4
  br label %3892

3892:                                             ; preds = %shift32RightJamming.exit230, %3720
  %3893 = load i32, ptr %314, align 4
  %3894 = load i32, ptr %313, align 4
  %3895 = sub i32 %3893, %3894
  store i32 %3895, ptr %315, align 4
  %3896 = load i32, ptr %311, align 4
  store i32 %3896, ptr %312, align 4
  %3897 = load i32, ptr %309, align 4
  %3898 = xor i32 %3897, 1
  store i32 %3898, ptr %309, align 4
  br label %4055

3899:                                             ; preds = %3580
  %3900 = load i32, ptr %313, align 4
  %3901 = icmp ne i32 %3900, 0
  br i1 %3901, label %3902, label %4008

3902:                                             ; preds = %3899
  %3903 = load i32, ptr %307, align 4
  %3904 = load i32, ptr %308, align 4
  store i32 %3903, ptr %269, align 4
  store i32 %3904, ptr %270, align 4
  %3905 = load i32, ptr %269, align 4
  store i32 %3905, ptr %263, align 4
  %3906 = load i32, ptr %263, align 4
  %3907 = shl i32 %3906, 1
  %3908 = icmp ult i32 -16777216, %3907
  %3909 = zext i1 %3908 to i32
  store i32 %3909, ptr %271, align 4
  %3910 = load i32, ptr %269, align 4
  store i32 %3910, ptr %264, align 4
  %3911 = load i32, ptr %264, align 4
  %3912 = lshr i32 %3911, 22
  %3913 = and i32 %3912, 511
  %3914 = icmp eq i32 %3913, 510
  br i1 %3914, label %3915, label %float32_is_signaling_nan.exit229

3915:                                             ; preds = %3902
  %3916 = load i32, ptr %264, align 4
  %3917 = and i32 %3916, 4194303
  %3918 = icmp ne i32 %3917, 0
  br label %float32_is_signaling_nan.exit229

float32_is_signaling_nan.exit229:                 ; preds = %3902, %3915
  %3919 = phi i1 [ false, %3902 ], [ %3918, %3915 ]
  %3920 = zext i1 %3919 to i32
  store i32 %3920, ptr %272, align 4
  %3921 = load i32, ptr %270, align 4
  store i32 %3921, ptr %265, align 4
  %3922 = load i32, ptr %265, align 4
  %3923 = shl i32 %3922, 1
  %3924 = icmp ult i32 -16777216, %3923
  %3925 = zext i1 %3924 to i32
  store i32 %3925, ptr %273, align 4
  %3926 = load i32, ptr %270, align 4
  store i32 %3926, ptr %266, align 4
  %3927 = load i32, ptr %266, align 4
  %3928 = lshr i32 %3927, 22
  %3929 = and i32 %3928, 511
  %3930 = icmp eq i32 %3929, 510
  br i1 %3930, label %3931, label %float32_is_signaling_nan.exit228

3931:                                             ; preds = %float32_is_signaling_nan.exit229
  %3932 = load i32, ptr %266, align 4
  %3933 = and i32 %3932, 4194303
  %3934 = icmp ne i32 %3933, 0
  br label %float32_is_signaling_nan.exit228

float32_is_signaling_nan.exit228:                 ; preds = %float32_is_signaling_nan.exit229, %3931
  %3935 = phi i1 [ false, %float32_is_signaling_nan.exit229 ], [ %3934, %3931 ]
  %3936 = zext i1 %3935 to i32
  store i32 %3936, ptr %274, align 4
  %3937 = load i32, ptr %269, align 4
  %3938 = or i32 %3937, 4194304
  store i32 %3938, ptr %269, align 4
  %3939 = load i32, ptr %270, align 4
  %3940 = or i32 %3939, 4194304
  store i32 %3940, ptr %270, align 4
  %3941 = load i32, ptr %272, align 4
  %3942 = load i32, ptr %274, align 4
  %3943 = or i32 %3941, %3942
  %3944 = icmp ne i32 %3943, 0
  br i1 %3944, label %3945, label %3949

3945:                                             ; preds = %float32_is_signaling_nan.exit228
  store i32 16, ptr %267, align 4
  %3946 = load i32, ptr %267, align 4
  %3947 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %3948 = or i32 %3947, %3946
  store i32 %3948, ptr @movlite_inline_float_exception_flags, align 4
  br label %3949

3949:                                             ; preds = %3945, %float32_is_signaling_nan.exit228
  %3950 = load i32, ptr %272, align 4
  %3951 = icmp ne i32 %3950, 0
  br i1 %3951, label %3952, label %3965

3952:                                             ; preds = %3949
  %3953 = load i32, ptr %274, align 4
  %3954 = icmp ne i32 %3953, 0
  br i1 %3954, label %3955, label %3956

3955:                                             ; preds = %3952
  br label %3979

3956:                                             ; preds = %3952
  %3957 = load i32, ptr %273, align 4
  %3958 = icmp ne i32 %3957, 0
  br i1 %3958, label %3959, label %3961

3959:                                             ; preds = %3956
  %3960 = load i32, ptr %270, align 4
  br label %3963

3961:                                             ; preds = %3956
  %3962 = load i32, ptr %269, align 4
  br label %3963

3963:                                             ; preds = %3961, %3959
  %3964 = phi i32 [ %3960, %3959 ], [ %3962, %3961 ]
  store i32 %3964, ptr %268, align 4
  br label %propagateFloat32NaN.exit227

3965:                                             ; preds = %3949
  %3966 = load i32, ptr %271, align 4
  %3967 = icmp ne i32 %3966, 0
  br i1 %3967, label %3968, label %4005

3968:                                             ; preds = %3965
  %3969 = load i32, ptr %274, align 4
  %3970 = load i32, ptr %273, align 4
  %3971 = icmp ne i32 %3970, 0
  %3972 = xor i1 %3971, true
  %3973 = zext i1 %3972 to i32
  %3974 = or i32 %3969, %3973
  %3975 = icmp ne i32 %3974, 0
  br i1 %3975, label %3976, label %3978

3976:                                             ; preds = %3968
  %3977 = load i32, ptr %269, align 4
  store i32 %3977, ptr %268, align 4
  br label %propagateFloat32NaN.exit227

3978:                                             ; preds = %3968
  br label %3979

3979:                                             ; preds = %3978, %3955
  %3980 = load i32, ptr %269, align 4
  %3981 = shl i32 %3980, 1
  %3982 = load i32, ptr %270, align 4
  %3983 = shl i32 %3982, 1
  %3984 = icmp ult i32 %3981, %3983
  br i1 %3984, label %3985, label %3987

3985:                                             ; preds = %3979
  %3986 = load i32, ptr %270, align 4
  store i32 %3986, ptr %268, align 4
  br label %propagateFloat32NaN.exit227

3987:                                             ; preds = %3979
  %3988 = load i32, ptr %270, align 4
  %3989 = shl i32 %3988, 1
  %3990 = load i32, ptr %269, align 4
  %3991 = shl i32 %3990, 1
  %3992 = icmp ult i32 %3989, %3991
  br i1 %3992, label %3993, label %3995

3993:                                             ; preds = %3987
  %3994 = load i32, ptr %269, align 4
  store i32 %3994, ptr %268, align 4
  br label %propagateFloat32NaN.exit227

3995:                                             ; preds = %3987
  %3996 = load i32, ptr %269, align 4
  %3997 = load i32, ptr %270, align 4
  %3998 = icmp ult i32 %3996, %3997
  br i1 %3998, label %3999, label %4001

3999:                                             ; preds = %3995
  %4000 = load i32, ptr %269, align 4
  br label %4003

4001:                                             ; preds = %3995
  %4002 = load i32, ptr %270, align 4
  br label %4003

4003:                                             ; preds = %4001, %3999
  %4004 = phi i32 [ %4000, %3999 ], [ %4002, %4001 ]
  store i32 %4004, ptr %268, align 4
  br label %propagateFloat32NaN.exit227

4005:                                             ; preds = %3965
  %4006 = load i32, ptr %270, align 4
  store i32 %4006, ptr %268, align 4
  br label %propagateFloat32NaN.exit227

propagateFloat32NaN.exit227:                      ; preds = %3963, %3976, %3985, %3993, %4003, %4005
  %4007 = load i32, ptr %268, align 4
  store i32 %4007, ptr %306, align 4
  br label %subFloat32Sigs.exit222

4008:                                             ; preds = %3899
  %4009 = load i32, ptr %307, align 4
  store i32 %4009, ptr %306, align 4
  br label %subFloat32Sigs.exit222

4010:                                             ; preds = %3580
  %4011 = load i32, ptr %311, align 4
  %4012 = icmp eq i32 %4011, 0
  br i1 %4012, label %4013, label %4016

4013:                                             ; preds = %4010
  %4014 = load i32, ptr %316, align 4
  %4015 = add nsw i32 %4014, -1
  store i32 %4015, ptr %316, align 4
  br label %4019

4016:                                             ; preds = %4010
  %4017 = load i32, ptr %314, align 4
  %4018 = or i32 %4017, 1073741824
  store i32 %4018, ptr %314, align 4
  br label %4019

4019:                                             ; preds = %4016, %4013
  %4020 = load i32, ptr %314, align 4
  %4021 = load i32, ptr %316, align 4
  store i32 %4020, ptr %275, align 4
  store i32 %4021, ptr %276, align 4
  store ptr %314, ptr %277, align 8
  %4022 = load i32, ptr %276, align 4
  %4023 = icmp eq i32 %4022, 0
  br i1 %4023, label %4024, label %4026

4024:                                             ; preds = %4019
  %4025 = load i32, ptr %275, align 4
  store i32 %4025, ptr %278, align 4
  br label %shift32RightJamming.exit226

4026:                                             ; preds = %4019
  %4027 = load i32, ptr %276, align 4
  %4028 = icmp slt i32 %4027, 32
  br i1 %4028, label %4029, label %4041

4029:                                             ; preds = %4026
  %4030 = load i32, ptr %275, align 4
  %4031 = load i32, ptr %276, align 4
  %4032 = lshr i32 %4030, %4031
  %4033 = load i32, ptr %275, align 4
  %4034 = load i32, ptr %276, align 4
  %4035 = sub nsw i32 0, %4034
  %4036 = and i32 %4035, 31
  %4037 = shl i32 %4033, %4036
  %4038 = icmp ne i32 %4037, 0
  %4039 = zext i1 %4038 to i32
  %4040 = or i32 %4032, %4039
  store i32 %4040, ptr %278, align 4
  br label %4045

4041:                                             ; preds = %4026
  %4042 = load i32, ptr %275, align 4
  %4043 = icmp ne i32 %4042, 0
  %4044 = zext i1 %4043 to i32
  store i32 %4044, ptr %278, align 4
  br label %4045

4045:                                             ; preds = %4041, %4029
  br label %shift32RightJamming.exit226

shift32RightJamming.exit226:                      ; preds = %4024, %4045
  %4046 = load i32, ptr %278, align 4
  %4047 = load ptr, ptr %277, align 8
  store i32 %4046, ptr %4047, align 4
  %4048 = load i32, ptr %313, align 4
  %4049 = or i32 %4048, 1073741824
  store i32 %4049, ptr %313, align 4
  br label %4050

4050:                                             ; preds = %shift32RightJamming.exit226, %3715
  %4051 = load i32, ptr %313, align 4
  %4052 = load i32, ptr %314, align 4
  %4053 = sub i32 %4051, %4052
  store i32 %4053, ptr %315, align 4
  %4054 = load i32, ptr %310, align 4
  store i32 %4054, ptr %312, align 4
  br label %4055

4055:                                             ; preds = %4050, %3892
  %4056 = load i32, ptr %312, align 4
  %4057 = add nsw i32 %4056, -1
  store i32 %4057, ptr %312, align 4
  %4058 = load i32, ptr %309, align 4
  %4059 = load i32, ptr %312, align 4
  %4060 = load i32, ptr %315, align 4
  store i32 %4058, ptr %302, align 4
  store i32 %4059, ptr %303, align 4
  store i32 %4060, ptr %304, align 4
  %4061 = load i32, ptr %304, align 4
  store i32 %4061, ptr %279, align 4
  store i32 0, ptr %280, align 4
  %4062 = load i32, ptr %279, align 4
  %4063 = icmp ult i32 %4062, 65536
  br i1 %4063, label %4064, label %4069

4064:                                             ; preds = %4055
  %4065 = load i32, ptr %280, align 4
  %4066 = add nsw i32 %4065, 16
  store i32 %4066, ptr %280, align 4
  %4067 = load i32, ptr %279, align 4
  %4068 = shl i32 %4067, 16
  store i32 %4068, ptr %279, align 4
  br label %4069

4069:                                             ; preds = %4064, %4055
  %4070 = load i32, ptr %279, align 4
  %4071 = icmp ult i32 %4070, 16777216
  br i1 %4071, label %4072, label %countLeadingZeros32.exit225

4072:                                             ; preds = %4069
  %4073 = load i32, ptr %280, align 4
  %4074 = add nsw i32 %4073, 8
  store i32 %4074, ptr %280, align 4
  %4075 = load i32, ptr %279, align 4
  %4076 = shl i32 %4075, 8
  store i32 %4076, ptr %279, align 4
  br label %countLeadingZeros32.exit225

countLeadingZeros32.exit225:                      ; preds = %4069, %4072
  %4077 = load i32, ptr %279, align 4
  %4078 = lshr i32 %4077, 24
  %4079 = zext i32 %4078 to i64
  %4080 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4079
  %4081 = load i32, ptr %4080, align 4
  %4082 = load i32, ptr %280, align 4
  %4083 = add nsw i32 %4082, %4081
  store i32 %4083, ptr %280, align 4
  %4084 = load i32, ptr %280, align 4
  %4085 = sub nsw i32 %4084, 1
  store i32 %4085, ptr %305, align 4
  %4086 = load i32, ptr %302, align 4
  %4087 = load i32, ptr %303, align 4
  %4088 = load i32, ptr %305, align 4
  %4089 = sub nsw i32 %4087, %4088
  %4090 = load i32, ptr %304, align 4
  %4091 = load i32, ptr %305, align 4
  %4092 = shl i32 %4090, %4091
  store i32 %4086, ptr %294, align 4
  store i32 %4089, ptr %295, align 4
  store i32 %4092, ptr %296, align 4
  %4093 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %4093, ptr %297, align 4
  %4094 = load i32, ptr %297, align 4
  %4095 = icmp eq i32 %4094, 0
  %4096 = zext i1 %4095 to i32
  store i32 %4096, ptr %298, align 4
  store i32 64, ptr %299, align 4
  %4097 = load i32, ptr %298, align 4
  %4098 = icmp ne i32 %4097, 0
  br i1 %4098, label %4118, label %4099

4099:                                             ; preds = %countLeadingZeros32.exit225
  %4100 = load i32, ptr %297, align 4
  %4101 = icmp eq i32 %4100, 1
  br i1 %4101, label %4102, label %4103

4102:                                             ; preds = %4099
  store i32 0, ptr %299, align 4
  br label %4117

4103:                                             ; preds = %4099
  store i32 127, ptr %299, align 4
  %4104 = load i32, ptr %294, align 4
  %4105 = icmp ne i32 %4104, 0
  br i1 %4105, label %4106, label %4111

4106:                                             ; preds = %4103
  %4107 = load i32, ptr %297, align 4
  %4108 = icmp eq i32 %4107, 3
  br i1 %4108, label %4109, label %4110

4109:                                             ; preds = %4106
  store i32 0, ptr %299, align 4
  br label %4110

4110:                                             ; preds = %4109, %4106
  br label %4116

4111:                                             ; preds = %4103
  %4112 = load i32, ptr %297, align 4
  %4113 = icmp eq i32 %4112, 2
  br i1 %4113, label %4114, label %4115

4114:                                             ; preds = %4111
  store i32 0, ptr %299, align 4
  br label %4115

4115:                                             ; preds = %4114, %4111
  br label %4116

4116:                                             ; preds = %4115, %4110
  br label %4117

4117:                                             ; preds = %4116, %4102
  br label %4118

4118:                                             ; preds = %4117, %countLeadingZeros32.exit225
  %4119 = load i32, ptr %296, align 4
  %4120 = and i32 %4119, 127
  store i32 %4120, ptr %300, align 4
  %4121 = load i32, ptr %295, align 4
  %4122 = trunc i32 %4121 to i16
  %4123 = zext i16 %4122 to i32
  %4124 = icmp sle i32 253, %4123
  br i1 %4124, label %4125, label %4211

4125:                                             ; preds = %4118
  %4126 = load i32, ptr %295, align 4
  %4127 = icmp slt i32 253, %4126
  br i1 %4127, label %4136, label %4128

4128:                                             ; preds = %4125
  %4129 = load i32, ptr %295, align 4
  %4130 = icmp eq i32 %4129, 253
  br i1 %4130, label %4131, label %4152

4131:                                             ; preds = %4128
  %4132 = load i32, ptr %296, align 4
  %4133 = load i32, ptr %299, align 4
  %4134 = add i32 %4132, %4133
  %4135 = icmp slt i32 %4134, 0
  br i1 %4135, label %4136, label %4152

4136:                                             ; preds = %4131, %4125
  store i32 5, ptr %281, align 4
  %4137 = load i32, ptr %281, align 4
  %4138 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4139 = or i32 %4138, %4137
  store i32 %4139, ptr @movlite_inline_float_exception_flags, align 4
  %4140 = load i32, ptr %294, align 4
  store i32 %4140, ptr %282, align 4
  store i32 255, ptr %283, align 4
  store i32 0, ptr %284, align 4
  %4141 = load i32, ptr %282, align 4
  %4142 = shl i32 %4141, 31
  %4143 = load i32, ptr %283, align 4
  %4144 = shl i32 %4143, 23
  %4145 = add i32 %4142, %4144
  %4146 = load i32, ptr %284, align 4
  %4147 = add i32 %4145, %4146
  %4148 = load i32, ptr %299, align 4
  %4149 = icmp eq i32 %4148, 0
  %4150 = zext i1 %4149 to i32
  %4151 = sub i32 %4147, %4150
  store i32 %4151, ptr %293, align 4
  br label %roundAndPackFloat32.exit223

4152:                                             ; preds = %4131, %4128
  %4153 = load i32, ptr %295, align 4
  %4154 = icmp slt i32 %4153, 0
  br i1 %4154, label %4155, label %4210

4155:                                             ; preds = %4152
  %4156 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %4157 = icmp eq i32 %4156, 1
  br i1 %4157, label %4166, label %4158

4158:                                             ; preds = %4155
  %4159 = load i32, ptr %295, align 4
  %4160 = icmp slt i32 %4159, -1
  br i1 %4160, label %4166, label %4161

4161:                                             ; preds = %4158
  %4162 = load i32, ptr %296, align 4
  %4163 = load i32, ptr %299, align 4
  %4164 = add i32 %4162, %4163
  %4165 = icmp ult i32 %4164, -2147483648
  br label %4166

4166:                                             ; preds = %4161, %4158, %4155
  %4167 = phi i1 [ true, %4158 ], [ true, %4155 ], [ %4165, %4161 ]
  %4168 = zext i1 %4167 to i32
  store i32 %4168, ptr %301, align 4
  %4169 = load i32, ptr %296, align 4
  %4170 = load i32, ptr %295, align 4
  %4171 = sub nsw i32 0, %4170
  store i32 %4169, ptr %285, align 4
  store i32 %4171, ptr %286, align 4
  store ptr %296, ptr %287, align 8
  %4172 = load i32, ptr %286, align 4
  %4173 = icmp eq i32 %4172, 0
  br i1 %4173, label %4174, label %4176

4174:                                             ; preds = %4166
  %4175 = load i32, ptr %285, align 4
  store i32 %4175, ptr %288, align 4
  br label %shift32RightJamming.exit224

4176:                                             ; preds = %4166
  %4177 = load i32, ptr %286, align 4
  %4178 = icmp slt i32 %4177, 32
  br i1 %4178, label %4179, label %4191

4179:                                             ; preds = %4176
  %4180 = load i32, ptr %285, align 4
  %4181 = load i32, ptr %286, align 4
  %4182 = lshr i32 %4180, %4181
  %4183 = load i32, ptr %285, align 4
  %4184 = load i32, ptr %286, align 4
  %4185 = sub nsw i32 0, %4184
  %4186 = and i32 %4185, 31
  %4187 = shl i32 %4183, %4186
  %4188 = icmp ne i32 %4187, 0
  %4189 = zext i1 %4188 to i32
  %4190 = or i32 %4182, %4189
  store i32 %4190, ptr %288, align 4
  br label %4195

4191:                                             ; preds = %4176
  %4192 = load i32, ptr %285, align 4
  %4193 = icmp ne i32 %4192, 0
  %4194 = zext i1 %4193 to i32
  store i32 %4194, ptr %288, align 4
  br label %4195

4195:                                             ; preds = %4191, %4179
  br label %shift32RightJamming.exit224

shift32RightJamming.exit224:                      ; preds = %4174, %4195
  %4196 = load i32, ptr %288, align 4
  %4197 = load ptr, ptr %287, align 8
  store i32 %4196, ptr %4197, align 4
  store i32 0, ptr %295, align 4
  %4198 = load i32, ptr %296, align 4
  %4199 = and i32 %4198, 127
  store i32 %4199, ptr %300, align 4
  %4200 = load i32, ptr %301, align 4
  %4201 = icmp ne i32 %4200, 0
  br i1 %4201, label %4202, label %4209

4202:                                             ; preds = %shift32RightJamming.exit224
  %4203 = load i32, ptr %300, align 4
  %4204 = icmp ne i32 %4203, 0
  br i1 %4204, label %4205, label %4209

4205:                                             ; preds = %4202
  store i32 2, ptr %289, align 4
  %4206 = load i32, ptr %289, align 4
  %4207 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4208 = or i32 %4207, %4206
  store i32 %4208, ptr @movlite_inline_float_exception_flags, align 4
  br label %4209

4209:                                             ; preds = %4205, %4202, %shift32RightJamming.exit224
  br label %4210

4210:                                             ; preds = %4209, %4152
  br label %4211

4211:                                             ; preds = %4210, %4118
  %4212 = load i32, ptr %300, align 4
  %4213 = icmp ne i32 %4212, 0
  br i1 %4213, label %4214, label %4217

4214:                                             ; preds = %4211
  %4215 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4216 = or i32 %4215, 1
  store i32 %4216, ptr @movlite_inline_float_exception_flags, align 4
  br label %4217

4217:                                             ; preds = %4214, %4211
  %4218 = load i32, ptr %296, align 4
  %4219 = load i32, ptr %299, align 4
  %4220 = add i32 %4218, %4219
  %4221 = lshr i32 %4220, 7
  store i32 %4221, ptr %296, align 4
  %4222 = load i32, ptr %300, align 4
  %4223 = xor i32 %4222, 64
  %4224 = icmp eq i32 %4223, 0
  %4225 = zext i1 %4224 to i32
  %4226 = load i32, ptr %298, align 4
  %4227 = and i32 %4225, %4226
  %4228 = xor i32 %4227, -1
  %4229 = load i32, ptr %296, align 4
  %4230 = and i32 %4229, %4228
  store i32 %4230, ptr %296, align 4
  %4231 = load i32, ptr %296, align 4
  %4232 = icmp eq i32 %4231, 0
  br i1 %4232, label %4233, label %4234

4233:                                             ; preds = %4217
  store i32 0, ptr %295, align 4
  br label %4234

4234:                                             ; preds = %4233, %4217
  %4235 = load i32, ptr %294, align 4
  %4236 = load i32, ptr %295, align 4
  %4237 = load i32, ptr %296, align 4
  store i32 %4235, ptr %290, align 4
  store i32 %4236, ptr %291, align 4
  store i32 %4237, ptr %292, align 4
  %4238 = load i32, ptr %290, align 4
  %4239 = shl i32 %4238, 31
  %4240 = load i32, ptr %291, align 4
  %4241 = shl i32 %4240, 23
  %4242 = add i32 %4239, %4241
  %4243 = load i32, ptr %292, align 4
  %4244 = add i32 %4242, %4243
  store i32 %4244, ptr %293, align 4
  br label %roundAndPackFloat32.exit223

roundAndPackFloat32.exit223:                      ; preds = %4136, %4234
  %4245 = load i32, ptr %293, align 4
  store i32 %4245, ptr %306, align 4
  br label %subFloat32Sigs.exit222

subFloat32Sigs.exit222:                           ; preds = %propagateFloat32NaN.exit234, %3703, %3721, %propagateFloat32NaN.exit231, %3841, %propagateFloat32NaN.exit227, %4008, %roundAndPackFloat32.exit223
  %4246 = load i32, ptr %306, align 4
  store i32 %4246, ptr %317, align 4
  br label %float32_add.exit221

float32_add.exit221:                              ; preds = %addFloat32Sigs.exit237, %subFloat32Sigs.exit222
  %4247 = load i32, ptr %317, align 4
  %4248 = bitcast i32 %4247 to float
  store float %4248, ptr %2017, align 4
  store i32 0, ptr %2012, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #3
  br label %4249

4249:                                             ; preds = %15816, %float32_add.exit221
  %4250 = load i32, ptr %2012, align 4
  %4251 = icmp slt i32 %4250, 80
  %4252 = zext i1 %4251 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %4252, i32 15, i32 4) #3
  br i1 %4251, label %4253, label %15819

4253:                                             ; preds = %4249
  %4254 = load i32, ptr %2012, align 4
  store i32 %4254, ptr %353, align 4
  %4255 = load i32, ptr %353, align 4
  %4256 = icmp eq i32 %4255, 0
  br i1 %4256, label %4257, label %4258

4257:                                             ; preds = %4253
  store i32 0, ptr %352, align 4
  br label %int32_to_float32.exit

4258:                                             ; preds = %4253
  %4259 = load i32, ptr %353, align 4
  %4260 = icmp eq i32 %4259, -2147483648
  br i1 %4260, label %4261, label %4269

4261:                                             ; preds = %4258
  store i32 1, ptr %322, align 4
  store i32 158, ptr %323, align 4
  store i32 0, ptr %324, align 4
  %4262 = load i32, ptr %322, align 4
  %4263 = shl i32 %4262, 31
  %4264 = load i32, ptr %323, align 4
  %4265 = shl i32 %4264, 23
  %4266 = add i32 %4263, %4265
  %4267 = load i32, ptr %324, align 4
  %4268 = add i32 %4266, %4267
  store i32 %4268, ptr %352, align 4
  br label %int32_to_float32.exit

4269:                                             ; preds = %4258
  %4270 = load i32, ptr %353, align 4
  %4271 = icmp slt i32 %4270, 0
  %4272 = zext i1 %4271 to i32
  store i32 %4272, ptr %354, align 4
  %4273 = load i32, ptr %354, align 4
  %4274 = load i32, ptr %354, align 4
  %4275 = icmp ne i32 %4274, 0
  br i1 %4275, label %4276, label %4279

4276:                                             ; preds = %4269
  %4277 = load i32, ptr %353, align 4
  %4278 = sub nsw i32 0, %4277
  br label %4281

4279:                                             ; preds = %4269
  %4280 = load i32, ptr %353, align 4
  br label %4281

4281:                                             ; preds = %4279, %4276
  %4282 = phi i32 [ %4278, %4276 ], [ %4280, %4279 ]
  store i32 %4273, ptr %348, align 4
  store i32 156, ptr %349, align 4
  store i32 %4282, ptr %350, align 4
  %4283 = load i32, ptr %350, align 4
  store i32 %4283, ptr %325, align 4
  store i32 0, ptr %326, align 4
  %4284 = load i32, ptr %325, align 4
  %4285 = icmp ult i32 %4284, 65536
  br i1 %4285, label %4286, label %4291

4286:                                             ; preds = %4281
  %4287 = load i32, ptr %326, align 4
  %4288 = add nsw i32 %4287, 16
  store i32 %4288, ptr %326, align 4
  %4289 = load i32, ptr %325, align 4
  %4290 = shl i32 %4289, 16
  store i32 %4290, ptr %325, align 4
  br label %4291

4291:                                             ; preds = %4286, %4281
  %4292 = load i32, ptr %325, align 4
  %4293 = icmp ult i32 %4292, 16777216
  br i1 %4293, label %4294, label %countLeadingZeros32.exit220

4294:                                             ; preds = %4291
  %4295 = load i32, ptr %326, align 4
  %4296 = add nsw i32 %4295, 8
  store i32 %4296, ptr %326, align 4
  %4297 = load i32, ptr %325, align 4
  %4298 = shl i32 %4297, 8
  store i32 %4298, ptr %325, align 4
  br label %countLeadingZeros32.exit220

countLeadingZeros32.exit220:                      ; preds = %4291, %4294
  %4299 = load i32, ptr %325, align 4
  %4300 = lshr i32 %4299, 24
  %4301 = zext i32 %4300 to i64
  %4302 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4301
  %4303 = load i32, ptr %4302, align 4
  %4304 = load i32, ptr %326, align 4
  %4305 = add nsw i32 %4304, %4303
  store i32 %4305, ptr %326, align 4
  %4306 = load i32, ptr %326, align 4
  %4307 = sub nsw i32 %4306, 1
  store i32 %4307, ptr %351, align 4
  %4308 = load i32, ptr %348, align 4
  %4309 = load i32, ptr %349, align 4
  %4310 = load i32, ptr %351, align 4
  %4311 = sub nsw i32 %4309, %4310
  %4312 = load i32, ptr %350, align 4
  %4313 = load i32, ptr %351, align 4
  %4314 = shl i32 %4312, %4313
  store i32 %4308, ptr %340, align 4
  store i32 %4311, ptr %341, align 4
  store i32 %4314, ptr %342, align 4
  %4315 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %4315, ptr %343, align 4
  %4316 = load i32, ptr %343, align 4
  %4317 = icmp eq i32 %4316, 0
  %4318 = zext i1 %4317 to i32
  store i32 %4318, ptr %344, align 4
  store i32 64, ptr %345, align 4
  %4319 = load i32, ptr %344, align 4
  %4320 = icmp ne i32 %4319, 0
  br i1 %4320, label %4340, label %4321

4321:                                             ; preds = %countLeadingZeros32.exit220
  %4322 = load i32, ptr %343, align 4
  %4323 = icmp eq i32 %4322, 1
  br i1 %4323, label %4324, label %4325

4324:                                             ; preds = %4321
  store i32 0, ptr %345, align 4
  br label %4339

4325:                                             ; preds = %4321
  store i32 127, ptr %345, align 4
  %4326 = load i32, ptr %340, align 4
  %4327 = icmp ne i32 %4326, 0
  br i1 %4327, label %4328, label %4333

4328:                                             ; preds = %4325
  %4329 = load i32, ptr %343, align 4
  %4330 = icmp eq i32 %4329, 3
  br i1 %4330, label %4331, label %4332

4331:                                             ; preds = %4328
  store i32 0, ptr %345, align 4
  br label %4332

4332:                                             ; preds = %4331, %4328
  br label %4338

4333:                                             ; preds = %4325
  %4334 = load i32, ptr %343, align 4
  %4335 = icmp eq i32 %4334, 2
  br i1 %4335, label %4336, label %4337

4336:                                             ; preds = %4333
  store i32 0, ptr %345, align 4
  br label %4337

4337:                                             ; preds = %4336, %4333
  br label %4338

4338:                                             ; preds = %4337, %4332
  br label %4339

4339:                                             ; preds = %4338, %4324
  br label %4340

4340:                                             ; preds = %4339, %countLeadingZeros32.exit220
  %4341 = load i32, ptr %342, align 4
  %4342 = and i32 %4341, 127
  store i32 %4342, ptr %346, align 4
  %4343 = load i32, ptr %341, align 4
  %4344 = trunc i32 %4343 to i16
  %4345 = zext i16 %4344 to i32
  %4346 = icmp sle i32 253, %4345
  br i1 %4346, label %4347, label %4433

4347:                                             ; preds = %4340
  %4348 = load i32, ptr %341, align 4
  %4349 = icmp slt i32 253, %4348
  br i1 %4349, label %4358, label %4350

4350:                                             ; preds = %4347
  %4351 = load i32, ptr %341, align 4
  %4352 = icmp eq i32 %4351, 253
  br i1 %4352, label %4353, label %4374

4353:                                             ; preds = %4350
  %4354 = load i32, ptr %342, align 4
  %4355 = load i32, ptr %345, align 4
  %4356 = add i32 %4354, %4355
  %4357 = icmp slt i32 %4356, 0
  br i1 %4357, label %4358, label %4374

4358:                                             ; preds = %4353, %4347
  store i32 5, ptr %327, align 4
  %4359 = load i32, ptr %327, align 4
  %4360 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4361 = or i32 %4360, %4359
  store i32 %4361, ptr @movlite_inline_float_exception_flags, align 4
  %4362 = load i32, ptr %340, align 4
  store i32 %4362, ptr %328, align 4
  store i32 255, ptr %329, align 4
  store i32 0, ptr %330, align 4
  %4363 = load i32, ptr %328, align 4
  %4364 = shl i32 %4363, 31
  %4365 = load i32, ptr %329, align 4
  %4366 = shl i32 %4365, 23
  %4367 = add i32 %4364, %4366
  %4368 = load i32, ptr %330, align 4
  %4369 = add i32 %4367, %4368
  %4370 = load i32, ptr %345, align 4
  %4371 = icmp eq i32 %4370, 0
  %4372 = zext i1 %4371 to i32
  %4373 = sub i32 %4369, %4372
  store i32 %4373, ptr %339, align 4
  br label %roundAndPackFloat32.exit218

4374:                                             ; preds = %4353, %4350
  %4375 = load i32, ptr %341, align 4
  %4376 = icmp slt i32 %4375, 0
  br i1 %4376, label %4377, label %4432

4377:                                             ; preds = %4374
  %4378 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %4379 = icmp eq i32 %4378, 1
  br i1 %4379, label %4388, label %4380

4380:                                             ; preds = %4377
  %4381 = load i32, ptr %341, align 4
  %4382 = icmp slt i32 %4381, -1
  br i1 %4382, label %4388, label %4383

4383:                                             ; preds = %4380
  %4384 = load i32, ptr %342, align 4
  %4385 = load i32, ptr %345, align 4
  %4386 = add i32 %4384, %4385
  %4387 = icmp ult i32 %4386, -2147483648
  br label %4388

4388:                                             ; preds = %4383, %4380, %4377
  %4389 = phi i1 [ true, %4380 ], [ true, %4377 ], [ %4387, %4383 ]
  %4390 = zext i1 %4389 to i32
  store i32 %4390, ptr %347, align 4
  %4391 = load i32, ptr %342, align 4
  %4392 = load i32, ptr %341, align 4
  %4393 = sub nsw i32 0, %4392
  store i32 %4391, ptr %331, align 4
  store i32 %4393, ptr %332, align 4
  store ptr %342, ptr %333, align 8
  %4394 = load i32, ptr %332, align 4
  %4395 = icmp eq i32 %4394, 0
  br i1 %4395, label %4396, label %4398

4396:                                             ; preds = %4388
  %4397 = load i32, ptr %331, align 4
  store i32 %4397, ptr %334, align 4
  br label %shift32RightJamming.exit219

4398:                                             ; preds = %4388
  %4399 = load i32, ptr %332, align 4
  %4400 = icmp slt i32 %4399, 32
  br i1 %4400, label %4401, label %4413

4401:                                             ; preds = %4398
  %4402 = load i32, ptr %331, align 4
  %4403 = load i32, ptr %332, align 4
  %4404 = lshr i32 %4402, %4403
  %4405 = load i32, ptr %331, align 4
  %4406 = load i32, ptr %332, align 4
  %4407 = sub nsw i32 0, %4406
  %4408 = and i32 %4407, 31
  %4409 = shl i32 %4405, %4408
  %4410 = icmp ne i32 %4409, 0
  %4411 = zext i1 %4410 to i32
  %4412 = or i32 %4404, %4411
  store i32 %4412, ptr %334, align 4
  br label %4417

4413:                                             ; preds = %4398
  %4414 = load i32, ptr %331, align 4
  %4415 = icmp ne i32 %4414, 0
  %4416 = zext i1 %4415 to i32
  store i32 %4416, ptr %334, align 4
  br label %4417

4417:                                             ; preds = %4413, %4401
  br label %shift32RightJamming.exit219

shift32RightJamming.exit219:                      ; preds = %4396, %4417
  %4418 = load i32, ptr %334, align 4
  %4419 = load ptr, ptr %333, align 8
  store i32 %4418, ptr %4419, align 4
  store i32 0, ptr %341, align 4
  %4420 = load i32, ptr %342, align 4
  %4421 = and i32 %4420, 127
  store i32 %4421, ptr %346, align 4
  %4422 = load i32, ptr %347, align 4
  %4423 = icmp ne i32 %4422, 0
  br i1 %4423, label %4424, label %4431

4424:                                             ; preds = %shift32RightJamming.exit219
  %4425 = load i32, ptr %346, align 4
  %4426 = icmp ne i32 %4425, 0
  br i1 %4426, label %4427, label %4431

4427:                                             ; preds = %4424
  store i32 2, ptr %335, align 4
  %4428 = load i32, ptr %335, align 4
  %4429 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4430 = or i32 %4429, %4428
  store i32 %4430, ptr @movlite_inline_float_exception_flags, align 4
  br label %4431

4431:                                             ; preds = %4427, %4424, %shift32RightJamming.exit219
  br label %4432

4432:                                             ; preds = %4431, %4374
  br label %4433

4433:                                             ; preds = %4432, %4340
  %4434 = load i32, ptr %346, align 4
  %4435 = icmp ne i32 %4434, 0
  br i1 %4435, label %4436, label %4439

4436:                                             ; preds = %4433
  %4437 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4438 = or i32 %4437, 1
  store i32 %4438, ptr @movlite_inline_float_exception_flags, align 4
  br label %4439

4439:                                             ; preds = %4436, %4433
  %4440 = load i32, ptr %342, align 4
  %4441 = load i32, ptr %345, align 4
  %4442 = add i32 %4440, %4441
  %4443 = lshr i32 %4442, 7
  store i32 %4443, ptr %342, align 4
  %4444 = load i32, ptr %346, align 4
  %4445 = xor i32 %4444, 64
  %4446 = icmp eq i32 %4445, 0
  %4447 = zext i1 %4446 to i32
  %4448 = load i32, ptr %344, align 4
  %4449 = and i32 %4447, %4448
  %4450 = xor i32 %4449, -1
  %4451 = load i32, ptr %342, align 4
  %4452 = and i32 %4451, %4450
  store i32 %4452, ptr %342, align 4
  %4453 = load i32, ptr %342, align 4
  %4454 = icmp eq i32 %4453, 0
  br i1 %4454, label %4455, label %4456

4455:                                             ; preds = %4439
  store i32 0, ptr %341, align 4
  br label %4456

4456:                                             ; preds = %4455, %4439
  %4457 = load i32, ptr %340, align 4
  %4458 = load i32, ptr %341, align 4
  %4459 = load i32, ptr %342, align 4
  store i32 %4457, ptr %336, align 4
  store i32 %4458, ptr %337, align 4
  store i32 %4459, ptr %338, align 4
  %4460 = load i32, ptr %336, align 4
  %4461 = shl i32 %4460, 31
  %4462 = load i32, ptr %337, align 4
  %4463 = shl i32 %4462, 23
  %4464 = add i32 %4461, %4463
  %4465 = load i32, ptr %338, align 4
  %4466 = add i32 %4464, %4465
  store i32 %4466, ptr %339, align 4
  br label %roundAndPackFloat32.exit218

roundAndPackFloat32.exit218:                      ; preds = %4358, %4456
  %4467 = load i32, ptr %339, align 4
  store i32 %4467, ptr %352, align 4
  br label %int32_to_float32.exit

int32_to_float32.exit:                            ; preds = %4257, %4261, %roundAndPackFloat32.exit218
  %4468 = load i32, ptr %352, align 4
  %4469 = bitcast i32 %4468 to float
  %4470 = load float, ptr %2022, align 4
  %4471 = bitcast float %4469 to i32
  %4472 = bitcast float %4470 to i32
  store i32 %4471, ptr %445, align 4
  store i32 %4472, ptr %446, align 4
  %4473 = load i32, ptr %445, align 4
  store i32 %4473, ptr %355, align 4
  %4474 = load i32, ptr %355, align 4
  %4475 = and i32 %4474, 8388607
  store i32 %4475, ptr %453, align 4
  %4476 = load i32, ptr %445, align 4
  store i32 %4476, ptr %356, align 4
  %4477 = load i32, ptr %356, align 4
  %4478 = lshr i32 %4477, 23
  %4479 = and i32 %4478, 255
  store i32 %4479, ptr %450, align 4
  %4480 = load i32, ptr %445, align 4
  store i32 %4480, ptr %357, align 4
  %4481 = load i32, ptr %357, align 4
  %4482 = lshr i32 %4481, 31
  store i32 %4482, ptr %447, align 4
  %4483 = load i32, ptr %446, align 4
  store i32 %4483, ptr %358, align 4
  %4484 = load i32, ptr %358, align 4
  %4485 = and i32 %4484, 8388607
  store i32 %4485, ptr %454, align 4
  %4486 = load i32, ptr %446, align 4
  store i32 %4486, ptr %359, align 4
  %4487 = load i32, ptr %359, align 4
  %4488 = lshr i32 %4487, 23
  %4489 = and i32 %4488, 255
  store i32 %4489, ptr %451, align 4
  %4490 = load i32, ptr %446, align 4
  store i32 %4490, ptr %360, align 4
  %4491 = load i32, ptr %360, align 4
  %4492 = lshr i32 %4491, 31
  store i32 %4492, ptr %448, align 4
  %4493 = load i32, ptr %447, align 4
  %4494 = load i32, ptr %448, align 4
  %4495 = xor i32 %4493, %4494
  store i32 %4495, ptr %449, align 4
  %4496 = load i32, ptr %450, align 4
  %4497 = icmp eq i32 %4496, 255
  br i1 %4497, label %4498, label %4631

4498:                                             ; preds = %int32_to_float32.exit
  %4499 = load i32, ptr %453, align 4
  %4500 = icmp ne i32 %4499, 0
  br i1 %4500, label %4507, label %4501

4501:                                             ; preds = %4498
  %4502 = load i32, ptr %451, align 4
  %4503 = icmp eq i32 %4502, 255
  br i1 %4503, label %4504, label %4613

4504:                                             ; preds = %4501
  %4505 = load i32, ptr %454, align 4
  %4506 = icmp ne i32 %4505, 0
  br i1 %4506, label %4507, label %4613

4507:                                             ; preds = %4504, %4498
  %4508 = load i32, ptr %445, align 4
  %4509 = load i32, ptr %446, align 4
  store i32 %4508, ptr %367, align 4
  store i32 %4509, ptr %368, align 4
  %4510 = load i32, ptr %367, align 4
  store i32 %4510, ptr %361, align 4
  %4511 = load i32, ptr %361, align 4
  %4512 = shl i32 %4511, 1
  %4513 = icmp ult i32 -16777216, %4512
  %4514 = zext i1 %4513 to i32
  store i32 %4514, ptr %369, align 4
  %4515 = load i32, ptr %367, align 4
  store i32 %4515, ptr %362, align 4
  %4516 = load i32, ptr %362, align 4
  %4517 = lshr i32 %4516, 22
  %4518 = and i32 %4517, 511
  %4519 = icmp eq i32 %4518, 510
  br i1 %4519, label %4520, label %float32_is_signaling_nan.exit217

4520:                                             ; preds = %4507
  %4521 = load i32, ptr %362, align 4
  %4522 = and i32 %4521, 4194303
  %4523 = icmp ne i32 %4522, 0
  br label %float32_is_signaling_nan.exit217

float32_is_signaling_nan.exit217:                 ; preds = %4507, %4520
  %4524 = phi i1 [ false, %4507 ], [ %4523, %4520 ]
  %4525 = zext i1 %4524 to i32
  store i32 %4525, ptr %370, align 4
  %4526 = load i32, ptr %368, align 4
  store i32 %4526, ptr %363, align 4
  %4527 = load i32, ptr %363, align 4
  %4528 = shl i32 %4527, 1
  %4529 = icmp ult i32 -16777216, %4528
  %4530 = zext i1 %4529 to i32
  store i32 %4530, ptr %371, align 4
  %4531 = load i32, ptr %368, align 4
  store i32 %4531, ptr %364, align 4
  %4532 = load i32, ptr %364, align 4
  %4533 = lshr i32 %4532, 22
  %4534 = and i32 %4533, 511
  %4535 = icmp eq i32 %4534, 510
  br i1 %4535, label %4536, label %float32_is_signaling_nan.exit216

4536:                                             ; preds = %float32_is_signaling_nan.exit217
  %4537 = load i32, ptr %364, align 4
  %4538 = and i32 %4537, 4194303
  %4539 = icmp ne i32 %4538, 0
  br label %float32_is_signaling_nan.exit216

float32_is_signaling_nan.exit216:                 ; preds = %float32_is_signaling_nan.exit217, %4536
  %4540 = phi i1 [ false, %float32_is_signaling_nan.exit217 ], [ %4539, %4536 ]
  %4541 = zext i1 %4540 to i32
  store i32 %4541, ptr %372, align 4
  %4542 = load i32, ptr %367, align 4
  %4543 = or i32 %4542, 4194304
  store i32 %4543, ptr %367, align 4
  %4544 = load i32, ptr %368, align 4
  %4545 = or i32 %4544, 4194304
  store i32 %4545, ptr %368, align 4
  %4546 = load i32, ptr %370, align 4
  %4547 = load i32, ptr %372, align 4
  %4548 = or i32 %4546, %4547
  %4549 = icmp ne i32 %4548, 0
  br i1 %4549, label %4550, label %4554

4550:                                             ; preds = %float32_is_signaling_nan.exit216
  store i32 16, ptr %365, align 4
  %4551 = load i32, ptr %365, align 4
  %4552 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4553 = or i32 %4552, %4551
  store i32 %4553, ptr @movlite_inline_float_exception_flags, align 4
  br label %4554

4554:                                             ; preds = %4550, %float32_is_signaling_nan.exit216
  %4555 = load i32, ptr %370, align 4
  %4556 = icmp ne i32 %4555, 0
  br i1 %4556, label %4557, label %4570

4557:                                             ; preds = %4554
  %4558 = load i32, ptr %372, align 4
  %4559 = icmp ne i32 %4558, 0
  br i1 %4559, label %4560, label %4561

4560:                                             ; preds = %4557
  br label %4584

4561:                                             ; preds = %4557
  %4562 = load i32, ptr %371, align 4
  %4563 = icmp ne i32 %4562, 0
  br i1 %4563, label %4564, label %4566

4564:                                             ; preds = %4561
  %4565 = load i32, ptr %368, align 4
  br label %4568

4566:                                             ; preds = %4561
  %4567 = load i32, ptr %367, align 4
  br label %4568

4568:                                             ; preds = %4566, %4564
  %4569 = phi i32 [ %4565, %4564 ], [ %4567, %4566 ]
  store i32 %4569, ptr %366, align 4
  br label %propagateFloat32NaN.exit215

4570:                                             ; preds = %4554
  %4571 = load i32, ptr %369, align 4
  %4572 = icmp ne i32 %4571, 0
  br i1 %4572, label %4573, label %4610

4573:                                             ; preds = %4570
  %4574 = load i32, ptr %372, align 4
  %4575 = load i32, ptr %371, align 4
  %4576 = icmp ne i32 %4575, 0
  %4577 = xor i1 %4576, true
  %4578 = zext i1 %4577 to i32
  %4579 = or i32 %4574, %4578
  %4580 = icmp ne i32 %4579, 0
  br i1 %4580, label %4581, label %4583

4581:                                             ; preds = %4573
  %4582 = load i32, ptr %367, align 4
  store i32 %4582, ptr %366, align 4
  br label %propagateFloat32NaN.exit215

4583:                                             ; preds = %4573
  br label %4584

4584:                                             ; preds = %4583, %4560
  %4585 = load i32, ptr %367, align 4
  %4586 = shl i32 %4585, 1
  %4587 = load i32, ptr %368, align 4
  %4588 = shl i32 %4587, 1
  %4589 = icmp ult i32 %4586, %4588
  br i1 %4589, label %4590, label %4592

4590:                                             ; preds = %4584
  %4591 = load i32, ptr %368, align 4
  store i32 %4591, ptr %366, align 4
  br label %propagateFloat32NaN.exit215

4592:                                             ; preds = %4584
  %4593 = load i32, ptr %368, align 4
  %4594 = shl i32 %4593, 1
  %4595 = load i32, ptr %367, align 4
  %4596 = shl i32 %4595, 1
  %4597 = icmp ult i32 %4594, %4596
  br i1 %4597, label %4598, label %4600

4598:                                             ; preds = %4592
  %4599 = load i32, ptr %367, align 4
  store i32 %4599, ptr %366, align 4
  br label %propagateFloat32NaN.exit215

4600:                                             ; preds = %4592
  %4601 = load i32, ptr %367, align 4
  %4602 = load i32, ptr %368, align 4
  %4603 = icmp ult i32 %4601, %4602
  br i1 %4603, label %4604, label %4606

4604:                                             ; preds = %4600
  %4605 = load i32, ptr %367, align 4
  br label %4608

4606:                                             ; preds = %4600
  %4607 = load i32, ptr %368, align 4
  br label %4608

4608:                                             ; preds = %4606, %4604
  %4609 = phi i32 [ %4605, %4604 ], [ %4607, %4606 ]
  store i32 %4609, ptr %366, align 4
  br label %propagateFloat32NaN.exit215

4610:                                             ; preds = %4570
  %4611 = load i32, ptr %368, align 4
  store i32 %4611, ptr %366, align 4
  br label %propagateFloat32NaN.exit215

propagateFloat32NaN.exit215:                      ; preds = %4568, %4581, %4590, %4598, %4608, %4610
  %4612 = load i32, ptr %366, align 4
  store i32 %4612, ptr %444, align 4
  br label %float32_mul.exit207

4613:                                             ; preds = %4504, %4501
  %4614 = load i32, ptr %451, align 4
  %4615 = load i32, ptr %454, align 4
  %4616 = or i32 %4614, %4615
  %4617 = icmp eq i32 %4616, 0
  br i1 %4617, label %4618, label %4622

4618:                                             ; preds = %4613
  store i32 16, ptr %373, align 4
  %4619 = load i32, ptr %373, align 4
  %4620 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4621 = or i32 %4620, %4619
  store i32 %4621, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %444, align 4
  br label %float32_mul.exit207

4622:                                             ; preds = %4613
  %4623 = load i32, ptr %449, align 4
  store i32 %4623, ptr %374, align 4
  store i32 255, ptr %375, align 4
  store i32 0, ptr %376, align 4
  %4624 = load i32, ptr %374, align 4
  %4625 = shl i32 %4624, 31
  %4626 = load i32, ptr %375, align 4
  %4627 = shl i32 %4626, 23
  %4628 = add i32 %4625, %4627
  %4629 = load i32, ptr %376, align 4
  %4630 = add i32 %4628, %4629
  store i32 %4630, ptr %444, align 4
  br label %float32_mul.exit207

4631:                                             ; preds = %int32_to_float32.exit
  %4632 = load i32, ptr %451, align 4
  %4633 = icmp eq i32 %4632, 255
  br i1 %4633, label %4634, label %4761

4634:                                             ; preds = %4631
  %4635 = load i32, ptr %454, align 4
  %4636 = icmp ne i32 %4635, 0
  br i1 %4636, label %4637, label %4743

4637:                                             ; preds = %4634
  %4638 = load i32, ptr %445, align 4
  %4639 = load i32, ptr %446, align 4
  store i32 %4638, ptr %383, align 4
  store i32 %4639, ptr %384, align 4
  %4640 = load i32, ptr %383, align 4
  store i32 %4640, ptr %377, align 4
  %4641 = load i32, ptr %377, align 4
  %4642 = shl i32 %4641, 1
  %4643 = icmp ult i32 -16777216, %4642
  %4644 = zext i1 %4643 to i32
  store i32 %4644, ptr %385, align 4
  %4645 = load i32, ptr %383, align 4
  store i32 %4645, ptr %378, align 4
  %4646 = load i32, ptr %378, align 4
  %4647 = lshr i32 %4646, 22
  %4648 = and i32 %4647, 511
  %4649 = icmp eq i32 %4648, 510
  br i1 %4649, label %4650, label %float32_is_signaling_nan.exit214

4650:                                             ; preds = %4637
  %4651 = load i32, ptr %378, align 4
  %4652 = and i32 %4651, 4194303
  %4653 = icmp ne i32 %4652, 0
  br label %float32_is_signaling_nan.exit214

float32_is_signaling_nan.exit214:                 ; preds = %4637, %4650
  %4654 = phi i1 [ false, %4637 ], [ %4653, %4650 ]
  %4655 = zext i1 %4654 to i32
  store i32 %4655, ptr %386, align 4
  %4656 = load i32, ptr %384, align 4
  store i32 %4656, ptr %379, align 4
  %4657 = load i32, ptr %379, align 4
  %4658 = shl i32 %4657, 1
  %4659 = icmp ult i32 -16777216, %4658
  %4660 = zext i1 %4659 to i32
  store i32 %4660, ptr %387, align 4
  %4661 = load i32, ptr %384, align 4
  store i32 %4661, ptr %380, align 4
  %4662 = load i32, ptr %380, align 4
  %4663 = lshr i32 %4662, 22
  %4664 = and i32 %4663, 511
  %4665 = icmp eq i32 %4664, 510
  br i1 %4665, label %4666, label %float32_is_signaling_nan.exit213

4666:                                             ; preds = %float32_is_signaling_nan.exit214
  %4667 = load i32, ptr %380, align 4
  %4668 = and i32 %4667, 4194303
  %4669 = icmp ne i32 %4668, 0
  br label %float32_is_signaling_nan.exit213

float32_is_signaling_nan.exit213:                 ; preds = %float32_is_signaling_nan.exit214, %4666
  %4670 = phi i1 [ false, %float32_is_signaling_nan.exit214 ], [ %4669, %4666 ]
  %4671 = zext i1 %4670 to i32
  store i32 %4671, ptr %388, align 4
  %4672 = load i32, ptr %383, align 4
  %4673 = or i32 %4672, 4194304
  store i32 %4673, ptr %383, align 4
  %4674 = load i32, ptr %384, align 4
  %4675 = or i32 %4674, 4194304
  store i32 %4675, ptr %384, align 4
  %4676 = load i32, ptr %386, align 4
  %4677 = load i32, ptr %388, align 4
  %4678 = or i32 %4676, %4677
  %4679 = icmp ne i32 %4678, 0
  br i1 %4679, label %4680, label %4684

4680:                                             ; preds = %float32_is_signaling_nan.exit213
  store i32 16, ptr %381, align 4
  %4681 = load i32, ptr %381, align 4
  %4682 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4683 = or i32 %4682, %4681
  store i32 %4683, ptr @movlite_inline_float_exception_flags, align 4
  br label %4684

4684:                                             ; preds = %4680, %float32_is_signaling_nan.exit213
  %4685 = load i32, ptr %386, align 4
  %4686 = icmp ne i32 %4685, 0
  br i1 %4686, label %4687, label %4700

4687:                                             ; preds = %4684
  %4688 = load i32, ptr %388, align 4
  %4689 = icmp ne i32 %4688, 0
  br i1 %4689, label %4690, label %4691

4690:                                             ; preds = %4687
  br label %4714

4691:                                             ; preds = %4687
  %4692 = load i32, ptr %387, align 4
  %4693 = icmp ne i32 %4692, 0
  br i1 %4693, label %4694, label %4696

4694:                                             ; preds = %4691
  %4695 = load i32, ptr %384, align 4
  br label %4698

4696:                                             ; preds = %4691
  %4697 = load i32, ptr %383, align 4
  br label %4698

4698:                                             ; preds = %4696, %4694
  %4699 = phi i32 [ %4695, %4694 ], [ %4697, %4696 ]
  store i32 %4699, ptr %382, align 4
  br label %propagateFloat32NaN.exit212

4700:                                             ; preds = %4684
  %4701 = load i32, ptr %385, align 4
  %4702 = icmp ne i32 %4701, 0
  br i1 %4702, label %4703, label %4740

4703:                                             ; preds = %4700
  %4704 = load i32, ptr %388, align 4
  %4705 = load i32, ptr %387, align 4
  %4706 = icmp ne i32 %4705, 0
  %4707 = xor i1 %4706, true
  %4708 = zext i1 %4707 to i32
  %4709 = or i32 %4704, %4708
  %4710 = icmp ne i32 %4709, 0
  br i1 %4710, label %4711, label %4713

4711:                                             ; preds = %4703
  %4712 = load i32, ptr %383, align 4
  store i32 %4712, ptr %382, align 4
  br label %propagateFloat32NaN.exit212

4713:                                             ; preds = %4703
  br label %4714

4714:                                             ; preds = %4713, %4690
  %4715 = load i32, ptr %383, align 4
  %4716 = shl i32 %4715, 1
  %4717 = load i32, ptr %384, align 4
  %4718 = shl i32 %4717, 1
  %4719 = icmp ult i32 %4716, %4718
  br i1 %4719, label %4720, label %4722

4720:                                             ; preds = %4714
  %4721 = load i32, ptr %384, align 4
  store i32 %4721, ptr %382, align 4
  br label %propagateFloat32NaN.exit212

4722:                                             ; preds = %4714
  %4723 = load i32, ptr %384, align 4
  %4724 = shl i32 %4723, 1
  %4725 = load i32, ptr %383, align 4
  %4726 = shl i32 %4725, 1
  %4727 = icmp ult i32 %4724, %4726
  br i1 %4727, label %4728, label %4730

4728:                                             ; preds = %4722
  %4729 = load i32, ptr %383, align 4
  store i32 %4729, ptr %382, align 4
  br label %propagateFloat32NaN.exit212

4730:                                             ; preds = %4722
  %4731 = load i32, ptr %383, align 4
  %4732 = load i32, ptr %384, align 4
  %4733 = icmp ult i32 %4731, %4732
  br i1 %4733, label %4734, label %4736

4734:                                             ; preds = %4730
  %4735 = load i32, ptr %383, align 4
  br label %4738

4736:                                             ; preds = %4730
  %4737 = load i32, ptr %384, align 4
  br label %4738

4738:                                             ; preds = %4736, %4734
  %4739 = phi i32 [ %4735, %4734 ], [ %4737, %4736 ]
  store i32 %4739, ptr %382, align 4
  br label %propagateFloat32NaN.exit212

4740:                                             ; preds = %4700
  %4741 = load i32, ptr %384, align 4
  store i32 %4741, ptr %382, align 4
  br label %propagateFloat32NaN.exit212

propagateFloat32NaN.exit212:                      ; preds = %4698, %4711, %4720, %4728, %4738, %4740
  %4742 = load i32, ptr %382, align 4
  store i32 %4742, ptr %444, align 4
  br label %float32_mul.exit207

4743:                                             ; preds = %4634
  %4744 = load i32, ptr %450, align 4
  %4745 = load i32, ptr %453, align 4
  %4746 = or i32 %4744, %4745
  %4747 = icmp eq i32 %4746, 0
  br i1 %4747, label %4748, label %4752

4748:                                             ; preds = %4743
  store i32 16, ptr %389, align 4
  %4749 = load i32, ptr %389, align 4
  %4750 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4751 = or i32 %4750, %4749
  store i32 %4751, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %444, align 4
  br label %float32_mul.exit207

4752:                                             ; preds = %4743
  %4753 = load i32, ptr %449, align 4
  store i32 %4753, ptr %390, align 4
  store i32 255, ptr %391, align 4
  store i32 0, ptr %392, align 4
  %4754 = load i32, ptr %390, align 4
  %4755 = shl i32 %4754, 31
  %4756 = load i32, ptr %391, align 4
  %4757 = shl i32 %4756, 23
  %4758 = add i32 %4755, %4757
  %4759 = load i32, ptr %392, align 4
  %4760 = add i32 %4758, %4759
  store i32 %4760, ptr %444, align 4
  br label %float32_mul.exit207

4761:                                             ; preds = %4631
  %4762 = load i32, ptr %450, align 4
  %4763 = icmp eq i32 %4762, 0
  br i1 %4763, label %4764, label %4810

4764:                                             ; preds = %4761
  %4765 = load i32, ptr %453, align 4
  %4766 = icmp eq i32 %4765, 0
  br i1 %4766, label %4767, label %4776

4767:                                             ; preds = %4764
  %4768 = load i32, ptr %449, align 4
  store i32 %4768, ptr %393, align 4
  store i32 0, ptr %394, align 4
  store i32 0, ptr %395, align 4
  %4769 = load i32, ptr %393, align 4
  %4770 = shl i32 %4769, 31
  %4771 = load i32, ptr %394, align 4
  %4772 = shl i32 %4771, 23
  %4773 = add i32 %4770, %4772
  %4774 = load i32, ptr %395, align 4
  %4775 = add i32 %4773, %4774
  store i32 %4775, ptr %444, align 4
  br label %float32_mul.exit207

4776:                                             ; preds = %4764
  %4777 = load i32, ptr %453, align 4
  store i32 %4777, ptr %398, align 4
  store ptr %450, ptr %399, align 8
  store ptr %453, ptr %400, align 8
  %4778 = load i32, ptr %398, align 4
  store i32 %4778, ptr %396, align 4
  store i32 0, ptr %397, align 4
  %4779 = load i32, ptr %396, align 4
  %4780 = icmp ult i32 %4779, 65536
  br i1 %4780, label %4781, label %4786

4781:                                             ; preds = %4776
  %4782 = load i32, ptr %397, align 4
  %4783 = add nsw i32 %4782, 16
  store i32 %4783, ptr %397, align 4
  %4784 = load i32, ptr %396, align 4
  %4785 = shl i32 %4784, 16
  store i32 %4785, ptr %396, align 4
  br label %4786

4786:                                             ; preds = %4781, %4776
  %4787 = load i32, ptr %396, align 4
  %4788 = icmp ult i32 %4787, 16777216
  br i1 %4788, label %4789, label %countLeadingZeros32.exit211

4789:                                             ; preds = %4786
  %4790 = load i32, ptr %397, align 4
  %4791 = add nsw i32 %4790, 8
  store i32 %4791, ptr %397, align 4
  %4792 = load i32, ptr %396, align 4
  %4793 = shl i32 %4792, 8
  store i32 %4793, ptr %396, align 4
  br label %countLeadingZeros32.exit211

countLeadingZeros32.exit211:                      ; preds = %4786, %4789
  %4794 = load i32, ptr %396, align 4
  %4795 = lshr i32 %4794, 24
  %4796 = zext i32 %4795 to i64
  %4797 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4796
  %4798 = load i32, ptr %4797, align 4
  %4799 = load i32, ptr %397, align 4
  %4800 = add nsw i32 %4799, %4798
  store i32 %4800, ptr %397, align 4
  %4801 = load i32, ptr %397, align 4
  %4802 = sub nsw i32 %4801, 8
  store i32 %4802, ptr %401, align 4
  %4803 = load i32, ptr %398, align 4
  %4804 = load i32, ptr %401, align 4
  %4805 = shl i32 %4803, %4804
  %4806 = load ptr, ptr %400, align 8
  store i32 %4805, ptr %4806, align 4
  %4807 = load i32, ptr %401, align 4
  %4808 = sub nsw i32 1, %4807
  %4809 = load ptr, ptr %399, align 8
  store i32 %4808, ptr %4809, align 4
  br label %4810

4810:                                             ; preds = %countLeadingZeros32.exit211, %4761
  %4811 = load i32, ptr %451, align 4
  %4812 = icmp eq i32 %4811, 0
  br i1 %4812, label %4813, label %4859

4813:                                             ; preds = %4810
  %4814 = load i32, ptr %454, align 4
  %4815 = icmp eq i32 %4814, 0
  br i1 %4815, label %4816, label %4825

4816:                                             ; preds = %4813
  %4817 = load i32, ptr %449, align 4
  store i32 %4817, ptr %402, align 4
  store i32 0, ptr %403, align 4
  store i32 0, ptr %404, align 4
  %4818 = load i32, ptr %402, align 4
  %4819 = shl i32 %4818, 31
  %4820 = load i32, ptr %403, align 4
  %4821 = shl i32 %4820, 23
  %4822 = add i32 %4819, %4821
  %4823 = load i32, ptr %404, align 4
  %4824 = add i32 %4822, %4823
  store i32 %4824, ptr %444, align 4
  br label %float32_mul.exit207

4825:                                             ; preds = %4813
  %4826 = load i32, ptr %454, align 4
  store i32 %4826, ptr %407, align 4
  store ptr %451, ptr %408, align 8
  store ptr %454, ptr %409, align 8
  %4827 = load i32, ptr %407, align 4
  store i32 %4827, ptr %405, align 4
  store i32 0, ptr %406, align 4
  %4828 = load i32, ptr %405, align 4
  %4829 = icmp ult i32 %4828, 65536
  br i1 %4829, label %4830, label %4835

4830:                                             ; preds = %4825
  %4831 = load i32, ptr %406, align 4
  %4832 = add nsw i32 %4831, 16
  store i32 %4832, ptr %406, align 4
  %4833 = load i32, ptr %405, align 4
  %4834 = shl i32 %4833, 16
  store i32 %4834, ptr %405, align 4
  br label %4835

4835:                                             ; preds = %4830, %4825
  %4836 = load i32, ptr %405, align 4
  %4837 = icmp ult i32 %4836, 16777216
  br i1 %4837, label %4838, label %countLeadingZeros32.exit210

4838:                                             ; preds = %4835
  %4839 = load i32, ptr %406, align 4
  %4840 = add nsw i32 %4839, 8
  store i32 %4840, ptr %406, align 4
  %4841 = load i32, ptr %405, align 4
  %4842 = shl i32 %4841, 8
  store i32 %4842, ptr %405, align 4
  br label %countLeadingZeros32.exit210

countLeadingZeros32.exit210:                      ; preds = %4835, %4838
  %4843 = load i32, ptr %405, align 4
  %4844 = lshr i32 %4843, 24
  %4845 = zext i32 %4844 to i64
  %4846 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %4845
  %4847 = load i32, ptr %4846, align 4
  %4848 = load i32, ptr %406, align 4
  %4849 = add nsw i32 %4848, %4847
  store i32 %4849, ptr %406, align 4
  %4850 = load i32, ptr %406, align 4
  %4851 = sub nsw i32 %4850, 8
  store i32 %4851, ptr %410, align 4
  %4852 = load i32, ptr %407, align 4
  %4853 = load i32, ptr %410, align 4
  %4854 = shl i32 %4852, %4853
  %4855 = load ptr, ptr %409, align 8
  store i32 %4854, ptr %4855, align 4
  %4856 = load i32, ptr %410, align 4
  %4857 = sub nsw i32 1, %4856
  %4858 = load ptr, ptr %408, align 8
  store i32 %4857, ptr %4858, align 4
  br label %4859

4859:                                             ; preds = %countLeadingZeros32.exit210, %4810
  %4860 = load i32, ptr %450, align 4
  %4861 = load i32, ptr %451, align 4
  %4862 = add nsw i32 %4860, %4861
  %4863 = sub nsw i32 %4862, 127
  store i32 %4863, ptr %452, align 4
  %4864 = load i32, ptr %453, align 4
  %4865 = or i32 %4864, 8388608
  %4866 = shl i32 %4865, 7
  store i32 %4866, ptr %453, align 4
  %4867 = load i32, ptr %454, align 4
  %4868 = or i32 %4867, 8388608
  %4869 = shl i32 %4868, 8
  store i32 %4869, ptr %454, align 4
  %4870 = load i32, ptr %453, align 4
  %4871 = load i32, ptr %454, align 4
  store i32 %4870, ptr %411, align 4
  store i32 %4871, ptr %412, align 4
  store ptr %455, ptr %413, align 8
  store ptr %456, ptr %414, align 8
  %4872 = load i32, ptr %411, align 4
  %4873 = trunc i32 %4872 to i16
  store i16 %4873, ptr %416, align 2
  %4874 = load i32, ptr %411, align 4
  %4875 = lshr i32 %4874, 16
  %4876 = trunc i32 %4875 to i16
  store i16 %4876, ptr %415, align 2
  %4877 = load i32, ptr %412, align 4
  %4878 = trunc i32 %4877 to i16
  store i16 %4878, ptr %418, align 2
  %4879 = load i32, ptr %412, align 4
  %4880 = lshr i32 %4879, 16
  %4881 = trunc i32 %4880 to i16
  store i16 %4881, ptr %417, align 2
  %4882 = load i16, ptr %416, align 2
  %4883 = zext i16 %4882 to i32
  %4884 = load i16, ptr %418, align 2
  %4885 = zext i16 %4884 to i32
  %4886 = mul i32 %4883, %4885
  store i32 %4886, ptr %422, align 4
  %4887 = load i16, ptr %416, align 2
  %4888 = zext i16 %4887 to i32
  %4889 = load i16, ptr %417, align 2
  %4890 = zext i16 %4889 to i32
  %4891 = mul i32 %4888, %4890
  store i32 %4891, ptr %420, align 4
  %4892 = load i16, ptr %415, align 2
  %4893 = zext i16 %4892 to i32
  %4894 = load i16, ptr %418, align 2
  %4895 = zext i16 %4894 to i32
  %4896 = mul i32 %4893, %4895
  store i32 %4896, ptr %421, align 4
  %4897 = load i16, ptr %415, align 2
  %4898 = zext i16 %4897 to i32
  %4899 = load i16, ptr %417, align 2
  %4900 = zext i16 %4899 to i32
  %4901 = mul i32 %4898, %4900
  store i32 %4901, ptr %419, align 4
  %4902 = load i32, ptr %421, align 4
  %4903 = load i32, ptr %420, align 4
  %4904 = add i32 %4903, %4902
  store i32 %4904, ptr %420, align 4
  %4905 = load i32, ptr %420, align 4
  %4906 = load i32, ptr %421, align 4
  %4907 = icmp ult i32 %4905, %4906
  %4908 = zext i1 %4907 to i32
  %4909 = shl i32 %4908, 16
  %4910 = load i32, ptr %420, align 4
  %4911 = lshr i32 %4910, 16
  %4912 = add i32 %4909, %4911
  %4913 = load i32, ptr %419, align 4
  %4914 = add i32 %4913, %4912
  store i32 %4914, ptr %419, align 4
  %4915 = load i32, ptr %420, align 4
  %4916 = shl i32 %4915, 16
  store i32 %4916, ptr %420, align 4
  %4917 = load i32, ptr %420, align 4
  %4918 = load i32, ptr %422, align 4
  %4919 = add i32 %4918, %4917
  store i32 %4919, ptr %422, align 4
  %4920 = load i32, ptr %422, align 4
  %4921 = load i32, ptr %420, align 4
  %4922 = icmp ult i32 %4920, %4921
  %4923 = zext i1 %4922 to i32
  %4924 = load i32, ptr %419, align 4
  %4925 = add i32 %4924, %4923
  store i32 %4925, ptr %419, align 4
  %4926 = load i32, ptr %422, align 4
  %4927 = load ptr, ptr %414, align 8
  store i32 %4926, ptr %4927, align 4
  %4928 = load i32, ptr %419, align 4
  %4929 = load ptr, ptr %413, align 8
  store i32 %4928, ptr %4929, align 4
  %4930 = load i32, ptr %456, align 4
  %4931 = icmp ne i32 %4930, 0
  %4932 = zext i1 %4931 to i32
  %4933 = load i32, ptr %455, align 4
  %4934 = or i32 %4933, %4932
  store i32 %4934, ptr %455, align 4
  %4935 = load i32, ptr %455, align 4
  %4936 = shl i32 %4935, 1
  %4937 = icmp sle i32 0, %4936
  br i1 %4937, label %4938, label %4943

4938:                                             ; preds = %4859
  %4939 = load i32, ptr %455, align 4
  %4940 = shl i32 %4939, 1
  store i32 %4940, ptr %455, align 4
  %4941 = load i32, ptr %452, align 4
  %4942 = add nsw i32 %4941, -1
  store i32 %4942, ptr %452, align 4
  br label %4943

4943:                                             ; preds = %4938, %4859
  %4944 = load i32, ptr %449, align 4
  %4945 = load i32, ptr %452, align 4
  %4946 = load i32, ptr %455, align 4
  store i32 %4944, ptr %436, align 4
  store i32 %4945, ptr %437, align 4
  store i32 %4946, ptr %438, align 4
  %4947 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %4947, ptr %439, align 4
  %4948 = load i32, ptr %439, align 4
  %4949 = icmp eq i32 %4948, 0
  %4950 = zext i1 %4949 to i32
  store i32 %4950, ptr %440, align 4
  store i32 64, ptr %441, align 4
  %4951 = load i32, ptr %440, align 4
  %4952 = icmp ne i32 %4951, 0
  br i1 %4952, label %4972, label %4953

4953:                                             ; preds = %4943
  %4954 = load i32, ptr %439, align 4
  %4955 = icmp eq i32 %4954, 1
  br i1 %4955, label %4956, label %4957

4956:                                             ; preds = %4953
  store i32 0, ptr %441, align 4
  br label %4971

4957:                                             ; preds = %4953
  store i32 127, ptr %441, align 4
  %4958 = load i32, ptr %436, align 4
  %4959 = icmp ne i32 %4958, 0
  br i1 %4959, label %4960, label %4965

4960:                                             ; preds = %4957
  %4961 = load i32, ptr %439, align 4
  %4962 = icmp eq i32 %4961, 3
  br i1 %4962, label %4963, label %4964

4963:                                             ; preds = %4960
  store i32 0, ptr %441, align 4
  br label %4964

4964:                                             ; preds = %4963, %4960
  br label %4970

4965:                                             ; preds = %4957
  %4966 = load i32, ptr %439, align 4
  %4967 = icmp eq i32 %4966, 2
  br i1 %4967, label %4968, label %4969

4968:                                             ; preds = %4965
  store i32 0, ptr %441, align 4
  br label %4969

4969:                                             ; preds = %4968, %4965
  br label %4970

4970:                                             ; preds = %4969, %4964
  br label %4971

4971:                                             ; preds = %4970, %4956
  br label %4972

4972:                                             ; preds = %4971, %4943
  %4973 = load i32, ptr %438, align 4
  %4974 = and i32 %4973, 127
  store i32 %4974, ptr %442, align 4
  %4975 = load i32, ptr %437, align 4
  %4976 = trunc i32 %4975 to i16
  %4977 = zext i16 %4976 to i32
  %4978 = icmp sle i32 253, %4977
  br i1 %4978, label %4979, label %5065

4979:                                             ; preds = %4972
  %4980 = load i32, ptr %437, align 4
  %4981 = icmp slt i32 253, %4980
  br i1 %4981, label %4990, label %4982

4982:                                             ; preds = %4979
  %4983 = load i32, ptr %437, align 4
  %4984 = icmp eq i32 %4983, 253
  br i1 %4984, label %4985, label %5006

4985:                                             ; preds = %4982
  %4986 = load i32, ptr %438, align 4
  %4987 = load i32, ptr %441, align 4
  %4988 = add i32 %4986, %4987
  %4989 = icmp slt i32 %4988, 0
  br i1 %4989, label %4990, label %5006

4990:                                             ; preds = %4985, %4979
  store i32 5, ptr %423, align 4
  %4991 = load i32, ptr %423, align 4
  %4992 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %4993 = or i32 %4992, %4991
  store i32 %4993, ptr @movlite_inline_float_exception_flags, align 4
  %4994 = load i32, ptr %436, align 4
  store i32 %4994, ptr %424, align 4
  store i32 255, ptr %425, align 4
  store i32 0, ptr %426, align 4
  %4995 = load i32, ptr %424, align 4
  %4996 = shl i32 %4995, 31
  %4997 = load i32, ptr %425, align 4
  %4998 = shl i32 %4997, 23
  %4999 = add i32 %4996, %4998
  %5000 = load i32, ptr %426, align 4
  %5001 = add i32 %4999, %5000
  %5002 = load i32, ptr %441, align 4
  %5003 = icmp eq i32 %5002, 0
  %5004 = zext i1 %5003 to i32
  %5005 = sub i32 %5001, %5004
  store i32 %5005, ptr %435, align 4
  br label %roundAndPackFloat32.exit208

5006:                                             ; preds = %4985, %4982
  %5007 = load i32, ptr %437, align 4
  %5008 = icmp slt i32 %5007, 0
  br i1 %5008, label %5009, label %5064

5009:                                             ; preds = %5006
  %5010 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %5011 = icmp eq i32 %5010, 1
  br i1 %5011, label %5020, label %5012

5012:                                             ; preds = %5009
  %5013 = load i32, ptr %437, align 4
  %5014 = icmp slt i32 %5013, -1
  br i1 %5014, label %5020, label %5015

5015:                                             ; preds = %5012
  %5016 = load i32, ptr %438, align 4
  %5017 = load i32, ptr %441, align 4
  %5018 = add i32 %5016, %5017
  %5019 = icmp ult i32 %5018, -2147483648
  br label %5020

5020:                                             ; preds = %5015, %5012, %5009
  %5021 = phi i1 [ true, %5012 ], [ true, %5009 ], [ %5019, %5015 ]
  %5022 = zext i1 %5021 to i32
  store i32 %5022, ptr %443, align 4
  %5023 = load i32, ptr %438, align 4
  %5024 = load i32, ptr %437, align 4
  %5025 = sub nsw i32 0, %5024
  store i32 %5023, ptr %427, align 4
  store i32 %5025, ptr %428, align 4
  store ptr %438, ptr %429, align 8
  %5026 = load i32, ptr %428, align 4
  %5027 = icmp eq i32 %5026, 0
  br i1 %5027, label %5028, label %5030

5028:                                             ; preds = %5020
  %5029 = load i32, ptr %427, align 4
  store i32 %5029, ptr %430, align 4
  br label %shift32RightJamming.exit209

5030:                                             ; preds = %5020
  %5031 = load i32, ptr %428, align 4
  %5032 = icmp slt i32 %5031, 32
  br i1 %5032, label %5033, label %5045

5033:                                             ; preds = %5030
  %5034 = load i32, ptr %427, align 4
  %5035 = load i32, ptr %428, align 4
  %5036 = lshr i32 %5034, %5035
  %5037 = load i32, ptr %427, align 4
  %5038 = load i32, ptr %428, align 4
  %5039 = sub nsw i32 0, %5038
  %5040 = and i32 %5039, 31
  %5041 = shl i32 %5037, %5040
  %5042 = icmp ne i32 %5041, 0
  %5043 = zext i1 %5042 to i32
  %5044 = or i32 %5036, %5043
  store i32 %5044, ptr %430, align 4
  br label %5049

5045:                                             ; preds = %5030
  %5046 = load i32, ptr %427, align 4
  %5047 = icmp ne i32 %5046, 0
  %5048 = zext i1 %5047 to i32
  store i32 %5048, ptr %430, align 4
  br label %5049

5049:                                             ; preds = %5045, %5033
  br label %shift32RightJamming.exit209

shift32RightJamming.exit209:                      ; preds = %5028, %5049
  %5050 = load i32, ptr %430, align 4
  %5051 = load ptr, ptr %429, align 8
  store i32 %5050, ptr %5051, align 4
  store i32 0, ptr %437, align 4
  %5052 = load i32, ptr %438, align 4
  %5053 = and i32 %5052, 127
  store i32 %5053, ptr %442, align 4
  %5054 = load i32, ptr %443, align 4
  %5055 = icmp ne i32 %5054, 0
  br i1 %5055, label %5056, label %5063

5056:                                             ; preds = %shift32RightJamming.exit209
  %5057 = load i32, ptr %442, align 4
  %5058 = icmp ne i32 %5057, 0
  br i1 %5058, label %5059, label %5063

5059:                                             ; preds = %5056
  store i32 2, ptr %431, align 4
  %5060 = load i32, ptr %431, align 4
  %5061 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5062 = or i32 %5061, %5060
  store i32 %5062, ptr @movlite_inline_float_exception_flags, align 4
  br label %5063

5063:                                             ; preds = %5059, %5056, %shift32RightJamming.exit209
  br label %5064

5064:                                             ; preds = %5063, %5006
  br label %5065

5065:                                             ; preds = %5064, %4972
  %5066 = load i32, ptr %442, align 4
  %5067 = icmp ne i32 %5066, 0
  br i1 %5067, label %5068, label %5071

5068:                                             ; preds = %5065
  %5069 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5070 = or i32 %5069, 1
  store i32 %5070, ptr @movlite_inline_float_exception_flags, align 4
  br label %5071

5071:                                             ; preds = %5068, %5065
  %5072 = load i32, ptr %438, align 4
  %5073 = load i32, ptr %441, align 4
  %5074 = add i32 %5072, %5073
  %5075 = lshr i32 %5074, 7
  store i32 %5075, ptr %438, align 4
  %5076 = load i32, ptr %442, align 4
  %5077 = xor i32 %5076, 64
  %5078 = icmp eq i32 %5077, 0
  %5079 = zext i1 %5078 to i32
  %5080 = load i32, ptr %440, align 4
  %5081 = and i32 %5079, %5080
  %5082 = xor i32 %5081, -1
  %5083 = load i32, ptr %438, align 4
  %5084 = and i32 %5083, %5082
  store i32 %5084, ptr %438, align 4
  %5085 = load i32, ptr %438, align 4
  %5086 = icmp eq i32 %5085, 0
  br i1 %5086, label %5087, label %5088

5087:                                             ; preds = %5071
  store i32 0, ptr %437, align 4
  br label %5088

5088:                                             ; preds = %5087, %5071
  %5089 = load i32, ptr %436, align 4
  %5090 = load i32, ptr %437, align 4
  %5091 = load i32, ptr %438, align 4
  store i32 %5089, ptr %432, align 4
  store i32 %5090, ptr %433, align 4
  store i32 %5091, ptr %434, align 4
  %5092 = load i32, ptr %432, align 4
  %5093 = shl i32 %5092, 31
  %5094 = load i32, ptr %433, align 4
  %5095 = shl i32 %5094, 23
  %5096 = add i32 %5093, %5095
  %5097 = load i32, ptr %434, align 4
  %5098 = add i32 %5096, %5097
  store i32 %5098, ptr %435, align 4
  br label %roundAndPackFloat32.exit208

roundAndPackFloat32.exit208:                      ; preds = %4990, %5088
  %5099 = load i32, ptr %435, align 4
  store i32 %5099, ptr %444, align 4
  br label %float32_mul.exit207

float32_mul.exit207:                              ; preds = %propagateFloat32NaN.exit215, %4618, %4622, %propagateFloat32NaN.exit212, %4748, %4752, %4767, %4816, %roundAndPackFloat32.exit208
  %5100 = load i32, ptr %444, align 4
  %5101 = bitcast i32 %5100 to float
  %5102 = bitcast float %5101 to i32
  store i32 -1071644672, ptr %639, align 4
  store i32 %5102, ptr %640, align 4
  %5103 = load i32, ptr %639, align 4
  store i32 %5103, ptr %457, align 4
  %5104 = load i32, ptr %457, align 4
  %5105 = lshr i32 %5104, 31
  store i32 %5105, ptr %641, align 4
  %5106 = load i32, ptr %640, align 4
  store i32 %5106, ptr %458, align 4
  %5107 = load i32, ptr %458, align 4
  %5108 = lshr i32 %5107, 31
  store i32 %5108, ptr %642, align 4
  %5109 = load i32, ptr %641, align 4
  %5110 = load i32, ptr %642, align 4
  %5111 = icmp eq i32 %5109, %5110
  br i1 %5111, label %5112, label %5770

5112:                                             ; preds = %float32_mul.exit207
  %5113 = load i32, ptr %639, align 4
  %5114 = load i32, ptr %640, align 4
  %5115 = load i32, ptr %641, align 4
  store i32 %5113, ptr %535, align 4
  store i32 %5114, ptr %536, align 4
  store i32 %5115, ptr %537, align 4
  %5116 = load i32, ptr %535, align 4
  store i32 %5116, ptr %459, align 4
  %5117 = load i32, ptr %459, align 4
  %5118 = and i32 %5117, 8388607
  store i32 %5118, ptr %541, align 4
  %5119 = load i32, ptr %535, align 4
  store i32 %5119, ptr %460, align 4
  %5120 = load i32, ptr %460, align 4
  %5121 = lshr i32 %5120, 23
  %5122 = and i32 %5121, 255
  store i32 %5122, ptr %538, align 4
  %5123 = load i32, ptr %536, align 4
  store i32 %5123, ptr %461, align 4
  %5124 = load i32, ptr %461, align 4
  %5125 = and i32 %5124, 8388607
  store i32 %5125, ptr %542, align 4
  %5126 = load i32, ptr %536, align 4
  store i32 %5126, ptr %462, align 4
  %5127 = load i32, ptr %462, align 4
  %5128 = lshr i32 %5127, 23
  %5129 = and i32 %5128, 255
  store i32 %5129, ptr %539, align 4
  %5130 = load i32, ptr %538, align 4
  %5131 = load i32, ptr %539, align 4
  %5132 = sub nsw i32 %5130, %5131
  store i32 %5132, ptr %544, align 4
  %5133 = load i32, ptr %541, align 4
  %5134 = shl i32 %5133, 6
  store i32 %5134, ptr %541, align 4
  %5135 = load i32, ptr %542, align 4
  %5136 = shl i32 %5135, 6
  store i32 %5136, ptr %542, align 4
  %5137 = load i32, ptr %544, align 4
  %5138 = icmp slt i32 0, %5137
  br i1 %5138, label %5139, label %5292

5139:                                             ; preds = %5112
  %5140 = load i32, ptr %538, align 4
  %5141 = icmp eq i32 %5140, 255
  br i1 %5141, label %5142, label %5253

5142:                                             ; preds = %5139
  %5143 = load i32, ptr %541, align 4
  %5144 = icmp ne i32 %5143, 0
  br i1 %5144, label %5145, label %5251

5145:                                             ; preds = %5142
  %5146 = load i32, ptr %535, align 4
  %5147 = load i32, ptr %536, align 4
  store i32 %5146, ptr %469, align 4
  store i32 %5147, ptr %470, align 4
  %5148 = load i32, ptr %469, align 4
  store i32 %5148, ptr %463, align 4
  %5149 = load i32, ptr %463, align 4
  %5150 = shl i32 %5149, 1
  %5151 = icmp ult i32 -16777216, %5150
  %5152 = zext i1 %5151 to i32
  store i32 %5152, ptr %471, align 4
  %5153 = load i32, ptr %469, align 4
  store i32 %5153, ptr %464, align 4
  %5154 = load i32, ptr %464, align 4
  %5155 = lshr i32 %5154, 22
  %5156 = and i32 %5155, 511
  %5157 = icmp eq i32 %5156, 510
  br i1 %5157, label %5158, label %float32_is_signaling_nan.exit206

5158:                                             ; preds = %5145
  %5159 = load i32, ptr %464, align 4
  %5160 = and i32 %5159, 4194303
  %5161 = icmp ne i32 %5160, 0
  br label %float32_is_signaling_nan.exit206

float32_is_signaling_nan.exit206:                 ; preds = %5145, %5158
  %5162 = phi i1 [ false, %5145 ], [ %5161, %5158 ]
  %5163 = zext i1 %5162 to i32
  store i32 %5163, ptr %472, align 4
  %5164 = load i32, ptr %470, align 4
  store i32 %5164, ptr %465, align 4
  %5165 = load i32, ptr %465, align 4
  %5166 = shl i32 %5165, 1
  %5167 = icmp ult i32 -16777216, %5166
  %5168 = zext i1 %5167 to i32
  store i32 %5168, ptr %473, align 4
  %5169 = load i32, ptr %470, align 4
  store i32 %5169, ptr %466, align 4
  %5170 = load i32, ptr %466, align 4
  %5171 = lshr i32 %5170, 22
  %5172 = and i32 %5171, 511
  %5173 = icmp eq i32 %5172, 510
  br i1 %5173, label %5174, label %float32_is_signaling_nan.exit205

5174:                                             ; preds = %float32_is_signaling_nan.exit206
  %5175 = load i32, ptr %466, align 4
  %5176 = and i32 %5175, 4194303
  %5177 = icmp ne i32 %5176, 0
  br label %float32_is_signaling_nan.exit205

float32_is_signaling_nan.exit205:                 ; preds = %float32_is_signaling_nan.exit206, %5174
  %5178 = phi i1 [ false, %float32_is_signaling_nan.exit206 ], [ %5177, %5174 ]
  %5179 = zext i1 %5178 to i32
  store i32 %5179, ptr %474, align 4
  %5180 = load i32, ptr %469, align 4
  %5181 = or i32 %5180, 4194304
  store i32 %5181, ptr %469, align 4
  %5182 = load i32, ptr %470, align 4
  %5183 = or i32 %5182, 4194304
  store i32 %5183, ptr %470, align 4
  %5184 = load i32, ptr %472, align 4
  %5185 = load i32, ptr %474, align 4
  %5186 = or i32 %5184, %5185
  %5187 = icmp ne i32 %5186, 0
  br i1 %5187, label %5188, label %5192

5188:                                             ; preds = %float32_is_signaling_nan.exit205
  store i32 16, ptr %467, align 4
  %5189 = load i32, ptr %467, align 4
  %5190 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5191 = or i32 %5190, %5189
  store i32 %5191, ptr @movlite_inline_float_exception_flags, align 4
  br label %5192

5192:                                             ; preds = %5188, %float32_is_signaling_nan.exit205
  %5193 = load i32, ptr %472, align 4
  %5194 = icmp ne i32 %5193, 0
  br i1 %5194, label %5195, label %5208

5195:                                             ; preds = %5192
  %5196 = load i32, ptr %474, align 4
  %5197 = icmp ne i32 %5196, 0
  br i1 %5197, label %5198, label %5199

5198:                                             ; preds = %5195
  br label %5222

5199:                                             ; preds = %5195
  %5200 = load i32, ptr %473, align 4
  %5201 = icmp ne i32 %5200, 0
  br i1 %5201, label %5202, label %5204

5202:                                             ; preds = %5199
  %5203 = load i32, ptr %470, align 4
  br label %5206

5204:                                             ; preds = %5199
  %5205 = load i32, ptr %469, align 4
  br label %5206

5206:                                             ; preds = %5204, %5202
  %5207 = phi i32 [ %5203, %5202 ], [ %5205, %5204 ]
  store i32 %5207, ptr %468, align 4
  br label %propagateFloat32NaN.exit204

5208:                                             ; preds = %5192
  %5209 = load i32, ptr %471, align 4
  %5210 = icmp ne i32 %5209, 0
  br i1 %5210, label %5211, label %5248

5211:                                             ; preds = %5208
  %5212 = load i32, ptr %474, align 4
  %5213 = load i32, ptr %473, align 4
  %5214 = icmp ne i32 %5213, 0
  %5215 = xor i1 %5214, true
  %5216 = zext i1 %5215 to i32
  %5217 = or i32 %5212, %5216
  %5218 = icmp ne i32 %5217, 0
  br i1 %5218, label %5219, label %5221

5219:                                             ; preds = %5211
  %5220 = load i32, ptr %469, align 4
  store i32 %5220, ptr %468, align 4
  br label %propagateFloat32NaN.exit204

5221:                                             ; preds = %5211
  br label %5222

5222:                                             ; preds = %5221, %5198
  %5223 = load i32, ptr %469, align 4
  %5224 = shl i32 %5223, 1
  %5225 = load i32, ptr %470, align 4
  %5226 = shl i32 %5225, 1
  %5227 = icmp ult i32 %5224, %5226
  br i1 %5227, label %5228, label %5230

5228:                                             ; preds = %5222
  %5229 = load i32, ptr %470, align 4
  store i32 %5229, ptr %468, align 4
  br label %propagateFloat32NaN.exit204

5230:                                             ; preds = %5222
  %5231 = load i32, ptr %470, align 4
  %5232 = shl i32 %5231, 1
  %5233 = load i32, ptr %469, align 4
  %5234 = shl i32 %5233, 1
  %5235 = icmp ult i32 %5232, %5234
  br i1 %5235, label %5236, label %5238

5236:                                             ; preds = %5230
  %5237 = load i32, ptr %469, align 4
  store i32 %5237, ptr %468, align 4
  br label %propagateFloat32NaN.exit204

5238:                                             ; preds = %5230
  %5239 = load i32, ptr %469, align 4
  %5240 = load i32, ptr %470, align 4
  %5241 = icmp ult i32 %5239, %5240
  br i1 %5241, label %5242, label %5244

5242:                                             ; preds = %5238
  %5243 = load i32, ptr %469, align 4
  br label %5246

5244:                                             ; preds = %5238
  %5245 = load i32, ptr %470, align 4
  br label %5246

5246:                                             ; preds = %5244, %5242
  %5247 = phi i32 [ %5243, %5242 ], [ %5245, %5244 ]
  store i32 %5247, ptr %468, align 4
  br label %propagateFloat32NaN.exit204

5248:                                             ; preds = %5208
  %5249 = load i32, ptr %470, align 4
  store i32 %5249, ptr %468, align 4
  br label %propagateFloat32NaN.exit204

propagateFloat32NaN.exit204:                      ; preds = %5206, %5219, %5228, %5236, %5246, %5248
  %5250 = load i32, ptr %468, align 4
  store i32 %5250, ptr %534, align 4
  br label %addFloat32Sigs.exit193

5251:                                             ; preds = %5142
  %5252 = load i32, ptr %535, align 4
  store i32 %5252, ptr %534, align 4
  br label %addFloat32Sigs.exit193

5253:                                             ; preds = %5139
  %5254 = load i32, ptr %539, align 4
  %5255 = icmp eq i32 %5254, 0
  br i1 %5255, label %5256, label %5259

5256:                                             ; preds = %5253
  %5257 = load i32, ptr %544, align 4
  %5258 = add nsw i32 %5257, -1
  store i32 %5258, ptr %544, align 4
  br label %5262

5259:                                             ; preds = %5253
  %5260 = load i32, ptr %542, align 4
  %5261 = or i32 %5260, 536870912
  store i32 %5261, ptr %542, align 4
  br label %5262

5262:                                             ; preds = %5259, %5256
  %5263 = load i32, ptr %542, align 4
  %5264 = load i32, ptr %544, align 4
  store i32 %5263, ptr %475, align 4
  store i32 %5264, ptr %476, align 4
  store ptr %542, ptr %477, align 8
  %5265 = load i32, ptr %476, align 4
  %5266 = icmp eq i32 %5265, 0
  br i1 %5266, label %5267, label %5269

5267:                                             ; preds = %5262
  %5268 = load i32, ptr %475, align 4
  store i32 %5268, ptr %478, align 4
  br label %shift32RightJamming.exit203

5269:                                             ; preds = %5262
  %5270 = load i32, ptr %476, align 4
  %5271 = icmp slt i32 %5270, 32
  br i1 %5271, label %5272, label %5284

5272:                                             ; preds = %5269
  %5273 = load i32, ptr %475, align 4
  %5274 = load i32, ptr %476, align 4
  %5275 = lshr i32 %5273, %5274
  %5276 = load i32, ptr %475, align 4
  %5277 = load i32, ptr %476, align 4
  %5278 = sub nsw i32 0, %5277
  %5279 = and i32 %5278, 31
  %5280 = shl i32 %5276, %5279
  %5281 = icmp ne i32 %5280, 0
  %5282 = zext i1 %5281 to i32
  %5283 = or i32 %5275, %5282
  store i32 %5283, ptr %478, align 4
  br label %5288

5284:                                             ; preds = %5269
  %5285 = load i32, ptr %475, align 4
  %5286 = icmp ne i32 %5285, 0
  %5287 = zext i1 %5286 to i32
  store i32 %5287, ptr %478, align 4
  br label %5288

5288:                                             ; preds = %5284, %5272
  br label %shift32RightJamming.exit203

shift32RightJamming.exit203:                      ; preds = %5267, %5288
  %5289 = load i32, ptr %478, align 4
  %5290 = load ptr, ptr %477, align 8
  store i32 %5289, ptr %5290, align 4
  %5291 = load i32, ptr %538, align 4
  store i32 %5291, ptr %540, align 4
  br label %5594

5292:                                             ; preds = %5112
  %5293 = load i32, ptr %544, align 4
  %5294 = icmp slt i32 %5293, 0
  br i1 %5294, label %5295, label %5456

5295:                                             ; preds = %5292
  %5296 = load i32, ptr %539, align 4
  %5297 = icmp eq i32 %5296, 255
  br i1 %5297, label %5298, label %5416

5298:                                             ; preds = %5295
  %5299 = load i32, ptr %542, align 4
  %5300 = icmp ne i32 %5299, 0
  br i1 %5300, label %5301, label %5407

5301:                                             ; preds = %5298
  %5302 = load i32, ptr %535, align 4
  %5303 = load i32, ptr %536, align 4
  store i32 %5302, ptr %485, align 4
  store i32 %5303, ptr %486, align 4
  %5304 = load i32, ptr %485, align 4
  store i32 %5304, ptr %479, align 4
  %5305 = load i32, ptr %479, align 4
  %5306 = shl i32 %5305, 1
  %5307 = icmp ult i32 -16777216, %5306
  %5308 = zext i1 %5307 to i32
  store i32 %5308, ptr %487, align 4
  %5309 = load i32, ptr %485, align 4
  store i32 %5309, ptr %480, align 4
  %5310 = load i32, ptr %480, align 4
  %5311 = lshr i32 %5310, 22
  %5312 = and i32 %5311, 511
  %5313 = icmp eq i32 %5312, 510
  br i1 %5313, label %5314, label %float32_is_signaling_nan.exit202

5314:                                             ; preds = %5301
  %5315 = load i32, ptr %480, align 4
  %5316 = and i32 %5315, 4194303
  %5317 = icmp ne i32 %5316, 0
  br label %float32_is_signaling_nan.exit202

float32_is_signaling_nan.exit202:                 ; preds = %5301, %5314
  %5318 = phi i1 [ false, %5301 ], [ %5317, %5314 ]
  %5319 = zext i1 %5318 to i32
  store i32 %5319, ptr %488, align 4
  %5320 = load i32, ptr %486, align 4
  store i32 %5320, ptr %481, align 4
  %5321 = load i32, ptr %481, align 4
  %5322 = shl i32 %5321, 1
  %5323 = icmp ult i32 -16777216, %5322
  %5324 = zext i1 %5323 to i32
  store i32 %5324, ptr %489, align 4
  %5325 = load i32, ptr %486, align 4
  store i32 %5325, ptr %482, align 4
  %5326 = load i32, ptr %482, align 4
  %5327 = lshr i32 %5326, 22
  %5328 = and i32 %5327, 511
  %5329 = icmp eq i32 %5328, 510
  br i1 %5329, label %5330, label %float32_is_signaling_nan.exit201

5330:                                             ; preds = %float32_is_signaling_nan.exit202
  %5331 = load i32, ptr %482, align 4
  %5332 = and i32 %5331, 4194303
  %5333 = icmp ne i32 %5332, 0
  br label %float32_is_signaling_nan.exit201

float32_is_signaling_nan.exit201:                 ; preds = %float32_is_signaling_nan.exit202, %5330
  %5334 = phi i1 [ false, %float32_is_signaling_nan.exit202 ], [ %5333, %5330 ]
  %5335 = zext i1 %5334 to i32
  store i32 %5335, ptr %490, align 4
  %5336 = load i32, ptr %485, align 4
  %5337 = or i32 %5336, 4194304
  store i32 %5337, ptr %485, align 4
  %5338 = load i32, ptr %486, align 4
  %5339 = or i32 %5338, 4194304
  store i32 %5339, ptr %486, align 4
  %5340 = load i32, ptr %488, align 4
  %5341 = load i32, ptr %490, align 4
  %5342 = or i32 %5340, %5341
  %5343 = icmp ne i32 %5342, 0
  br i1 %5343, label %5344, label %5348

5344:                                             ; preds = %float32_is_signaling_nan.exit201
  store i32 16, ptr %483, align 4
  %5345 = load i32, ptr %483, align 4
  %5346 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5347 = or i32 %5346, %5345
  store i32 %5347, ptr @movlite_inline_float_exception_flags, align 4
  br label %5348

5348:                                             ; preds = %5344, %float32_is_signaling_nan.exit201
  %5349 = load i32, ptr %488, align 4
  %5350 = icmp ne i32 %5349, 0
  br i1 %5350, label %5351, label %5364

5351:                                             ; preds = %5348
  %5352 = load i32, ptr %490, align 4
  %5353 = icmp ne i32 %5352, 0
  br i1 %5353, label %5354, label %5355

5354:                                             ; preds = %5351
  br label %5378

5355:                                             ; preds = %5351
  %5356 = load i32, ptr %489, align 4
  %5357 = icmp ne i32 %5356, 0
  br i1 %5357, label %5358, label %5360

5358:                                             ; preds = %5355
  %5359 = load i32, ptr %486, align 4
  br label %5362

5360:                                             ; preds = %5355
  %5361 = load i32, ptr %485, align 4
  br label %5362

5362:                                             ; preds = %5360, %5358
  %5363 = phi i32 [ %5359, %5358 ], [ %5361, %5360 ]
  store i32 %5363, ptr %484, align 4
  br label %propagateFloat32NaN.exit200

5364:                                             ; preds = %5348
  %5365 = load i32, ptr %487, align 4
  %5366 = icmp ne i32 %5365, 0
  br i1 %5366, label %5367, label %5404

5367:                                             ; preds = %5364
  %5368 = load i32, ptr %490, align 4
  %5369 = load i32, ptr %489, align 4
  %5370 = icmp ne i32 %5369, 0
  %5371 = xor i1 %5370, true
  %5372 = zext i1 %5371 to i32
  %5373 = or i32 %5368, %5372
  %5374 = icmp ne i32 %5373, 0
  br i1 %5374, label %5375, label %5377

5375:                                             ; preds = %5367
  %5376 = load i32, ptr %485, align 4
  store i32 %5376, ptr %484, align 4
  br label %propagateFloat32NaN.exit200

5377:                                             ; preds = %5367
  br label %5378

5378:                                             ; preds = %5377, %5354
  %5379 = load i32, ptr %485, align 4
  %5380 = shl i32 %5379, 1
  %5381 = load i32, ptr %486, align 4
  %5382 = shl i32 %5381, 1
  %5383 = icmp ult i32 %5380, %5382
  br i1 %5383, label %5384, label %5386

5384:                                             ; preds = %5378
  %5385 = load i32, ptr %486, align 4
  store i32 %5385, ptr %484, align 4
  br label %propagateFloat32NaN.exit200

5386:                                             ; preds = %5378
  %5387 = load i32, ptr %486, align 4
  %5388 = shl i32 %5387, 1
  %5389 = load i32, ptr %485, align 4
  %5390 = shl i32 %5389, 1
  %5391 = icmp ult i32 %5388, %5390
  br i1 %5391, label %5392, label %5394

5392:                                             ; preds = %5386
  %5393 = load i32, ptr %485, align 4
  store i32 %5393, ptr %484, align 4
  br label %propagateFloat32NaN.exit200

5394:                                             ; preds = %5386
  %5395 = load i32, ptr %485, align 4
  %5396 = load i32, ptr %486, align 4
  %5397 = icmp ult i32 %5395, %5396
  br i1 %5397, label %5398, label %5400

5398:                                             ; preds = %5394
  %5399 = load i32, ptr %485, align 4
  br label %5402

5400:                                             ; preds = %5394
  %5401 = load i32, ptr %486, align 4
  br label %5402

5402:                                             ; preds = %5400, %5398
  %5403 = phi i32 [ %5399, %5398 ], [ %5401, %5400 ]
  store i32 %5403, ptr %484, align 4
  br label %propagateFloat32NaN.exit200

5404:                                             ; preds = %5364
  %5405 = load i32, ptr %486, align 4
  store i32 %5405, ptr %484, align 4
  br label %propagateFloat32NaN.exit200

propagateFloat32NaN.exit200:                      ; preds = %5362, %5375, %5384, %5392, %5402, %5404
  %5406 = load i32, ptr %484, align 4
  store i32 %5406, ptr %534, align 4
  br label %addFloat32Sigs.exit193

5407:                                             ; preds = %5298
  %5408 = load i32, ptr %537, align 4
  store i32 %5408, ptr %491, align 4
  store i32 255, ptr %492, align 4
  store i32 0, ptr %493, align 4
  %5409 = load i32, ptr %491, align 4
  %5410 = shl i32 %5409, 31
  %5411 = load i32, ptr %492, align 4
  %5412 = shl i32 %5411, 23
  %5413 = add i32 %5410, %5412
  %5414 = load i32, ptr %493, align 4
  %5415 = add i32 %5413, %5414
  store i32 %5415, ptr %534, align 4
  br label %addFloat32Sigs.exit193

5416:                                             ; preds = %5295
  %5417 = load i32, ptr %538, align 4
  %5418 = icmp eq i32 %5417, 0
  br i1 %5418, label %5419, label %5422

5419:                                             ; preds = %5416
  %5420 = load i32, ptr %544, align 4
  %5421 = add nsw i32 %5420, 1
  store i32 %5421, ptr %544, align 4
  br label %5425

5422:                                             ; preds = %5416
  %5423 = load i32, ptr %541, align 4
  %5424 = or i32 %5423, 536870912
  store i32 %5424, ptr %541, align 4
  br label %5425

5425:                                             ; preds = %5422, %5419
  %5426 = load i32, ptr %541, align 4
  %5427 = load i32, ptr %544, align 4
  %5428 = sub nsw i32 0, %5427
  store i32 %5426, ptr %494, align 4
  store i32 %5428, ptr %495, align 4
  store ptr %541, ptr %496, align 8
  %5429 = load i32, ptr %495, align 4
  %5430 = icmp eq i32 %5429, 0
  br i1 %5430, label %5431, label %5433

5431:                                             ; preds = %5425
  %5432 = load i32, ptr %494, align 4
  store i32 %5432, ptr %497, align 4
  br label %shift32RightJamming.exit199

5433:                                             ; preds = %5425
  %5434 = load i32, ptr %495, align 4
  %5435 = icmp slt i32 %5434, 32
  br i1 %5435, label %5436, label %5448

5436:                                             ; preds = %5433
  %5437 = load i32, ptr %494, align 4
  %5438 = load i32, ptr %495, align 4
  %5439 = lshr i32 %5437, %5438
  %5440 = load i32, ptr %494, align 4
  %5441 = load i32, ptr %495, align 4
  %5442 = sub nsw i32 0, %5441
  %5443 = and i32 %5442, 31
  %5444 = shl i32 %5440, %5443
  %5445 = icmp ne i32 %5444, 0
  %5446 = zext i1 %5445 to i32
  %5447 = or i32 %5439, %5446
  store i32 %5447, ptr %497, align 4
  br label %5452

5448:                                             ; preds = %5433
  %5449 = load i32, ptr %494, align 4
  %5450 = icmp ne i32 %5449, 0
  %5451 = zext i1 %5450 to i32
  store i32 %5451, ptr %497, align 4
  br label %5452

5452:                                             ; preds = %5448, %5436
  br label %shift32RightJamming.exit199

shift32RightJamming.exit199:                      ; preds = %5431, %5452
  %5453 = load i32, ptr %497, align 4
  %5454 = load ptr, ptr %496, align 8
  store i32 %5453, ptr %5454, align 4
  %5455 = load i32, ptr %539, align 4
  store i32 %5455, ptr %540, align 4
  br label %5594

5456:                                             ; preds = %5292
  %5457 = load i32, ptr %538, align 4
  %5458 = icmp eq i32 %5457, 255
  br i1 %5458, label %5459, label %5572

5459:                                             ; preds = %5456
  %5460 = load i32, ptr %541, align 4
  %5461 = load i32, ptr %542, align 4
  %5462 = or i32 %5460, %5461
  %5463 = icmp ne i32 %5462, 0
  br i1 %5463, label %5464, label %5570

5464:                                             ; preds = %5459
  %5465 = load i32, ptr %535, align 4
  %5466 = load i32, ptr %536, align 4
  store i32 %5465, ptr %504, align 4
  store i32 %5466, ptr %505, align 4
  %5467 = load i32, ptr %504, align 4
  store i32 %5467, ptr %498, align 4
  %5468 = load i32, ptr %498, align 4
  %5469 = shl i32 %5468, 1
  %5470 = icmp ult i32 -16777216, %5469
  %5471 = zext i1 %5470 to i32
  store i32 %5471, ptr %506, align 4
  %5472 = load i32, ptr %504, align 4
  store i32 %5472, ptr %499, align 4
  %5473 = load i32, ptr %499, align 4
  %5474 = lshr i32 %5473, 22
  %5475 = and i32 %5474, 511
  %5476 = icmp eq i32 %5475, 510
  br i1 %5476, label %5477, label %float32_is_signaling_nan.exit198

5477:                                             ; preds = %5464
  %5478 = load i32, ptr %499, align 4
  %5479 = and i32 %5478, 4194303
  %5480 = icmp ne i32 %5479, 0
  br label %float32_is_signaling_nan.exit198

float32_is_signaling_nan.exit198:                 ; preds = %5464, %5477
  %5481 = phi i1 [ false, %5464 ], [ %5480, %5477 ]
  %5482 = zext i1 %5481 to i32
  store i32 %5482, ptr %507, align 4
  %5483 = load i32, ptr %505, align 4
  store i32 %5483, ptr %500, align 4
  %5484 = load i32, ptr %500, align 4
  %5485 = shl i32 %5484, 1
  %5486 = icmp ult i32 -16777216, %5485
  %5487 = zext i1 %5486 to i32
  store i32 %5487, ptr %508, align 4
  %5488 = load i32, ptr %505, align 4
  store i32 %5488, ptr %501, align 4
  %5489 = load i32, ptr %501, align 4
  %5490 = lshr i32 %5489, 22
  %5491 = and i32 %5490, 511
  %5492 = icmp eq i32 %5491, 510
  br i1 %5492, label %5493, label %float32_is_signaling_nan.exit197

5493:                                             ; preds = %float32_is_signaling_nan.exit198
  %5494 = load i32, ptr %501, align 4
  %5495 = and i32 %5494, 4194303
  %5496 = icmp ne i32 %5495, 0
  br label %float32_is_signaling_nan.exit197

float32_is_signaling_nan.exit197:                 ; preds = %float32_is_signaling_nan.exit198, %5493
  %5497 = phi i1 [ false, %float32_is_signaling_nan.exit198 ], [ %5496, %5493 ]
  %5498 = zext i1 %5497 to i32
  store i32 %5498, ptr %509, align 4
  %5499 = load i32, ptr %504, align 4
  %5500 = or i32 %5499, 4194304
  store i32 %5500, ptr %504, align 4
  %5501 = load i32, ptr %505, align 4
  %5502 = or i32 %5501, 4194304
  store i32 %5502, ptr %505, align 4
  %5503 = load i32, ptr %507, align 4
  %5504 = load i32, ptr %509, align 4
  %5505 = or i32 %5503, %5504
  %5506 = icmp ne i32 %5505, 0
  br i1 %5506, label %5507, label %5511

5507:                                             ; preds = %float32_is_signaling_nan.exit197
  store i32 16, ptr %502, align 4
  %5508 = load i32, ptr %502, align 4
  %5509 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5510 = or i32 %5509, %5508
  store i32 %5510, ptr @movlite_inline_float_exception_flags, align 4
  br label %5511

5511:                                             ; preds = %5507, %float32_is_signaling_nan.exit197
  %5512 = load i32, ptr %507, align 4
  %5513 = icmp ne i32 %5512, 0
  br i1 %5513, label %5514, label %5527

5514:                                             ; preds = %5511
  %5515 = load i32, ptr %509, align 4
  %5516 = icmp ne i32 %5515, 0
  br i1 %5516, label %5517, label %5518

5517:                                             ; preds = %5514
  br label %5541

5518:                                             ; preds = %5514
  %5519 = load i32, ptr %508, align 4
  %5520 = icmp ne i32 %5519, 0
  br i1 %5520, label %5521, label %5523

5521:                                             ; preds = %5518
  %5522 = load i32, ptr %505, align 4
  br label %5525

5523:                                             ; preds = %5518
  %5524 = load i32, ptr %504, align 4
  br label %5525

5525:                                             ; preds = %5523, %5521
  %5526 = phi i32 [ %5522, %5521 ], [ %5524, %5523 ]
  store i32 %5526, ptr %503, align 4
  br label %propagateFloat32NaN.exit196

5527:                                             ; preds = %5511
  %5528 = load i32, ptr %506, align 4
  %5529 = icmp ne i32 %5528, 0
  br i1 %5529, label %5530, label %5567

5530:                                             ; preds = %5527
  %5531 = load i32, ptr %509, align 4
  %5532 = load i32, ptr %508, align 4
  %5533 = icmp ne i32 %5532, 0
  %5534 = xor i1 %5533, true
  %5535 = zext i1 %5534 to i32
  %5536 = or i32 %5531, %5535
  %5537 = icmp ne i32 %5536, 0
  br i1 %5537, label %5538, label %5540

5538:                                             ; preds = %5530
  %5539 = load i32, ptr %504, align 4
  store i32 %5539, ptr %503, align 4
  br label %propagateFloat32NaN.exit196

5540:                                             ; preds = %5530
  br label %5541

5541:                                             ; preds = %5540, %5517
  %5542 = load i32, ptr %504, align 4
  %5543 = shl i32 %5542, 1
  %5544 = load i32, ptr %505, align 4
  %5545 = shl i32 %5544, 1
  %5546 = icmp ult i32 %5543, %5545
  br i1 %5546, label %5547, label %5549

5547:                                             ; preds = %5541
  %5548 = load i32, ptr %505, align 4
  store i32 %5548, ptr %503, align 4
  br label %propagateFloat32NaN.exit196

5549:                                             ; preds = %5541
  %5550 = load i32, ptr %505, align 4
  %5551 = shl i32 %5550, 1
  %5552 = load i32, ptr %504, align 4
  %5553 = shl i32 %5552, 1
  %5554 = icmp ult i32 %5551, %5553
  br i1 %5554, label %5555, label %5557

5555:                                             ; preds = %5549
  %5556 = load i32, ptr %504, align 4
  store i32 %5556, ptr %503, align 4
  br label %propagateFloat32NaN.exit196

5557:                                             ; preds = %5549
  %5558 = load i32, ptr %504, align 4
  %5559 = load i32, ptr %505, align 4
  %5560 = icmp ult i32 %5558, %5559
  br i1 %5560, label %5561, label %5563

5561:                                             ; preds = %5557
  %5562 = load i32, ptr %504, align 4
  br label %5565

5563:                                             ; preds = %5557
  %5564 = load i32, ptr %505, align 4
  br label %5565

5565:                                             ; preds = %5563, %5561
  %5566 = phi i32 [ %5562, %5561 ], [ %5564, %5563 ]
  store i32 %5566, ptr %503, align 4
  br label %propagateFloat32NaN.exit196

5567:                                             ; preds = %5527
  %5568 = load i32, ptr %505, align 4
  store i32 %5568, ptr %503, align 4
  br label %propagateFloat32NaN.exit196

propagateFloat32NaN.exit196:                      ; preds = %5525, %5538, %5547, %5555, %5565, %5567
  %5569 = load i32, ptr %503, align 4
  store i32 %5569, ptr %534, align 4
  br label %addFloat32Sigs.exit193

5570:                                             ; preds = %5459
  %5571 = load i32, ptr %535, align 4
  store i32 %5571, ptr %534, align 4
  br label %addFloat32Sigs.exit193

5572:                                             ; preds = %5456
  %5573 = load i32, ptr %538, align 4
  %5574 = icmp eq i32 %5573, 0
  br i1 %5574, label %5575, label %5588

5575:                                             ; preds = %5572
  %5576 = load i32, ptr %537, align 4
  %5577 = load i32, ptr %541, align 4
  %5578 = load i32, ptr %542, align 4
  %5579 = add i32 %5577, %5578
  %5580 = lshr i32 %5579, 6
  store i32 %5576, ptr %510, align 4
  store i32 0, ptr %511, align 4
  store i32 %5580, ptr %512, align 4
  %5581 = load i32, ptr %510, align 4
  %5582 = shl i32 %5581, 31
  %5583 = load i32, ptr %511, align 4
  %5584 = shl i32 %5583, 23
  %5585 = add i32 %5582, %5584
  %5586 = load i32, ptr %512, align 4
  %5587 = add i32 %5585, %5586
  store i32 %5587, ptr %534, align 4
  br label %addFloat32Sigs.exit193

5588:                                             ; preds = %5572
  %5589 = load i32, ptr %541, align 4
  %5590 = add i32 1073741824, %5589
  %5591 = load i32, ptr %542, align 4
  %5592 = add i32 %5590, %5591
  store i32 %5592, ptr %543, align 4
  %5593 = load i32, ptr %538, align 4
  store i32 %5593, ptr %540, align 4
  br label %5612

5594:                                             ; preds = %shift32RightJamming.exit199, %shift32RightJamming.exit203
  %5595 = load i32, ptr %541, align 4
  %5596 = or i32 %5595, 536870912
  store i32 %5596, ptr %541, align 4
  %5597 = load i32, ptr %541, align 4
  %5598 = load i32, ptr %542, align 4
  %5599 = add i32 %5597, %5598
  %5600 = shl i32 %5599, 1
  store i32 %5600, ptr %543, align 4
  %5601 = load i32, ptr %540, align 4
  %5602 = add nsw i32 %5601, -1
  store i32 %5602, ptr %540, align 4
  %5603 = load i32, ptr %543, align 4
  %5604 = icmp slt i32 %5603, 0
  br i1 %5604, label %5605, label %5611

5605:                                             ; preds = %5594
  %5606 = load i32, ptr %541, align 4
  %5607 = load i32, ptr %542, align 4
  %5608 = add i32 %5606, %5607
  store i32 %5608, ptr %543, align 4
  %5609 = load i32, ptr %540, align 4
  %5610 = add nsw i32 %5609, 1
  store i32 %5610, ptr %540, align 4
  br label %5611

5611:                                             ; preds = %5605, %5594
  br label %5612

5612:                                             ; preds = %5611, %5588
  %5613 = load i32, ptr %537, align 4
  %5614 = load i32, ptr %540, align 4
  %5615 = load i32, ptr %543, align 4
  store i32 %5613, ptr %526, align 4
  store i32 %5614, ptr %527, align 4
  store i32 %5615, ptr %528, align 4
  %5616 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %5616, ptr %529, align 4
  %5617 = load i32, ptr %529, align 4
  %5618 = icmp eq i32 %5617, 0
  %5619 = zext i1 %5618 to i32
  store i32 %5619, ptr %530, align 4
  store i32 64, ptr %531, align 4
  %5620 = load i32, ptr %530, align 4
  %5621 = icmp ne i32 %5620, 0
  br i1 %5621, label %5641, label %5622

5622:                                             ; preds = %5612
  %5623 = load i32, ptr %529, align 4
  %5624 = icmp eq i32 %5623, 1
  br i1 %5624, label %5625, label %5626

5625:                                             ; preds = %5622
  store i32 0, ptr %531, align 4
  br label %5640

5626:                                             ; preds = %5622
  store i32 127, ptr %531, align 4
  %5627 = load i32, ptr %526, align 4
  %5628 = icmp ne i32 %5627, 0
  br i1 %5628, label %5629, label %5634

5629:                                             ; preds = %5626
  %5630 = load i32, ptr %529, align 4
  %5631 = icmp eq i32 %5630, 3
  br i1 %5631, label %5632, label %5633

5632:                                             ; preds = %5629
  store i32 0, ptr %531, align 4
  br label %5633

5633:                                             ; preds = %5632, %5629
  br label %5639

5634:                                             ; preds = %5626
  %5635 = load i32, ptr %529, align 4
  %5636 = icmp eq i32 %5635, 2
  br i1 %5636, label %5637, label %5638

5637:                                             ; preds = %5634
  store i32 0, ptr %531, align 4
  br label %5638

5638:                                             ; preds = %5637, %5634
  br label %5639

5639:                                             ; preds = %5638, %5633
  br label %5640

5640:                                             ; preds = %5639, %5625
  br label %5641

5641:                                             ; preds = %5640, %5612
  %5642 = load i32, ptr %528, align 4
  %5643 = and i32 %5642, 127
  store i32 %5643, ptr %532, align 4
  %5644 = load i32, ptr %527, align 4
  %5645 = trunc i32 %5644 to i16
  %5646 = zext i16 %5645 to i32
  %5647 = icmp sle i32 253, %5646
  br i1 %5647, label %5648, label %5734

5648:                                             ; preds = %5641
  %5649 = load i32, ptr %527, align 4
  %5650 = icmp slt i32 253, %5649
  br i1 %5650, label %5659, label %5651

5651:                                             ; preds = %5648
  %5652 = load i32, ptr %527, align 4
  %5653 = icmp eq i32 %5652, 253
  br i1 %5653, label %5654, label %5675

5654:                                             ; preds = %5651
  %5655 = load i32, ptr %528, align 4
  %5656 = load i32, ptr %531, align 4
  %5657 = add i32 %5655, %5656
  %5658 = icmp slt i32 %5657, 0
  br i1 %5658, label %5659, label %5675

5659:                                             ; preds = %5654, %5648
  store i32 5, ptr %513, align 4
  %5660 = load i32, ptr %513, align 4
  %5661 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5662 = or i32 %5661, %5660
  store i32 %5662, ptr @movlite_inline_float_exception_flags, align 4
  %5663 = load i32, ptr %526, align 4
  store i32 %5663, ptr %514, align 4
  store i32 255, ptr %515, align 4
  store i32 0, ptr %516, align 4
  %5664 = load i32, ptr %514, align 4
  %5665 = shl i32 %5664, 31
  %5666 = load i32, ptr %515, align 4
  %5667 = shl i32 %5666, 23
  %5668 = add i32 %5665, %5667
  %5669 = load i32, ptr %516, align 4
  %5670 = add i32 %5668, %5669
  %5671 = load i32, ptr %531, align 4
  %5672 = icmp eq i32 %5671, 0
  %5673 = zext i1 %5672 to i32
  %5674 = sub i32 %5670, %5673
  store i32 %5674, ptr %525, align 4
  br label %roundAndPackFloat32.exit194

5675:                                             ; preds = %5654, %5651
  %5676 = load i32, ptr %527, align 4
  %5677 = icmp slt i32 %5676, 0
  br i1 %5677, label %5678, label %5733

5678:                                             ; preds = %5675
  %5679 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %5680 = icmp eq i32 %5679, 1
  br i1 %5680, label %5689, label %5681

5681:                                             ; preds = %5678
  %5682 = load i32, ptr %527, align 4
  %5683 = icmp slt i32 %5682, -1
  br i1 %5683, label %5689, label %5684

5684:                                             ; preds = %5681
  %5685 = load i32, ptr %528, align 4
  %5686 = load i32, ptr %531, align 4
  %5687 = add i32 %5685, %5686
  %5688 = icmp ult i32 %5687, -2147483648
  br label %5689

5689:                                             ; preds = %5684, %5681, %5678
  %5690 = phi i1 [ true, %5681 ], [ true, %5678 ], [ %5688, %5684 ]
  %5691 = zext i1 %5690 to i32
  store i32 %5691, ptr %533, align 4
  %5692 = load i32, ptr %528, align 4
  %5693 = load i32, ptr %527, align 4
  %5694 = sub nsw i32 0, %5693
  store i32 %5692, ptr %517, align 4
  store i32 %5694, ptr %518, align 4
  store ptr %528, ptr %519, align 8
  %5695 = load i32, ptr %518, align 4
  %5696 = icmp eq i32 %5695, 0
  br i1 %5696, label %5697, label %5699

5697:                                             ; preds = %5689
  %5698 = load i32, ptr %517, align 4
  store i32 %5698, ptr %520, align 4
  br label %shift32RightJamming.exit195

5699:                                             ; preds = %5689
  %5700 = load i32, ptr %518, align 4
  %5701 = icmp slt i32 %5700, 32
  br i1 %5701, label %5702, label %5714

5702:                                             ; preds = %5699
  %5703 = load i32, ptr %517, align 4
  %5704 = load i32, ptr %518, align 4
  %5705 = lshr i32 %5703, %5704
  %5706 = load i32, ptr %517, align 4
  %5707 = load i32, ptr %518, align 4
  %5708 = sub nsw i32 0, %5707
  %5709 = and i32 %5708, 31
  %5710 = shl i32 %5706, %5709
  %5711 = icmp ne i32 %5710, 0
  %5712 = zext i1 %5711 to i32
  %5713 = or i32 %5705, %5712
  store i32 %5713, ptr %520, align 4
  br label %5718

5714:                                             ; preds = %5699
  %5715 = load i32, ptr %517, align 4
  %5716 = icmp ne i32 %5715, 0
  %5717 = zext i1 %5716 to i32
  store i32 %5717, ptr %520, align 4
  br label %5718

5718:                                             ; preds = %5714, %5702
  br label %shift32RightJamming.exit195

shift32RightJamming.exit195:                      ; preds = %5697, %5718
  %5719 = load i32, ptr %520, align 4
  %5720 = load ptr, ptr %519, align 8
  store i32 %5719, ptr %5720, align 4
  store i32 0, ptr %527, align 4
  %5721 = load i32, ptr %528, align 4
  %5722 = and i32 %5721, 127
  store i32 %5722, ptr %532, align 4
  %5723 = load i32, ptr %533, align 4
  %5724 = icmp ne i32 %5723, 0
  br i1 %5724, label %5725, label %5732

5725:                                             ; preds = %shift32RightJamming.exit195
  %5726 = load i32, ptr %532, align 4
  %5727 = icmp ne i32 %5726, 0
  br i1 %5727, label %5728, label %5732

5728:                                             ; preds = %5725
  store i32 2, ptr %521, align 4
  %5729 = load i32, ptr %521, align 4
  %5730 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5731 = or i32 %5730, %5729
  store i32 %5731, ptr @movlite_inline_float_exception_flags, align 4
  br label %5732

5732:                                             ; preds = %5728, %5725, %shift32RightJamming.exit195
  br label %5733

5733:                                             ; preds = %5732, %5675
  br label %5734

5734:                                             ; preds = %5733, %5641
  %5735 = load i32, ptr %532, align 4
  %5736 = icmp ne i32 %5735, 0
  br i1 %5736, label %5737, label %5740

5737:                                             ; preds = %5734
  %5738 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5739 = or i32 %5738, 1
  store i32 %5739, ptr @movlite_inline_float_exception_flags, align 4
  br label %5740

5740:                                             ; preds = %5737, %5734
  %5741 = load i32, ptr %528, align 4
  %5742 = load i32, ptr %531, align 4
  %5743 = add i32 %5741, %5742
  %5744 = lshr i32 %5743, 7
  store i32 %5744, ptr %528, align 4
  %5745 = load i32, ptr %532, align 4
  %5746 = xor i32 %5745, 64
  %5747 = icmp eq i32 %5746, 0
  %5748 = zext i1 %5747 to i32
  %5749 = load i32, ptr %530, align 4
  %5750 = and i32 %5748, %5749
  %5751 = xor i32 %5750, -1
  %5752 = load i32, ptr %528, align 4
  %5753 = and i32 %5752, %5751
  store i32 %5753, ptr %528, align 4
  %5754 = load i32, ptr %528, align 4
  %5755 = icmp eq i32 %5754, 0
  br i1 %5755, label %5756, label %5757

5756:                                             ; preds = %5740
  store i32 0, ptr %527, align 4
  br label %5757

5757:                                             ; preds = %5756, %5740
  %5758 = load i32, ptr %526, align 4
  %5759 = load i32, ptr %527, align 4
  %5760 = load i32, ptr %528, align 4
  store i32 %5758, ptr %522, align 4
  store i32 %5759, ptr %523, align 4
  store i32 %5760, ptr %524, align 4
  %5761 = load i32, ptr %522, align 4
  %5762 = shl i32 %5761, 31
  %5763 = load i32, ptr %523, align 4
  %5764 = shl i32 %5763, 23
  %5765 = add i32 %5762, %5764
  %5766 = load i32, ptr %524, align 4
  %5767 = add i32 %5765, %5766
  store i32 %5767, ptr %525, align 4
  br label %roundAndPackFloat32.exit194

roundAndPackFloat32.exit194:                      ; preds = %5659, %5757
  %5768 = load i32, ptr %525, align 4
  store i32 %5768, ptr %534, align 4
  br label %addFloat32Sigs.exit193

addFloat32Sigs.exit193:                           ; preds = %propagateFloat32NaN.exit204, %5251, %propagateFloat32NaN.exit200, %5407, %propagateFloat32NaN.exit196, %5570, %5575, %roundAndPackFloat32.exit194
  %5769 = load i32, ptr %534, align 4
  store i32 %5769, ptr %638, align 4
  br label %float32_add.exit177

5770:                                             ; preds = %float32_mul.exit207
  %5771 = load i32, ptr %639, align 4
  %5772 = load i32, ptr %640, align 4
  %5773 = load i32, ptr %641, align 4
  store i32 %5771, ptr %628, align 4
  store i32 %5772, ptr %629, align 4
  store i32 %5773, ptr %630, align 4
  %5774 = load i32, ptr %628, align 4
  store i32 %5774, ptr %545, align 4
  %5775 = load i32, ptr %545, align 4
  %5776 = and i32 %5775, 8388607
  store i32 %5776, ptr %634, align 4
  %5777 = load i32, ptr %628, align 4
  store i32 %5777, ptr %546, align 4
  %5778 = load i32, ptr %546, align 4
  %5779 = lshr i32 %5778, 23
  %5780 = and i32 %5779, 255
  store i32 %5780, ptr %631, align 4
  %5781 = load i32, ptr %629, align 4
  store i32 %5781, ptr %547, align 4
  %5782 = load i32, ptr %547, align 4
  %5783 = and i32 %5782, 8388607
  store i32 %5783, ptr %635, align 4
  %5784 = load i32, ptr %629, align 4
  store i32 %5784, ptr %548, align 4
  %5785 = load i32, ptr %548, align 4
  %5786 = lshr i32 %5785, 23
  %5787 = and i32 %5786, 255
  store i32 %5787, ptr %632, align 4
  %5788 = load i32, ptr %631, align 4
  %5789 = load i32, ptr %632, align 4
  %5790 = sub nsw i32 %5788, %5789
  store i32 %5790, ptr %637, align 4
  %5791 = load i32, ptr %634, align 4
  %5792 = shl i32 %5791, 7
  store i32 %5792, ptr %634, align 4
  %5793 = load i32, ptr %635, align 4
  %5794 = shl i32 %5793, 7
  store i32 %5794, ptr %635, align 4
  %5795 = load i32, ptr %637, align 4
  %5796 = icmp slt i32 0, %5795
  br i1 %5796, label %5797, label %5800

5797:                                             ; preds = %5770
  %5798 = load i32, ptr %631, align 4
  %5799 = icmp eq i32 %5798, 255
  br i1 %5799, label %6116, label %6227

5800:                                             ; preds = %5770
  %5801 = load i32, ptr %637, align 4
  %5802 = icmp slt i32 %5801, 0
  br i1 %5802, label %5803, label %5806

5803:                                             ; preds = %5800
  %5804 = load i32, ptr %632, align 4
  %5805 = icmp eq i32 %5804, 255
  br i1 %5805, label %5949, label %6068

5806:                                             ; preds = %5800
  %5807 = load i32, ptr %631, align 4
  %5808 = icmp eq i32 %5807, 255
  br i1 %5808, label %5809, label %5924

5809:                                             ; preds = %5806
  %5810 = load i32, ptr %634, align 4
  %5811 = load i32, ptr %635, align 4
  %5812 = or i32 %5810, %5811
  %5813 = icmp ne i32 %5812, 0
  br i1 %5813, label %5814, label %5920

5814:                                             ; preds = %5809
  %5815 = load i32, ptr %628, align 4
  %5816 = load i32, ptr %629, align 4
  store i32 %5815, ptr %555, align 4
  store i32 %5816, ptr %556, align 4
  %5817 = load i32, ptr %555, align 4
  store i32 %5817, ptr %549, align 4
  %5818 = load i32, ptr %549, align 4
  %5819 = shl i32 %5818, 1
  %5820 = icmp ult i32 -16777216, %5819
  %5821 = zext i1 %5820 to i32
  store i32 %5821, ptr %557, align 4
  %5822 = load i32, ptr %555, align 4
  store i32 %5822, ptr %550, align 4
  %5823 = load i32, ptr %550, align 4
  %5824 = lshr i32 %5823, 22
  %5825 = and i32 %5824, 511
  %5826 = icmp eq i32 %5825, 510
  br i1 %5826, label %5827, label %float32_is_signaling_nan.exit192

5827:                                             ; preds = %5814
  %5828 = load i32, ptr %550, align 4
  %5829 = and i32 %5828, 4194303
  %5830 = icmp ne i32 %5829, 0
  br label %float32_is_signaling_nan.exit192

float32_is_signaling_nan.exit192:                 ; preds = %5814, %5827
  %5831 = phi i1 [ false, %5814 ], [ %5830, %5827 ]
  %5832 = zext i1 %5831 to i32
  store i32 %5832, ptr %558, align 4
  %5833 = load i32, ptr %556, align 4
  store i32 %5833, ptr %551, align 4
  %5834 = load i32, ptr %551, align 4
  %5835 = shl i32 %5834, 1
  %5836 = icmp ult i32 -16777216, %5835
  %5837 = zext i1 %5836 to i32
  store i32 %5837, ptr %559, align 4
  %5838 = load i32, ptr %556, align 4
  store i32 %5838, ptr %552, align 4
  %5839 = load i32, ptr %552, align 4
  %5840 = lshr i32 %5839, 22
  %5841 = and i32 %5840, 511
  %5842 = icmp eq i32 %5841, 510
  br i1 %5842, label %5843, label %float32_is_signaling_nan.exit191

5843:                                             ; preds = %float32_is_signaling_nan.exit192
  %5844 = load i32, ptr %552, align 4
  %5845 = and i32 %5844, 4194303
  %5846 = icmp ne i32 %5845, 0
  br label %float32_is_signaling_nan.exit191

float32_is_signaling_nan.exit191:                 ; preds = %float32_is_signaling_nan.exit192, %5843
  %5847 = phi i1 [ false, %float32_is_signaling_nan.exit192 ], [ %5846, %5843 ]
  %5848 = zext i1 %5847 to i32
  store i32 %5848, ptr %560, align 4
  %5849 = load i32, ptr %555, align 4
  %5850 = or i32 %5849, 4194304
  store i32 %5850, ptr %555, align 4
  %5851 = load i32, ptr %556, align 4
  %5852 = or i32 %5851, 4194304
  store i32 %5852, ptr %556, align 4
  %5853 = load i32, ptr %558, align 4
  %5854 = load i32, ptr %560, align 4
  %5855 = or i32 %5853, %5854
  %5856 = icmp ne i32 %5855, 0
  br i1 %5856, label %5857, label %5861

5857:                                             ; preds = %float32_is_signaling_nan.exit191
  store i32 16, ptr %553, align 4
  %5858 = load i32, ptr %553, align 4
  %5859 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5860 = or i32 %5859, %5858
  store i32 %5860, ptr @movlite_inline_float_exception_flags, align 4
  br label %5861

5861:                                             ; preds = %5857, %float32_is_signaling_nan.exit191
  %5862 = load i32, ptr %558, align 4
  %5863 = icmp ne i32 %5862, 0
  br i1 %5863, label %5864, label %5877

5864:                                             ; preds = %5861
  %5865 = load i32, ptr %560, align 4
  %5866 = icmp ne i32 %5865, 0
  br i1 %5866, label %5867, label %5868

5867:                                             ; preds = %5864
  br label %5891

5868:                                             ; preds = %5864
  %5869 = load i32, ptr %559, align 4
  %5870 = icmp ne i32 %5869, 0
  br i1 %5870, label %5871, label %5873

5871:                                             ; preds = %5868
  %5872 = load i32, ptr %556, align 4
  br label %5875

5873:                                             ; preds = %5868
  %5874 = load i32, ptr %555, align 4
  br label %5875

5875:                                             ; preds = %5873, %5871
  %5876 = phi i32 [ %5872, %5871 ], [ %5874, %5873 ]
  store i32 %5876, ptr %554, align 4
  br label %propagateFloat32NaN.exit190

5877:                                             ; preds = %5861
  %5878 = load i32, ptr %557, align 4
  %5879 = icmp ne i32 %5878, 0
  br i1 %5879, label %5880, label %5917

5880:                                             ; preds = %5877
  %5881 = load i32, ptr %560, align 4
  %5882 = load i32, ptr %559, align 4
  %5883 = icmp ne i32 %5882, 0
  %5884 = xor i1 %5883, true
  %5885 = zext i1 %5884 to i32
  %5886 = or i32 %5881, %5885
  %5887 = icmp ne i32 %5886, 0
  br i1 %5887, label %5888, label %5890

5888:                                             ; preds = %5880
  %5889 = load i32, ptr %555, align 4
  store i32 %5889, ptr %554, align 4
  br label %propagateFloat32NaN.exit190

5890:                                             ; preds = %5880
  br label %5891

5891:                                             ; preds = %5890, %5867
  %5892 = load i32, ptr %555, align 4
  %5893 = shl i32 %5892, 1
  %5894 = load i32, ptr %556, align 4
  %5895 = shl i32 %5894, 1
  %5896 = icmp ult i32 %5893, %5895
  br i1 %5896, label %5897, label %5899

5897:                                             ; preds = %5891
  %5898 = load i32, ptr %556, align 4
  store i32 %5898, ptr %554, align 4
  br label %propagateFloat32NaN.exit190

5899:                                             ; preds = %5891
  %5900 = load i32, ptr %556, align 4
  %5901 = shl i32 %5900, 1
  %5902 = load i32, ptr %555, align 4
  %5903 = shl i32 %5902, 1
  %5904 = icmp ult i32 %5901, %5903
  br i1 %5904, label %5905, label %5907

5905:                                             ; preds = %5899
  %5906 = load i32, ptr %555, align 4
  store i32 %5906, ptr %554, align 4
  br label %propagateFloat32NaN.exit190

5907:                                             ; preds = %5899
  %5908 = load i32, ptr %555, align 4
  %5909 = load i32, ptr %556, align 4
  %5910 = icmp ult i32 %5908, %5909
  br i1 %5910, label %5911, label %5913

5911:                                             ; preds = %5907
  %5912 = load i32, ptr %555, align 4
  br label %5915

5913:                                             ; preds = %5907
  %5914 = load i32, ptr %556, align 4
  br label %5915

5915:                                             ; preds = %5913, %5911
  %5916 = phi i32 [ %5912, %5911 ], [ %5914, %5913 ]
  store i32 %5916, ptr %554, align 4
  br label %propagateFloat32NaN.exit190

5917:                                             ; preds = %5877
  %5918 = load i32, ptr %556, align 4
  store i32 %5918, ptr %554, align 4
  br label %propagateFloat32NaN.exit190

propagateFloat32NaN.exit190:                      ; preds = %5875, %5888, %5897, %5905, %5915, %5917
  %5919 = load i32, ptr %554, align 4
  store i32 %5919, ptr %627, align 4
  br label %subFloat32Sigs.exit178

5920:                                             ; preds = %5809
  store i32 16, ptr %561, align 4
  %5921 = load i32, ptr %561, align 4
  %5922 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5923 = or i32 %5922, %5921
  store i32 %5923, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %627, align 4
  br label %subFloat32Sigs.exit178

5924:                                             ; preds = %5806
  %5925 = load i32, ptr %631, align 4
  %5926 = icmp eq i32 %5925, 0
  br i1 %5926, label %5927, label %5928

5927:                                             ; preds = %5924
  store i32 1, ptr %631, align 4
  store i32 1, ptr %632, align 4
  br label %5928

5928:                                             ; preds = %5927, %5924
  %5929 = load i32, ptr %635, align 4
  %5930 = load i32, ptr %634, align 4
  %5931 = icmp ult i32 %5929, %5930
  br i1 %5931, label %5932, label %5933

5932:                                             ; preds = %5928
  br label %6267

5933:                                             ; preds = %5928
  %5934 = load i32, ptr %634, align 4
  %5935 = load i32, ptr %635, align 4
  %5936 = icmp ult i32 %5934, %5935
  br i1 %5936, label %5937, label %5938

5937:                                             ; preds = %5933
  br label %6109

5938:                                             ; preds = %5933
  %5939 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  %5940 = icmp eq i32 %5939, 2
  %5941 = zext i1 %5940 to i32
  store i32 %5941, ptr %562, align 4
  store i32 0, ptr %563, align 4
  store i32 0, ptr %564, align 4
  %5942 = load i32, ptr %562, align 4
  %5943 = shl i32 %5942, 31
  %5944 = load i32, ptr %563, align 4
  %5945 = shl i32 %5944, 23
  %5946 = add i32 %5943, %5945
  %5947 = load i32, ptr %564, align 4
  %5948 = add i32 %5946, %5947
  store i32 %5948, ptr %627, align 4
  br label %subFloat32Sigs.exit178

5949:                                             ; preds = %5803
  %5950 = load i32, ptr %635, align 4
  %5951 = icmp ne i32 %5950, 0
  br i1 %5951, label %5952, label %6058

5952:                                             ; preds = %5949
  %5953 = load i32, ptr %628, align 4
  %5954 = load i32, ptr %629, align 4
  store i32 %5953, ptr %571, align 4
  store i32 %5954, ptr %572, align 4
  %5955 = load i32, ptr %571, align 4
  store i32 %5955, ptr %565, align 4
  %5956 = load i32, ptr %565, align 4
  %5957 = shl i32 %5956, 1
  %5958 = icmp ult i32 -16777216, %5957
  %5959 = zext i1 %5958 to i32
  store i32 %5959, ptr %573, align 4
  %5960 = load i32, ptr %571, align 4
  store i32 %5960, ptr %566, align 4
  %5961 = load i32, ptr %566, align 4
  %5962 = lshr i32 %5961, 22
  %5963 = and i32 %5962, 511
  %5964 = icmp eq i32 %5963, 510
  br i1 %5964, label %5965, label %float32_is_signaling_nan.exit189

5965:                                             ; preds = %5952
  %5966 = load i32, ptr %566, align 4
  %5967 = and i32 %5966, 4194303
  %5968 = icmp ne i32 %5967, 0
  br label %float32_is_signaling_nan.exit189

float32_is_signaling_nan.exit189:                 ; preds = %5952, %5965
  %5969 = phi i1 [ false, %5952 ], [ %5968, %5965 ]
  %5970 = zext i1 %5969 to i32
  store i32 %5970, ptr %574, align 4
  %5971 = load i32, ptr %572, align 4
  store i32 %5971, ptr %567, align 4
  %5972 = load i32, ptr %567, align 4
  %5973 = shl i32 %5972, 1
  %5974 = icmp ult i32 -16777216, %5973
  %5975 = zext i1 %5974 to i32
  store i32 %5975, ptr %575, align 4
  %5976 = load i32, ptr %572, align 4
  store i32 %5976, ptr %568, align 4
  %5977 = load i32, ptr %568, align 4
  %5978 = lshr i32 %5977, 22
  %5979 = and i32 %5978, 511
  %5980 = icmp eq i32 %5979, 510
  br i1 %5980, label %5981, label %float32_is_signaling_nan.exit188

5981:                                             ; preds = %float32_is_signaling_nan.exit189
  %5982 = load i32, ptr %568, align 4
  %5983 = and i32 %5982, 4194303
  %5984 = icmp ne i32 %5983, 0
  br label %float32_is_signaling_nan.exit188

float32_is_signaling_nan.exit188:                 ; preds = %float32_is_signaling_nan.exit189, %5981
  %5985 = phi i1 [ false, %float32_is_signaling_nan.exit189 ], [ %5984, %5981 ]
  %5986 = zext i1 %5985 to i32
  store i32 %5986, ptr %576, align 4
  %5987 = load i32, ptr %571, align 4
  %5988 = or i32 %5987, 4194304
  store i32 %5988, ptr %571, align 4
  %5989 = load i32, ptr %572, align 4
  %5990 = or i32 %5989, 4194304
  store i32 %5990, ptr %572, align 4
  %5991 = load i32, ptr %574, align 4
  %5992 = load i32, ptr %576, align 4
  %5993 = or i32 %5991, %5992
  %5994 = icmp ne i32 %5993, 0
  br i1 %5994, label %5995, label %5999

5995:                                             ; preds = %float32_is_signaling_nan.exit188
  store i32 16, ptr %569, align 4
  %5996 = load i32, ptr %569, align 4
  %5997 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %5998 = or i32 %5997, %5996
  store i32 %5998, ptr @movlite_inline_float_exception_flags, align 4
  br label %5999

5999:                                             ; preds = %5995, %float32_is_signaling_nan.exit188
  %6000 = load i32, ptr %574, align 4
  %6001 = icmp ne i32 %6000, 0
  br i1 %6001, label %6002, label %6015

6002:                                             ; preds = %5999
  %6003 = load i32, ptr %576, align 4
  %6004 = icmp ne i32 %6003, 0
  br i1 %6004, label %6005, label %6006

6005:                                             ; preds = %6002
  br label %6029

6006:                                             ; preds = %6002
  %6007 = load i32, ptr %575, align 4
  %6008 = icmp ne i32 %6007, 0
  br i1 %6008, label %6009, label %6011

6009:                                             ; preds = %6006
  %6010 = load i32, ptr %572, align 4
  br label %6013

6011:                                             ; preds = %6006
  %6012 = load i32, ptr %571, align 4
  br label %6013

6013:                                             ; preds = %6011, %6009
  %6014 = phi i32 [ %6010, %6009 ], [ %6012, %6011 ]
  store i32 %6014, ptr %570, align 4
  br label %propagateFloat32NaN.exit187

6015:                                             ; preds = %5999
  %6016 = load i32, ptr %573, align 4
  %6017 = icmp ne i32 %6016, 0
  br i1 %6017, label %6018, label %6055

6018:                                             ; preds = %6015
  %6019 = load i32, ptr %576, align 4
  %6020 = load i32, ptr %575, align 4
  %6021 = icmp ne i32 %6020, 0
  %6022 = xor i1 %6021, true
  %6023 = zext i1 %6022 to i32
  %6024 = or i32 %6019, %6023
  %6025 = icmp ne i32 %6024, 0
  br i1 %6025, label %6026, label %6028

6026:                                             ; preds = %6018
  %6027 = load i32, ptr %571, align 4
  store i32 %6027, ptr %570, align 4
  br label %propagateFloat32NaN.exit187

6028:                                             ; preds = %6018
  br label %6029

6029:                                             ; preds = %6028, %6005
  %6030 = load i32, ptr %571, align 4
  %6031 = shl i32 %6030, 1
  %6032 = load i32, ptr %572, align 4
  %6033 = shl i32 %6032, 1
  %6034 = icmp ult i32 %6031, %6033
  br i1 %6034, label %6035, label %6037

6035:                                             ; preds = %6029
  %6036 = load i32, ptr %572, align 4
  store i32 %6036, ptr %570, align 4
  br label %propagateFloat32NaN.exit187

6037:                                             ; preds = %6029
  %6038 = load i32, ptr %572, align 4
  %6039 = shl i32 %6038, 1
  %6040 = load i32, ptr %571, align 4
  %6041 = shl i32 %6040, 1
  %6042 = icmp ult i32 %6039, %6041
  br i1 %6042, label %6043, label %6045

6043:                                             ; preds = %6037
  %6044 = load i32, ptr %571, align 4
  store i32 %6044, ptr %570, align 4
  br label %propagateFloat32NaN.exit187

6045:                                             ; preds = %6037
  %6046 = load i32, ptr %571, align 4
  %6047 = load i32, ptr %572, align 4
  %6048 = icmp ult i32 %6046, %6047
  br i1 %6048, label %6049, label %6051

6049:                                             ; preds = %6045
  %6050 = load i32, ptr %571, align 4
  br label %6053

6051:                                             ; preds = %6045
  %6052 = load i32, ptr %572, align 4
  br label %6053

6053:                                             ; preds = %6051, %6049
  %6054 = phi i32 [ %6050, %6049 ], [ %6052, %6051 ]
  store i32 %6054, ptr %570, align 4
  br label %propagateFloat32NaN.exit187

6055:                                             ; preds = %6015
  %6056 = load i32, ptr %572, align 4
  store i32 %6056, ptr %570, align 4
  br label %propagateFloat32NaN.exit187

propagateFloat32NaN.exit187:                      ; preds = %6013, %6026, %6035, %6043, %6053, %6055
  %6057 = load i32, ptr %570, align 4
  store i32 %6057, ptr %627, align 4
  br label %subFloat32Sigs.exit178

6058:                                             ; preds = %5949
  %6059 = load i32, ptr %630, align 4
  %6060 = xor i32 %6059, 1
  store i32 %6060, ptr %577, align 4
  store i32 255, ptr %578, align 4
  store i32 0, ptr %579, align 4
  %6061 = load i32, ptr %577, align 4
  %6062 = shl i32 %6061, 31
  %6063 = load i32, ptr %578, align 4
  %6064 = shl i32 %6063, 23
  %6065 = add i32 %6062, %6064
  %6066 = load i32, ptr %579, align 4
  %6067 = add i32 %6065, %6066
  store i32 %6067, ptr %627, align 4
  br label %subFloat32Sigs.exit178

6068:                                             ; preds = %5803
  %6069 = load i32, ptr %631, align 4
  %6070 = icmp eq i32 %6069, 0
  br i1 %6070, label %6071, label %6074

6071:                                             ; preds = %6068
  %6072 = load i32, ptr %637, align 4
  %6073 = add nsw i32 %6072, 1
  store i32 %6073, ptr %637, align 4
  br label %6077

6074:                                             ; preds = %6068
  %6075 = load i32, ptr %634, align 4
  %6076 = or i32 %6075, 1073741824
  store i32 %6076, ptr %634, align 4
  br label %6077

6077:                                             ; preds = %6074, %6071
  %6078 = load i32, ptr %634, align 4
  %6079 = load i32, ptr %637, align 4
  %6080 = sub nsw i32 0, %6079
  store i32 %6078, ptr %580, align 4
  store i32 %6080, ptr %581, align 4
  store ptr %634, ptr %582, align 8
  %6081 = load i32, ptr %581, align 4
  %6082 = icmp eq i32 %6081, 0
  br i1 %6082, label %6083, label %6085

6083:                                             ; preds = %6077
  %6084 = load i32, ptr %580, align 4
  store i32 %6084, ptr %583, align 4
  br label %shift32RightJamming.exit186

6085:                                             ; preds = %6077
  %6086 = load i32, ptr %581, align 4
  %6087 = icmp slt i32 %6086, 32
  br i1 %6087, label %6088, label %6100

6088:                                             ; preds = %6085
  %6089 = load i32, ptr %580, align 4
  %6090 = load i32, ptr %581, align 4
  %6091 = lshr i32 %6089, %6090
  %6092 = load i32, ptr %580, align 4
  %6093 = load i32, ptr %581, align 4
  %6094 = sub nsw i32 0, %6093
  %6095 = and i32 %6094, 31
  %6096 = shl i32 %6092, %6095
  %6097 = icmp ne i32 %6096, 0
  %6098 = zext i1 %6097 to i32
  %6099 = or i32 %6091, %6098
  store i32 %6099, ptr %583, align 4
  br label %6104

6100:                                             ; preds = %6085
  %6101 = load i32, ptr %580, align 4
  %6102 = icmp ne i32 %6101, 0
  %6103 = zext i1 %6102 to i32
  store i32 %6103, ptr %583, align 4
  br label %6104

6104:                                             ; preds = %6100, %6088
  br label %shift32RightJamming.exit186

shift32RightJamming.exit186:                      ; preds = %6083, %6104
  %6105 = load i32, ptr %583, align 4
  %6106 = load ptr, ptr %582, align 8
  store i32 %6105, ptr %6106, align 4
  %6107 = load i32, ptr %635, align 4
  %6108 = or i32 %6107, 1073741824
  store i32 %6108, ptr %635, align 4
  br label %6109

6109:                                             ; preds = %shift32RightJamming.exit186, %5937
  %6110 = load i32, ptr %635, align 4
  %6111 = load i32, ptr %634, align 4
  %6112 = sub i32 %6110, %6111
  store i32 %6112, ptr %636, align 4
  %6113 = load i32, ptr %632, align 4
  store i32 %6113, ptr %633, align 4
  %6114 = load i32, ptr %630, align 4
  %6115 = xor i32 %6114, 1
  store i32 %6115, ptr %630, align 4
  br label %6272

6116:                                             ; preds = %5797
  %6117 = load i32, ptr %634, align 4
  %6118 = icmp ne i32 %6117, 0
  br i1 %6118, label %6119, label %6225

6119:                                             ; preds = %6116
  %6120 = load i32, ptr %628, align 4
  %6121 = load i32, ptr %629, align 4
  store i32 %6120, ptr %590, align 4
  store i32 %6121, ptr %591, align 4
  %6122 = load i32, ptr %590, align 4
  store i32 %6122, ptr %584, align 4
  %6123 = load i32, ptr %584, align 4
  %6124 = shl i32 %6123, 1
  %6125 = icmp ult i32 -16777216, %6124
  %6126 = zext i1 %6125 to i32
  store i32 %6126, ptr %592, align 4
  %6127 = load i32, ptr %590, align 4
  store i32 %6127, ptr %585, align 4
  %6128 = load i32, ptr %585, align 4
  %6129 = lshr i32 %6128, 22
  %6130 = and i32 %6129, 511
  %6131 = icmp eq i32 %6130, 510
  br i1 %6131, label %6132, label %float32_is_signaling_nan.exit185

6132:                                             ; preds = %6119
  %6133 = load i32, ptr %585, align 4
  %6134 = and i32 %6133, 4194303
  %6135 = icmp ne i32 %6134, 0
  br label %float32_is_signaling_nan.exit185

float32_is_signaling_nan.exit185:                 ; preds = %6119, %6132
  %6136 = phi i1 [ false, %6119 ], [ %6135, %6132 ]
  %6137 = zext i1 %6136 to i32
  store i32 %6137, ptr %593, align 4
  %6138 = load i32, ptr %591, align 4
  store i32 %6138, ptr %586, align 4
  %6139 = load i32, ptr %586, align 4
  %6140 = shl i32 %6139, 1
  %6141 = icmp ult i32 -16777216, %6140
  %6142 = zext i1 %6141 to i32
  store i32 %6142, ptr %594, align 4
  %6143 = load i32, ptr %591, align 4
  store i32 %6143, ptr %587, align 4
  %6144 = load i32, ptr %587, align 4
  %6145 = lshr i32 %6144, 22
  %6146 = and i32 %6145, 511
  %6147 = icmp eq i32 %6146, 510
  br i1 %6147, label %6148, label %float32_is_signaling_nan.exit184

6148:                                             ; preds = %float32_is_signaling_nan.exit185
  %6149 = load i32, ptr %587, align 4
  %6150 = and i32 %6149, 4194303
  %6151 = icmp ne i32 %6150, 0
  br label %float32_is_signaling_nan.exit184

float32_is_signaling_nan.exit184:                 ; preds = %float32_is_signaling_nan.exit185, %6148
  %6152 = phi i1 [ false, %float32_is_signaling_nan.exit185 ], [ %6151, %6148 ]
  %6153 = zext i1 %6152 to i32
  store i32 %6153, ptr %595, align 4
  %6154 = load i32, ptr %590, align 4
  %6155 = or i32 %6154, 4194304
  store i32 %6155, ptr %590, align 4
  %6156 = load i32, ptr %591, align 4
  %6157 = or i32 %6156, 4194304
  store i32 %6157, ptr %591, align 4
  %6158 = load i32, ptr %593, align 4
  %6159 = load i32, ptr %595, align 4
  %6160 = or i32 %6158, %6159
  %6161 = icmp ne i32 %6160, 0
  br i1 %6161, label %6162, label %6166

6162:                                             ; preds = %float32_is_signaling_nan.exit184
  store i32 16, ptr %588, align 4
  %6163 = load i32, ptr %588, align 4
  %6164 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6165 = or i32 %6164, %6163
  store i32 %6165, ptr @movlite_inline_float_exception_flags, align 4
  br label %6166

6166:                                             ; preds = %6162, %float32_is_signaling_nan.exit184
  %6167 = load i32, ptr %593, align 4
  %6168 = icmp ne i32 %6167, 0
  br i1 %6168, label %6169, label %6182

6169:                                             ; preds = %6166
  %6170 = load i32, ptr %595, align 4
  %6171 = icmp ne i32 %6170, 0
  br i1 %6171, label %6172, label %6173

6172:                                             ; preds = %6169
  br label %6196

6173:                                             ; preds = %6169
  %6174 = load i32, ptr %594, align 4
  %6175 = icmp ne i32 %6174, 0
  br i1 %6175, label %6176, label %6178

6176:                                             ; preds = %6173
  %6177 = load i32, ptr %591, align 4
  br label %6180

6178:                                             ; preds = %6173
  %6179 = load i32, ptr %590, align 4
  br label %6180

6180:                                             ; preds = %6178, %6176
  %6181 = phi i32 [ %6177, %6176 ], [ %6179, %6178 ]
  store i32 %6181, ptr %589, align 4
  br label %propagateFloat32NaN.exit183

6182:                                             ; preds = %6166
  %6183 = load i32, ptr %592, align 4
  %6184 = icmp ne i32 %6183, 0
  br i1 %6184, label %6185, label %6222

6185:                                             ; preds = %6182
  %6186 = load i32, ptr %595, align 4
  %6187 = load i32, ptr %594, align 4
  %6188 = icmp ne i32 %6187, 0
  %6189 = xor i1 %6188, true
  %6190 = zext i1 %6189 to i32
  %6191 = or i32 %6186, %6190
  %6192 = icmp ne i32 %6191, 0
  br i1 %6192, label %6193, label %6195

6193:                                             ; preds = %6185
  %6194 = load i32, ptr %590, align 4
  store i32 %6194, ptr %589, align 4
  br label %propagateFloat32NaN.exit183

6195:                                             ; preds = %6185
  br label %6196

6196:                                             ; preds = %6195, %6172
  %6197 = load i32, ptr %590, align 4
  %6198 = shl i32 %6197, 1
  %6199 = load i32, ptr %591, align 4
  %6200 = shl i32 %6199, 1
  %6201 = icmp ult i32 %6198, %6200
  br i1 %6201, label %6202, label %6204

6202:                                             ; preds = %6196
  %6203 = load i32, ptr %591, align 4
  store i32 %6203, ptr %589, align 4
  br label %propagateFloat32NaN.exit183

6204:                                             ; preds = %6196
  %6205 = load i32, ptr %591, align 4
  %6206 = shl i32 %6205, 1
  %6207 = load i32, ptr %590, align 4
  %6208 = shl i32 %6207, 1
  %6209 = icmp ult i32 %6206, %6208
  br i1 %6209, label %6210, label %6212

6210:                                             ; preds = %6204
  %6211 = load i32, ptr %590, align 4
  store i32 %6211, ptr %589, align 4
  br label %propagateFloat32NaN.exit183

6212:                                             ; preds = %6204
  %6213 = load i32, ptr %590, align 4
  %6214 = load i32, ptr %591, align 4
  %6215 = icmp ult i32 %6213, %6214
  br i1 %6215, label %6216, label %6218

6216:                                             ; preds = %6212
  %6217 = load i32, ptr %590, align 4
  br label %6220

6218:                                             ; preds = %6212
  %6219 = load i32, ptr %591, align 4
  br label %6220

6220:                                             ; preds = %6218, %6216
  %6221 = phi i32 [ %6217, %6216 ], [ %6219, %6218 ]
  store i32 %6221, ptr %589, align 4
  br label %propagateFloat32NaN.exit183

6222:                                             ; preds = %6182
  %6223 = load i32, ptr %591, align 4
  store i32 %6223, ptr %589, align 4
  br label %propagateFloat32NaN.exit183

propagateFloat32NaN.exit183:                      ; preds = %6180, %6193, %6202, %6210, %6220, %6222
  %6224 = load i32, ptr %589, align 4
  store i32 %6224, ptr %627, align 4
  br label %subFloat32Sigs.exit178

6225:                                             ; preds = %6116
  %6226 = load i32, ptr %628, align 4
  store i32 %6226, ptr %627, align 4
  br label %subFloat32Sigs.exit178

6227:                                             ; preds = %5797
  %6228 = load i32, ptr %632, align 4
  %6229 = icmp eq i32 %6228, 0
  br i1 %6229, label %6230, label %6233

6230:                                             ; preds = %6227
  %6231 = load i32, ptr %637, align 4
  %6232 = add nsw i32 %6231, -1
  store i32 %6232, ptr %637, align 4
  br label %6236

6233:                                             ; preds = %6227
  %6234 = load i32, ptr %635, align 4
  %6235 = or i32 %6234, 1073741824
  store i32 %6235, ptr %635, align 4
  br label %6236

6236:                                             ; preds = %6233, %6230
  %6237 = load i32, ptr %635, align 4
  %6238 = load i32, ptr %637, align 4
  store i32 %6237, ptr %596, align 4
  store i32 %6238, ptr %597, align 4
  store ptr %635, ptr %598, align 8
  %6239 = load i32, ptr %597, align 4
  %6240 = icmp eq i32 %6239, 0
  br i1 %6240, label %6241, label %6243

6241:                                             ; preds = %6236
  %6242 = load i32, ptr %596, align 4
  store i32 %6242, ptr %599, align 4
  br label %shift32RightJamming.exit182

6243:                                             ; preds = %6236
  %6244 = load i32, ptr %597, align 4
  %6245 = icmp slt i32 %6244, 32
  br i1 %6245, label %6246, label %6258

6246:                                             ; preds = %6243
  %6247 = load i32, ptr %596, align 4
  %6248 = load i32, ptr %597, align 4
  %6249 = lshr i32 %6247, %6248
  %6250 = load i32, ptr %596, align 4
  %6251 = load i32, ptr %597, align 4
  %6252 = sub nsw i32 0, %6251
  %6253 = and i32 %6252, 31
  %6254 = shl i32 %6250, %6253
  %6255 = icmp ne i32 %6254, 0
  %6256 = zext i1 %6255 to i32
  %6257 = or i32 %6249, %6256
  store i32 %6257, ptr %599, align 4
  br label %6262

6258:                                             ; preds = %6243
  %6259 = load i32, ptr %596, align 4
  %6260 = icmp ne i32 %6259, 0
  %6261 = zext i1 %6260 to i32
  store i32 %6261, ptr %599, align 4
  br label %6262

6262:                                             ; preds = %6258, %6246
  br label %shift32RightJamming.exit182

shift32RightJamming.exit182:                      ; preds = %6241, %6262
  %6263 = load i32, ptr %599, align 4
  %6264 = load ptr, ptr %598, align 8
  store i32 %6263, ptr %6264, align 4
  %6265 = load i32, ptr %634, align 4
  %6266 = or i32 %6265, 1073741824
  store i32 %6266, ptr %634, align 4
  br label %6267

6267:                                             ; preds = %shift32RightJamming.exit182, %5932
  %6268 = load i32, ptr %634, align 4
  %6269 = load i32, ptr %635, align 4
  %6270 = sub i32 %6268, %6269
  store i32 %6270, ptr %636, align 4
  %6271 = load i32, ptr %631, align 4
  store i32 %6271, ptr %633, align 4
  br label %6272

6272:                                             ; preds = %6267, %6109
  %6273 = load i32, ptr %633, align 4
  %6274 = add nsw i32 %6273, -1
  store i32 %6274, ptr %633, align 4
  %6275 = load i32, ptr %630, align 4
  %6276 = load i32, ptr %633, align 4
  %6277 = load i32, ptr %636, align 4
  store i32 %6275, ptr %623, align 4
  store i32 %6276, ptr %624, align 4
  store i32 %6277, ptr %625, align 4
  %6278 = load i32, ptr %625, align 4
  store i32 %6278, ptr %600, align 4
  store i32 0, ptr %601, align 4
  %6279 = load i32, ptr %600, align 4
  %6280 = icmp ult i32 %6279, 65536
  br i1 %6280, label %6281, label %6286

6281:                                             ; preds = %6272
  %6282 = load i32, ptr %601, align 4
  %6283 = add nsw i32 %6282, 16
  store i32 %6283, ptr %601, align 4
  %6284 = load i32, ptr %600, align 4
  %6285 = shl i32 %6284, 16
  store i32 %6285, ptr %600, align 4
  br label %6286

6286:                                             ; preds = %6281, %6272
  %6287 = load i32, ptr %600, align 4
  %6288 = icmp ult i32 %6287, 16777216
  br i1 %6288, label %6289, label %countLeadingZeros32.exit181

6289:                                             ; preds = %6286
  %6290 = load i32, ptr %601, align 4
  %6291 = add nsw i32 %6290, 8
  store i32 %6291, ptr %601, align 4
  %6292 = load i32, ptr %600, align 4
  %6293 = shl i32 %6292, 8
  store i32 %6293, ptr %600, align 4
  br label %countLeadingZeros32.exit181

countLeadingZeros32.exit181:                      ; preds = %6286, %6289
  %6294 = load i32, ptr %600, align 4
  %6295 = lshr i32 %6294, 24
  %6296 = zext i32 %6295 to i64
  %6297 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %6296
  %6298 = load i32, ptr %6297, align 4
  %6299 = load i32, ptr %601, align 4
  %6300 = add nsw i32 %6299, %6298
  store i32 %6300, ptr %601, align 4
  %6301 = load i32, ptr %601, align 4
  %6302 = sub nsw i32 %6301, 1
  store i32 %6302, ptr %626, align 4
  %6303 = load i32, ptr %623, align 4
  %6304 = load i32, ptr %624, align 4
  %6305 = load i32, ptr %626, align 4
  %6306 = sub nsw i32 %6304, %6305
  %6307 = load i32, ptr %625, align 4
  %6308 = load i32, ptr %626, align 4
  %6309 = shl i32 %6307, %6308
  store i32 %6303, ptr %615, align 4
  store i32 %6306, ptr %616, align 4
  store i32 %6309, ptr %617, align 4
  %6310 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %6310, ptr %618, align 4
  %6311 = load i32, ptr %618, align 4
  %6312 = icmp eq i32 %6311, 0
  %6313 = zext i1 %6312 to i32
  store i32 %6313, ptr %619, align 4
  store i32 64, ptr %620, align 4
  %6314 = load i32, ptr %619, align 4
  %6315 = icmp ne i32 %6314, 0
  br i1 %6315, label %6335, label %6316

6316:                                             ; preds = %countLeadingZeros32.exit181
  %6317 = load i32, ptr %618, align 4
  %6318 = icmp eq i32 %6317, 1
  br i1 %6318, label %6319, label %6320

6319:                                             ; preds = %6316
  store i32 0, ptr %620, align 4
  br label %6334

6320:                                             ; preds = %6316
  store i32 127, ptr %620, align 4
  %6321 = load i32, ptr %615, align 4
  %6322 = icmp ne i32 %6321, 0
  br i1 %6322, label %6323, label %6328

6323:                                             ; preds = %6320
  %6324 = load i32, ptr %618, align 4
  %6325 = icmp eq i32 %6324, 3
  br i1 %6325, label %6326, label %6327

6326:                                             ; preds = %6323
  store i32 0, ptr %620, align 4
  br label %6327

6327:                                             ; preds = %6326, %6323
  br label %6333

6328:                                             ; preds = %6320
  %6329 = load i32, ptr %618, align 4
  %6330 = icmp eq i32 %6329, 2
  br i1 %6330, label %6331, label %6332

6331:                                             ; preds = %6328
  store i32 0, ptr %620, align 4
  br label %6332

6332:                                             ; preds = %6331, %6328
  br label %6333

6333:                                             ; preds = %6332, %6327
  br label %6334

6334:                                             ; preds = %6333, %6319
  br label %6335

6335:                                             ; preds = %6334, %countLeadingZeros32.exit181
  %6336 = load i32, ptr %617, align 4
  %6337 = and i32 %6336, 127
  store i32 %6337, ptr %621, align 4
  %6338 = load i32, ptr %616, align 4
  %6339 = trunc i32 %6338 to i16
  %6340 = zext i16 %6339 to i32
  %6341 = icmp sle i32 253, %6340
  br i1 %6341, label %6342, label %6428

6342:                                             ; preds = %6335
  %6343 = load i32, ptr %616, align 4
  %6344 = icmp slt i32 253, %6343
  br i1 %6344, label %6353, label %6345

6345:                                             ; preds = %6342
  %6346 = load i32, ptr %616, align 4
  %6347 = icmp eq i32 %6346, 253
  br i1 %6347, label %6348, label %6369

6348:                                             ; preds = %6345
  %6349 = load i32, ptr %617, align 4
  %6350 = load i32, ptr %620, align 4
  %6351 = add i32 %6349, %6350
  %6352 = icmp slt i32 %6351, 0
  br i1 %6352, label %6353, label %6369

6353:                                             ; preds = %6348, %6342
  store i32 5, ptr %602, align 4
  %6354 = load i32, ptr %602, align 4
  %6355 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6356 = or i32 %6355, %6354
  store i32 %6356, ptr @movlite_inline_float_exception_flags, align 4
  %6357 = load i32, ptr %615, align 4
  store i32 %6357, ptr %603, align 4
  store i32 255, ptr %604, align 4
  store i32 0, ptr %605, align 4
  %6358 = load i32, ptr %603, align 4
  %6359 = shl i32 %6358, 31
  %6360 = load i32, ptr %604, align 4
  %6361 = shl i32 %6360, 23
  %6362 = add i32 %6359, %6361
  %6363 = load i32, ptr %605, align 4
  %6364 = add i32 %6362, %6363
  %6365 = load i32, ptr %620, align 4
  %6366 = icmp eq i32 %6365, 0
  %6367 = zext i1 %6366 to i32
  %6368 = sub i32 %6364, %6367
  store i32 %6368, ptr %614, align 4
  br label %roundAndPackFloat32.exit179

6369:                                             ; preds = %6348, %6345
  %6370 = load i32, ptr %616, align 4
  %6371 = icmp slt i32 %6370, 0
  br i1 %6371, label %6372, label %6427

6372:                                             ; preds = %6369
  %6373 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %6374 = icmp eq i32 %6373, 1
  br i1 %6374, label %6383, label %6375

6375:                                             ; preds = %6372
  %6376 = load i32, ptr %616, align 4
  %6377 = icmp slt i32 %6376, -1
  br i1 %6377, label %6383, label %6378

6378:                                             ; preds = %6375
  %6379 = load i32, ptr %617, align 4
  %6380 = load i32, ptr %620, align 4
  %6381 = add i32 %6379, %6380
  %6382 = icmp ult i32 %6381, -2147483648
  br label %6383

6383:                                             ; preds = %6378, %6375, %6372
  %6384 = phi i1 [ true, %6375 ], [ true, %6372 ], [ %6382, %6378 ]
  %6385 = zext i1 %6384 to i32
  store i32 %6385, ptr %622, align 4
  %6386 = load i32, ptr %617, align 4
  %6387 = load i32, ptr %616, align 4
  %6388 = sub nsw i32 0, %6387
  store i32 %6386, ptr %606, align 4
  store i32 %6388, ptr %607, align 4
  store ptr %617, ptr %608, align 8
  %6389 = load i32, ptr %607, align 4
  %6390 = icmp eq i32 %6389, 0
  br i1 %6390, label %6391, label %6393

6391:                                             ; preds = %6383
  %6392 = load i32, ptr %606, align 4
  store i32 %6392, ptr %609, align 4
  br label %shift32RightJamming.exit180

6393:                                             ; preds = %6383
  %6394 = load i32, ptr %607, align 4
  %6395 = icmp slt i32 %6394, 32
  br i1 %6395, label %6396, label %6408

6396:                                             ; preds = %6393
  %6397 = load i32, ptr %606, align 4
  %6398 = load i32, ptr %607, align 4
  %6399 = lshr i32 %6397, %6398
  %6400 = load i32, ptr %606, align 4
  %6401 = load i32, ptr %607, align 4
  %6402 = sub nsw i32 0, %6401
  %6403 = and i32 %6402, 31
  %6404 = shl i32 %6400, %6403
  %6405 = icmp ne i32 %6404, 0
  %6406 = zext i1 %6405 to i32
  %6407 = or i32 %6399, %6406
  store i32 %6407, ptr %609, align 4
  br label %6412

6408:                                             ; preds = %6393
  %6409 = load i32, ptr %606, align 4
  %6410 = icmp ne i32 %6409, 0
  %6411 = zext i1 %6410 to i32
  store i32 %6411, ptr %609, align 4
  br label %6412

6412:                                             ; preds = %6408, %6396
  br label %shift32RightJamming.exit180

shift32RightJamming.exit180:                      ; preds = %6391, %6412
  %6413 = load i32, ptr %609, align 4
  %6414 = load ptr, ptr %608, align 8
  store i32 %6413, ptr %6414, align 4
  store i32 0, ptr %616, align 4
  %6415 = load i32, ptr %617, align 4
  %6416 = and i32 %6415, 127
  store i32 %6416, ptr %621, align 4
  %6417 = load i32, ptr %622, align 4
  %6418 = icmp ne i32 %6417, 0
  br i1 %6418, label %6419, label %6426

6419:                                             ; preds = %shift32RightJamming.exit180
  %6420 = load i32, ptr %621, align 4
  %6421 = icmp ne i32 %6420, 0
  br i1 %6421, label %6422, label %6426

6422:                                             ; preds = %6419
  store i32 2, ptr %610, align 4
  %6423 = load i32, ptr %610, align 4
  %6424 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6425 = or i32 %6424, %6423
  store i32 %6425, ptr @movlite_inline_float_exception_flags, align 4
  br label %6426

6426:                                             ; preds = %6422, %6419, %shift32RightJamming.exit180
  br label %6427

6427:                                             ; preds = %6426, %6369
  br label %6428

6428:                                             ; preds = %6427, %6335
  %6429 = load i32, ptr %621, align 4
  %6430 = icmp ne i32 %6429, 0
  br i1 %6430, label %6431, label %6434

6431:                                             ; preds = %6428
  %6432 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6433 = or i32 %6432, 1
  store i32 %6433, ptr @movlite_inline_float_exception_flags, align 4
  br label %6434

6434:                                             ; preds = %6431, %6428
  %6435 = load i32, ptr %617, align 4
  %6436 = load i32, ptr %620, align 4
  %6437 = add i32 %6435, %6436
  %6438 = lshr i32 %6437, 7
  store i32 %6438, ptr %617, align 4
  %6439 = load i32, ptr %621, align 4
  %6440 = xor i32 %6439, 64
  %6441 = icmp eq i32 %6440, 0
  %6442 = zext i1 %6441 to i32
  %6443 = load i32, ptr %619, align 4
  %6444 = and i32 %6442, %6443
  %6445 = xor i32 %6444, -1
  %6446 = load i32, ptr %617, align 4
  %6447 = and i32 %6446, %6445
  store i32 %6447, ptr %617, align 4
  %6448 = load i32, ptr %617, align 4
  %6449 = icmp eq i32 %6448, 0
  br i1 %6449, label %6450, label %6451

6450:                                             ; preds = %6434
  store i32 0, ptr %616, align 4
  br label %6451

6451:                                             ; preds = %6450, %6434
  %6452 = load i32, ptr %615, align 4
  %6453 = load i32, ptr %616, align 4
  %6454 = load i32, ptr %617, align 4
  store i32 %6452, ptr %611, align 4
  store i32 %6453, ptr %612, align 4
  store i32 %6454, ptr %613, align 4
  %6455 = load i32, ptr %611, align 4
  %6456 = shl i32 %6455, 31
  %6457 = load i32, ptr %612, align 4
  %6458 = shl i32 %6457, 23
  %6459 = add i32 %6456, %6458
  %6460 = load i32, ptr %613, align 4
  %6461 = add i32 %6459, %6460
  store i32 %6461, ptr %614, align 4
  br label %roundAndPackFloat32.exit179

roundAndPackFloat32.exit179:                      ; preds = %6353, %6451
  %6462 = load i32, ptr %614, align 4
  store i32 %6462, ptr %627, align 4
  br label %subFloat32Sigs.exit178

subFloat32Sigs.exit178:                           ; preds = %propagateFloat32NaN.exit190, %5920, %5938, %propagateFloat32NaN.exit187, %6058, %propagateFloat32NaN.exit183, %6225, %roundAndPackFloat32.exit179
  %6463 = load i32, ptr %627, align 4
  store i32 %6463, ptr %638, align 4
  br label %float32_add.exit177

float32_add.exit177:                              ; preds = %addFloat32Sigs.exit193, %subFloat32Sigs.exit178
  %6464 = load i32, ptr %638, align 4
  %6465 = bitcast i32 %6464 to float
  store float %6465, ptr %2016, align 4
  store float 0.000000e+00, ptr %2024, align 4
  store float 0.000000e+00, ptr %2025, align 4
  %6466 = load float, ptr %2024, align 4
  %6467 = load float, ptr %2024, align 4
  %6468 = bitcast float %6466 to i32
  %6469 = bitcast float %6467 to i32
  store i32 %6468, ptr %733, align 4
  store i32 %6469, ptr %734, align 4
  %6470 = load i32, ptr %733, align 4
  store i32 %6470, ptr %643, align 4
  %6471 = load i32, ptr %643, align 4
  %6472 = and i32 %6471, 8388607
  store i32 %6472, ptr %741, align 4
  %6473 = load i32, ptr %733, align 4
  store i32 %6473, ptr %644, align 4
  %6474 = load i32, ptr %644, align 4
  %6475 = lshr i32 %6474, 23
  %6476 = and i32 %6475, 255
  store i32 %6476, ptr %738, align 4
  %6477 = load i32, ptr %733, align 4
  store i32 %6477, ptr %645, align 4
  %6478 = load i32, ptr %645, align 4
  %6479 = lshr i32 %6478, 31
  store i32 %6479, ptr %735, align 4
  %6480 = load i32, ptr %734, align 4
  store i32 %6480, ptr %646, align 4
  %6481 = load i32, ptr %646, align 4
  %6482 = and i32 %6481, 8388607
  store i32 %6482, ptr %742, align 4
  %6483 = load i32, ptr %734, align 4
  store i32 %6483, ptr %647, align 4
  %6484 = load i32, ptr %647, align 4
  %6485 = lshr i32 %6484, 23
  %6486 = and i32 %6485, 255
  store i32 %6486, ptr %739, align 4
  %6487 = load i32, ptr %734, align 4
  store i32 %6487, ptr %648, align 4
  %6488 = load i32, ptr %648, align 4
  %6489 = lshr i32 %6488, 31
  store i32 %6489, ptr %736, align 4
  %6490 = load i32, ptr %735, align 4
  %6491 = load i32, ptr %736, align 4
  %6492 = xor i32 %6490, %6491
  store i32 %6492, ptr %737, align 4
  %6493 = load i32, ptr %738, align 4
  %6494 = icmp eq i32 %6493, 255
  br i1 %6494, label %6495, label %6628

6495:                                             ; preds = %float32_add.exit177
  %6496 = load i32, ptr %741, align 4
  %6497 = icmp ne i32 %6496, 0
  br i1 %6497, label %6504, label %6498

6498:                                             ; preds = %6495
  %6499 = load i32, ptr %739, align 4
  %6500 = icmp eq i32 %6499, 255
  br i1 %6500, label %6501, label %6610

6501:                                             ; preds = %6498
  %6502 = load i32, ptr %742, align 4
  %6503 = icmp ne i32 %6502, 0
  br i1 %6503, label %6504, label %6610

6504:                                             ; preds = %6501, %6495
  %6505 = load i32, ptr %733, align 4
  %6506 = load i32, ptr %734, align 4
  store i32 %6505, ptr %655, align 4
  store i32 %6506, ptr %656, align 4
  %6507 = load i32, ptr %655, align 4
  store i32 %6507, ptr %649, align 4
  %6508 = load i32, ptr %649, align 4
  %6509 = shl i32 %6508, 1
  %6510 = icmp ult i32 -16777216, %6509
  %6511 = zext i1 %6510 to i32
  store i32 %6511, ptr %657, align 4
  %6512 = load i32, ptr %655, align 4
  store i32 %6512, ptr %650, align 4
  %6513 = load i32, ptr %650, align 4
  %6514 = lshr i32 %6513, 22
  %6515 = and i32 %6514, 511
  %6516 = icmp eq i32 %6515, 510
  br i1 %6516, label %6517, label %float32_is_signaling_nan.exit176

6517:                                             ; preds = %6504
  %6518 = load i32, ptr %650, align 4
  %6519 = and i32 %6518, 4194303
  %6520 = icmp ne i32 %6519, 0
  br label %float32_is_signaling_nan.exit176

float32_is_signaling_nan.exit176:                 ; preds = %6504, %6517
  %6521 = phi i1 [ false, %6504 ], [ %6520, %6517 ]
  %6522 = zext i1 %6521 to i32
  store i32 %6522, ptr %658, align 4
  %6523 = load i32, ptr %656, align 4
  store i32 %6523, ptr %651, align 4
  %6524 = load i32, ptr %651, align 4
  %6525 = shl i32 %6524, 1
  %6526 = icmp ult i32 -16777216, %6525
  %6527 = zext i1 %6526 to i32
  store i32 %6527, ptr %659, align 4
  %6528 = load i32, ptr %656, align 4
  store i32 %6528, ptr %652, align 4
  %6529 = load i32, ptr %652, align 4
  %6530 = lshr i32 %6529, 22
  %6531 = and i32 %6530, 511
  %6532 = icmp eq i32 %6531, 510
  br i1 %6532, label %6533, label %float32_is_signaling_nan.exit175

6533:                                             ; preds = %float32_is_signaling_nan.exit176
  %6534 = load i32, ptr %652, align 4
  %6535 = and i32 %6534, 4194303
  %6536 = icmp ne i32 %6535, 0
  br label %float32_is_signaling_nan.exit175

float32_is_signaling_nan.exit175:                 ; preds = %float32_is_signaling_nan.exit176, %6533
  %6537 = phi i1 [ false, %float32_is_signaling_nan.exit176 ], [ %6536, %6533 ]
  %6538 = zext i1 %6537 to i32
  store i32 %6538, ptr %660, align 4
  %6539 = load i32, ptr %655, align 4
  %6540 = or i32 %6539, 4194304
  store i32 %6540, ptr %655, align 4
  %6541 = load i32, ptr %656, align 4
  %6542 = or i32 %6541, 4194304
  store i32 %6542, ptr %656, align 4
  %6543 = load i32, ptr %658, align 4
  %6544 = load i32, ptr %660, align 4
  %6545 = or i32 %6543, %6544
  %6546 = icmp ne i32 %6545, 0
  br i1 %6546, label %6547, label %6551

6547:                                             ; preds = %float32_is_signaling_nan.exit175
  store i32 16, ptr %653, align 4
  %6548 = load i32, ptr %653, align 4
  %6549 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6550 = or i32 %6549, %6548
  store i32 %6550, ptr @movlite_inline_float_exception_flags, align 4
  br label %6551

6551:                                             ; preds = %6547, %float32_is_signaling_nan.exit175
  %6552 = load i32, ptr %658, align 4
  %6553 = icmp ne i32 %6552, 0
  br i1 %6553, label %6554, label %6567

6554:                                             ; preds = %6551
  %6555 = load i32, ptr %660, align 4
  %6556 = icmp ne i32 %6555, 0
  br i1 %6556, label %6557, label %6558

6557:                                             ; preds = %6554
  br label %6581

6558:                                             ; preds = %6554
  %6559 = load i32, ptr %659, align 4
  %6560 = icmp ne i32 %6559, 0
  br i1 %6560, label %6561, label %6563

6561:                                             ; preds = %6558
  %6562 = load i32, ptr %656, align 4
  br label %6565

6563:                                             ; preds = %6558
  %6564 = load i32, ptr %655, align 4
  br label %6565

6565:                                             ; preds = %6563, %6561
  %6566 = phi i32 [ %6562, %6561 ], [ %6564, %6563 ]
  store i32 %6566, ptr %654, align 4
  br label %propagateFloat32NaN.exit174

6567:                                             ; preds = %6551
  %6568 = load i32, ptr %657, align 4
  %6569 = icmp ne i32 %6568, 0
  br i1 %6569, label %6570, label %6607

6570:                                             ; preds = %6567
  %6571 = load i32, ptr %660, align 4
  %6572 = load i32, ptr %659, align 4
  %6573 = icmp ne i32 %6572, 0
  %6574 = xor i1 %6573, true
  %6575 = zext i1 %6574 to i32
  %6576 = or i32 %6571, %6575
  %6577 = icmp ne i32 %6576, 0
  br i1 %6577, label %6578, label %6580

6578:                                             ; preds = %6570
  %6579 = load i32, ptr %655, align 4
  store i32 %6579, ptr %654, align 4
  br label %propagateFloat32NaN.exit174

6580:                                             ; preds = %6570
  br label %6581

6581:                                             ; preds = %6580, %6557
  %6582 = load i32, ptr %655, align 4
  %6583 = shl i32 %6582, 1
  %6584 = load i32, ptr %656, align 4
  %6585 = shl i32 %6584, 1
  %6586 = icmp ult i32 %6583, %6585
  br i1 %6586, label %6587, label %6589

6587:                                             ; preds = %6581
  %6588 = load i32, ptr %656, align 4
  store i32 %6588, ptr %654, align 4
  br label %propagateFloat32NaN.exit174

6589:                                             ; preds = %6581
  %6590 = load i32, ptr %656, align 4
  %6591 = shl i32 %6590, 1
  %6592 = load i32, ptr %655, align 4
  %6593 = shl i32 %6592, 1
  %6594 = icmp ult i32 %6591, %6593
  br i1 %6594, label %6595, label %6597

6595:                                             ; preds = %6589
  %6596 = load i32, ptr %655, align 4
  store i32 %6596, ptr %654, align 4
  br label %propagateFloat32NaN.exit174

6597:                                             ; preds = %6589
  %6598 = load i32, ptr %655, align 4
  %6599 = load i32, ptr %656, align 4
  %6600 = icmp ult i32 %6598, %6599
  br i1 %6600, label %6601, label %6603

6601:                                             ; preds = %6597
  %6602 = load i32, ptr %655, align 4
  br label %6605

6603:                                             ; preds = %6597
  %6604 = load i32, ptr %656, align 4
  br label %6605

6605:                                             ; preds = %6603, %6601
  %6606 = phi i32 [ %6602, %6601 ], [ %6604, %6603 ]
  store i32 %6606, ptr %654, align 4
  br label %propagateFloat32NaN.exit174

6607:                                             ; preds = %6567
  %6608 = load i32, ptr %656, align 4
  store i32 %6608, ptr %654, align 4
  br label %propagateFloat32NaN.exit174

propagateFloat32NaN.exit174:                      ; preds = %6565, %6578, %6587, %6595, %6605, %6607
  %6609 = load i32, ptr %654, align 4
  store i32 %6609, ptr %732, align 4
  br label %float32_mul.exit166

6610:                                             ; preds = %6501, %6498
  %6611 = load i32, ptr %739, align 4
  %6612 = load i32, ptr %742, align 4
  %6613 = or i32 %6611, %6612
  %6614 = icmp eq i32 %6613, 0
  br i1 %6614, label %6615, label %6619

6615:                                             ; preds = %6610
  store i32 16, ptr %661, align 4
  %6616 = load i32, ptr %661, align 4
  %6617 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6618 = or i32 %6617, %6616
  store i32 %6618, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %732, align 4
  br label %float32_mul.exit166

6619:                                             ; preds = %6610
  %6620 = load i32, ptr %737, align 4
  store i32 %6620, ptr %662, align 4
  store i32 255, ptr %663, align 4
  store i32 0, ptr %664, align 4
  %6621 = load i32, ptr %662, align 4
  %6622 = shl i32 %6621, 31
  %6623 = load i32, ptr %663, align 4
  %6624 = shl i32 %6623, 23
  %6625 = add i32 %6622, %6624
  %6626 = load i32, ptr %664, align 4
  %6627 = add i32 %6625, %6626
  store i32 %6627, ptr %732, align 4
  br label %float32_mul.exit166

6628:                                             ; preds = %float32_add.exit177
  %6629 = load i32, ptr %739, align 4
  %6630 = icmp eq i32 %6629, 255
  br i1 %6630, label %6631, label %6758

6631:                                             ; preds = %6628
  %6632 = load i32, ptr %742, align 4
  %6633 = icmp ne i32 %6632, 0
  br i1 %6633, label %6634, label %6740

6634:                                             ; preds = %6631
  %6635 = load i32, ptr %733, align 4
  %6636 = load i32, ptr %734, align 4
  store i32 %6635, ptr %671, align 4
  store i32 %6636, ptr %672, align 4
  %6637 = load i32, ptr %671, align 4
  store i32 %6637, ptr %665, align 4
  %6638 = load i32, ptr %665, align 4
  %6639 = shl i32 %6638, 1
  %6640 = icmp ult i32 -16777216, %6639
  %6641 = zext i1 %6640 to i32
  store i32 %6641, ptr %673, align 4
  %6642 = load i32, ptr %671, align 4
  store i32 %6642, ptr %666, align 4
  %6643 = load i32, ptr %666, align 4
  %6644 = lshr i32 %6643, 22
  %6645 = and i32 %6644, 511
  %6646 = icmp eq i32 %6645, 510
  br i1 %6646, label %6647, label %float32_is_signaling_nan.exit173

6647:                                             ; preds = %6634
  %6648 = load i32, ptr %666, align 4
  %6649 = and i32 %6648, 4194303
  %6650 = icmp ne i32 %6649, 0
  br label %float32_is_signaling_nan.exit173

float32_is_signaling_nan.exit173:                 ; preds = %6634, %6647
  %6651 = phi i1 [ false, %6634 ], [ %6650, %6647 ]
  %6652 = zext i1 %6651 to i32
  store i32 %6652, ptr %674, align 4
  %6653 = load i32, ptr %672, align 4
  store i32 %6653, ptr %667, align 4
  %6654 = load i32, ptr %667, align 4
  %6655 = shl i32 %6654, 1
  %6656 = icmp ult i32 -16777216, %6655
  %6657 = zext i1 %6656 to i32
  store i32 %6657, ptr %675, align 4
  %6658 = load i32, ptr %672, align 4
  store i32 %6658, ptr %668, align 4
  %6659 = load i32, ptr %668, align 4
  %6660 = lshr i32 %6659, 22
  %6661 = and i32 %6660, 511
  %6662 = icmp eq i32 %6661, 510
  br i1 %6662, label %6663, label %float32_is_signaling_nan.exit172

6663:                                             ; preds = %float32_is_signaling_nan.exit173
  %6664 = load i32, ptr %668, align 4
  %6665 = and i32 %6664, 4194303
  %6666 = icmp ne i32 %6665, 0
  br label %float32_is_signaling_nan.exit172

float32_is_signaling_nan.exit172:                 ; preds = %float32_is_signaling_nan.exit173, %6663
  %6667 = phi i1 [ false, %float32_is_signaling_nan.exit173 ], [ %6666, %6663 ]
  %6668 = zext i1 %6667 to i32
  store i32 %6668, ptr %676, align 4
  %6669 = load i32, ptr %671, align 4
  %6670 = or i32 %6669, 4194304
  store i32 %6670, ptr %671, align 4
  %6671 = load i32, ptr %672, align 4
  %6672 = or i32 %6671, 4194304
  store i32 %6672, ptr %672, align 4
  %6673 = load i32, ptr %674, align 4
  %6674 = load i32, ptr %676, align 4
  %6675 = or i32 %6673, %6674
  %6676 = icmp ne i32 %6675, 0
  br i1 %6676, label %6677, label %6681

6677:                                             ; preds = %float32_is_signaling_nan.exit172
  store i32 16, ptr %669, align 4
  %6678 = load i32, ptr %669, align 4
  %6679 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6680 = or i32 %6679, %6678
  store i32 %6680, ptr @movlite_inline_float_exception_flags, align 4
  br label %6681

6681:                                             ; preds = %6677, %float32_is_signaling_nan.exit172
  %6682 = load i32, ptr %674, align 4
  %6683 = icmp ne i32 %6682, 0
  br i1 %6683, label %6684, label %6697

6684:                                             ; preds = %6681
  %6685 = load i32, ptr %676, align 4
  %6686 = icmp ne i32 %6685, 0
  br i1 %6686, label %6687, label %6688

6687:                                             ; preds = %6684
  br label %6711

6688:                                             ; preds = %6684
  %6689 = load i32, ptr %675, align 4
  %6690 = icmp ne i32 %6689, 0
  br i1 %6690, label %6691, label %6693

6691:                                             ; preds = %6688
  %6692 = load i32, ptr %672, align 4
  br label %6695

6693:                                             ; preds = %6688
  %6694 = load i32, ptr %671, align 4
  br label %6695

6695:                                             ; preds = %6693, %6691
  %6696 = phi i32 [ %6692, %6691 ], [ %6694, %6693 ]
  store i32 %6696, ptr %670, align 4
  br label %propagateFloat32NaN.exit171

6697:                                             ; preds = %6681
  %6698 = load i32, ptr %673, align 4
  %6699 = icmp ne i32 %6698, 0
  br i1 %6699, label %6700, label %6737

6700:                                             ; preds = %6697
  %6701 = load i32, ptr %676, align 4
  %6702 = load i32, ptr %675, align 4
  %6703 = icmp ne i32 %6702, 0
  %6704 = xor i1 %6703, true
  %6705 = zext i1 %6704 to i32
  %6706 = or i32 %6701, %6705
  %6707 = icmp ne i32 %6706, 0
  br i1 %6707, label %6708, label %6710

6708:                                             ; preds = %6700
  %6709 = load i32, ptr %671, align 4
  store i32 %6709, ptr %670, align 4
  br label %propagateFloat32NaN.exit171

6710:                                             ; preds = %6700
  br label %6711

6711:                                             ; preds = %6710, %6687
  %6712 = load i32, ptr %671, align 4
  %6713 = shl i32 %6712, 1
  %6714 = load i32, ptr %672, align 4
  %6715 = shl i32 %6714, 1
  %6716 = icmp ult i32 %6713, %6715
  br i1 %6716, label %6717, label %6719

6717:                                             ; preds = %6711
  %6718 = load i32, ptr %672, align 4
  store i32 %6718, ptr %670, align 4
  br label %propagateFloat32NaN.exit171

6719:                                             ; preds = %6711
  %6720 = load i32, ptr %672, align 4
  %6721 = shl i32 %6720, 1
  %6722 = load i32, ptr %671, align 4
  %6723 = shl i32 %6722, 1
  %6724 = icmp ult i32 %6721, %6723
  br i1 %6724, label %6725, label %6727

6725:                                             ; preds = %6719
  %6726 = load i32, ptr %671, align 4
  store i32 %6726, ptr %670, align 4
  br label %propagateFloat32NaN.exit171

6727:                                             ; preds = %6719
  %6728 = load i32, ptr %671, align 4
  %6729 = load i32, ptr %672, align 4
  %6730 = icmp ult i32 %6728, %6729
  br i1 %6730, label %6731, label %6733

6731:                                             ; preds = %6727
  %6732 = load i32, ptr %671, align 4
  br label %6735

6733:                                             ; preds = %6727
  %6734 = load i32, ptr %672, align 4
  br label %6735

6735:                                             ; preds = %6733, %6731
  %6736 = phi i32 [ %6732, %6731 ], [ %6734, %6733 ]
  store i32 %6736, ptr %670, align 4
  br label %propagateFloat32NaN.exit171

6737:                                             ; preds = %6697
  %6738 = load i32, ptr %672, align 4
  store i32 %6738, ptr %670, align 4
  br label %propagateFloat32NaN.exit171

propagateFloat32NaN.exit171:                      ; preds = %6695, %6708, %6717, %6725, %6735, %6737
  %6739 = load i32, ptr %670, align 4
  store i32 %6739, ptr %732, align 4
  br label %float32_mul.exit166

6740:                                             ; preds = %6631
  %6741 = load i32, ptr %738, align 4
  %6742 = load i32, ptr %741, align 4
  %6743 = or i32 %6741, %6742
  %6744 = icmp eq i32 %6743, 0
  br i1 %6744, label %6745, label %6749

6745:                                             ; preds = %6740
  store i32 16, ptr %677, align 4
  %6746 = load i32, ptr %677, align 4
  %6747 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6748 = or i32 %6747, %6746
  store i32 %6748, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %732, align 4
  br label %float32_mul.exit166

6749:                                             ; preds = %6740
  %6750 = load i32, ptr %737, align 4
  store i32 %6750, ptr %678, align 4
  store i32 255, ptr %679, align 4
  store i32 0, ptr %680, align 4
  %6751 = load i32, ptr %678, align 4
  %6752 = shl i32 %6751, 31
  %6753 = load i32, ptr %679, align 4
  %6754 = shl i32 %6753, 23
  %6755 = add i32 %6752, %6754
  %6756 = load i32, ptr %680, align 4
  %6757 = add i32 %6755, %6756
  store i32 %6757, ptr %732, align 4
  br label %float32_mul.exit166

6758:                                             ; preds = %6628
  %6759 = load i32, ptr %738, align 4
  %6760 = icmp eq i32 %6759, 0
  br i1 %6760, label %6761, label %6807

6761:                                             ; preds = %6758
  %6762 = load i32, ptr %741, align 4
  %6763 = icmp eq i32 %6762, 0
  br i1 %6763, label %6764, label %6773

6764:                                             ; preds = %6761
  %6765 = load i32, ptr %737, align 4
  store i32 %6765, ptr %681, align 4
  store i32 0, ptr %682, align 4
  store i32 0, ptr %683, align 4
  %6766 = load i32, ptr %681, align 4
  %6767 = shl i32 %6766, 31
  %6768 = load i32, ptr %682, align 4
  %6769 = shl i32 %6768, 23
  %6770 = add i32 %6767, %6769
  %6771 = load i32, ptr %683, align 4
  %6772 = add i32 %6770, %6771
  store i32 %6772, ptr %732, align 4
  br label %float32_mul.exit166

6773:                                             ; preds = %6761
  %6774 = load i32, ptr %741, align 4
  store i32 %6774, ptr %686, align 4
  store ptr %738, ptr %687, align 8
  store ptr %741, ptr %688, align 8
  %6775 = load i32, ptr %686, align 4
  store i32 %6775, ptr %684, align 4
  store i32 0, ptr %685, align 4
  %6776 = load i32, ptr %684, align 4
  %6777 = icmp ult i32 %6776, 65536
  br i1 %6777, label %6778, label %6783

6778:                                             ; preds = %6773
  %6779 = load i32, ptr %685, align 4
  %6780 = add nsw i32 %6779, 16
  store i32 %6780, ptr %685, align 4
  %6781 = load i32, ptr %684, align 4
  %6782 = shl i32 %6781, 16
  store i32 %6782, ptr %684, align 4
  br label %6783

6783:                                             ; preds = %6778, %6773
  %6784 = load i32, ptr %684, align 4
  %6785 = icmp ult i32 %6784, 16777216
  br i1 %6785, label %6786, label %countLeadingZeros32.exit170

6786:                                             ; preds = %6783
  %6787 = load i32, ptr %685, align 4
  %6788 = add nsw i32 %6787, 8
  store i32 %6788, ptr %685, align 4
  %6789 = load i32, ptr %684, align 4
  %6790 = shl i32 %6789, 8
  store i32 %6790, ptr %684, align 4
  br label %countLeadingZeros32.exit170

countLeadingZeros32.exit170:                      ; preds = %6783, %6786
  %6791 = load i32, ptr %684, align 4
  %6792 = lshr i32 %6791, 24
  %6793 = zext i32 %6792 to i64
  %6794 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %6793
  %6795 = load i32, ptr %6794, align 4
  %6796 = load i32, ptr %685, align 4
  %6797 = add nsw i32 %6796, %6795
  store i32 %6797, ptr %685, align 4
  %6798 = load i32, ptr %685, align 4
  %6799 = sub nsw i32 %6798, 8
  store i32 %6799, ptr %689, align 4
  %6800 = load i32, ptr %686, align 4
  %6801 = load i32, ptr %689, align 4
  %6802 = shl i32 %6800, %6801
  %6803 = load ptr, ptr %688, align 8
  store i32 %6802, ptr %6803, align 4
  %6804 = load i32, ptr %689, align 4
  %6805 = sub nsw i32 1, %6804
  %6806 = load ptr, ptr %687, align 8
  store i32 %6805, ptr %6806, align 4
  br label %6807

6807:                                             ; preds = %countLeadingZeros32.exit170, %6758
  %6808 = load i32, ptr %739, align 4
  %6809 = icmp eq i32 %6808, 0
  br i1 %6809, label %6810, label %6856

6810:                                             ; preds = %6807
  %6811 = load i32, ptr %742, align 4
  %6812 = icmp eq i32 %6811, 0
  br i1 %6812, label %6813, label %6822

6813:                                             ; preds = %6810
  %6814 = load i32, ptr %737, align 4
  store i32 %6814, ptr %690, align 4
  store i32 0, ptr %691, align 4
  store i32 0, ptr %692, align 4
  %6815 = load i32, ptr %690, align 4
  %6816 = shl i32 %6815, 31
  %6817 = load i32, ptr %691, align 4
  %6818 = shl i32 %6817, 23
  %6819 = add i32 %6816, %6818
  %6820 = load i32, ptr %692, align 4
  %6821 = add i32 %6819, %6820
  store i32 %6821, ptr %732, align 4
  br label %float32_mul.exit166

6822:                                             ; preds = %6810
  %6823 = load i32, ptr %742, align 4
  store i32 %6823, ptr %695, align 4
  store ptr %739, ptr %696, align 8
  store ptr %742, ptr %697, align 8
  %6824 = load i32, ptr %695, align 4
  store i32 %6824, ptr %693, align 4
  store i32 0, ptr %694, align 4
  %6825 = load i32, ptr %693, align 4
  %6826 = icmp ult i32 %6825, 65536
  br i1 %6826, label %6827, label %6832

6827:                                             ; preds = %6822
  %6828 = load i32, ptr %694, align 4
  %6829 = add nsw i32 %6828, 16
  store i32 %6829, ptr %694, align 4
  %6830 = load i32, ptr %693, align 4
  %6831 = shl i32 %6830, 16
  store i32 %6831, ptr %693, align 4
  br label %6832

6832:                                             ; preds = %6827, %6822
  %6833 = load i32, ptr %693, align 4
  %6834 = icmp ult i32 %6833, 16777216
  br i1 %6834, label %6835, label %countLeadingZeros32.exit169

6835:                                             ; preds = %6832
  %6836 = load i32, ptr %694, align 4
  %6837 = add nsw i32 %6836, 8
  store i32 %6837, ptr %694, align 4
  %6838 = load i32, ptr %693, align 4
  %6839 = shl i32 %6838, 8
  store i32 %6839, ptr %693, align 4
  br label %countLeadingZeros32.exit169

countLeadingZeros32.exit169:                      ; preds = %6832, %6835
  %6840 = load i32, ptr %693, align 4
  %6841 = lshr i32 %6840, 24
  %6842 = zext i32 %6841 to i64
  %6843 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %6842
  %6844 = load i32, ptr %6843, align 4
  %6845 = load i32, ptr %694, align 4
  %6846 = add nsw i32 %6845, %6844
  store i32 %6846, ptr %694, align 4
  %6847 = load i32, ptr %694, align 4
  %6848 = sub nsw i32 %6847, 8
  store i32 %6848, ptr %698, align 4
  %6849 = load i32, ptr %695, align 4
  %6850 = load i32, ptr %698, align 4
  %6851 = shl i32 %6849, %6850
  %6852 = load ptr, ptr %697, align 8
  store i32 %6851, ptr %6852, align 4
  %6853 = load i32, ptr %698, align 4
  %6854 = sub nsw i32 1, %6853
  %6855 = load ptr, ptr %696, align 8
  store i32 %6854, ptr %6855, align 4
  br label %6856

6856:                                             ; preds = %countLeadingZeros32.exit169, %6807
  %6857 = load i32, ptr %738, align 4
  %6858 = load i32, ptr %739, align 4
  %6859 = add nsw i32 %6857, %6858
  %6860 = sub nsw i32 %6859, 127
  store i32 %6860, ptr %740, align 4
  %6861 = load i32, ptr %741, align 4
  %6862 = or i32 %6861, 8388608
  %6863 = shl i32 %6862, 7
  store i32 %6863, ptr %741, align 4
  %6864 = load i32, ptr %742, align 4
  %6865 = or i32 %6864, 8388608
  %6866 = shl i32 %6865, 8
  store i32 %6866, ptr %742, align 4
  %6867 = load i32, ptr %741, align 4
  %6868 = load i32, ptr %742, align 4
  store i32 %6867, ptr %699, align 4
  store i32 %6868, ptr %700, align 4
  store ptr %743, ptr %701, align 8
  store ptr %744, ptr %702, align 8
  %6869 = load i32, ptr %699, align 4
  %6870 = trunc i32 %6869 to i16
  store i16 %6870, ptr %704, align 2
  %6871 = load i32, ptr %699, align 4
  %6872 = lshr i32 %6871, 16
  %6873 = trunc i32 %6872 to i16
  store i16 %6873, ptr %703, align 2
  %6874 = load i32, ptr %700, align 4
  %6875 = trunc i32 %6874 to i16
  store i16 %6875, ptr %706, align 2
  %6876 = load i32, ptr %700, align 4
  %6877 = lshr i32 %6876, 16
  %6878 = trunc i32 %6877 to i16
  store i16 %6878, ptr %705, align 2
  %6879 = load i16, ptr %704, align 2
  %6880 = zext i16 %6879 to i32
  %6881 = load i16, ptr %706, align 2
  %6882 = zext i16 %6881 to i32
  %6883 = mul i32 %6880, %6882
  store i32 %6883, ptr %710, align 4
  %6884 = load i16, ptr %704, align 2
  %6885 = zext i16 %6884 to i32
  %6886 = load i16, ptr %705, align 2
  %6887 = zext i16 %6886 to i32
  %6888 = mul i32 %6885, %6887
  store i32 %6888, ptr %708, align 4
  %6889 = load i16, ptr %703, align 2
  %6890 = zext i16 %6889 to i32
  %6891 = load i16, ptr %706, align 2
  %6892 = zext i16 %6891 to i32
  %6893 = mul i32 %6890, %6892
  store i32 %6893, ptr %709, align 4
  %6894 = load i16, ptr %703, align 2
  %6895 = zext i16 %6894 to i32
  %6896 = load i16, ptr %705, align 2
  %6897 = zext i16 %6896 to i32
  %6898 = mul i32 %6895, %6897
  store i32 %6898, ptr %707, align 4
  %6899 = load i32, ptr %709, align 4
  %6900 = load i32, ptr %708, align 4
  %6901 = add i32 %6900, %6899
  store i32 %6901, ptr %708, align 4
  %6902 = load i32, ptr %708, align 4
  %6903 = load i32, ptr %709, align 4
  %6904 = icmp ult i32 %6902, %6903
  %6905 = zext i1 %6904 to i32
  %6906 = shl i32 %6905, 16
  %6907 = load i32, ptr %708, align 4
  %6908 = lshr i32 %6907, 16
  %6909 = add i32 %6906, %6908
  %6910 = load i32, ptr %707, align 4
  %6911 = add i32 %6910, %6909
  store i32 %6911, ptr %707, align 4
  %6912 = load i32, ptr %708, align 4
  %6913 = shl i32 %6912, 16
  store i32 %6913, ptr %708, align 4
  %6914 = load i32, ptr %708, align 4
  %6915 = load i32, ptr %710, align 4
  %6916 = add i32 %6915, %6914
  store i32 %6916, ptr %710, align 4
  %6917 = load i32, ptr %710, align 4
  %6918 = load i32, ptr %708, align 4
  %6919 = icmp ult i32 %6917, %6918
  %6920 = zext i1 %6919 to i32
  %6921 = load i32, ptr %707, align 4
  %6922 = add i32 %6921, %6920
  store i32 %6922, ptr %707, align 4
  %6923 = load i32, ptr %710, align 4
  %6924 = load ptr, ptr %702, align 8
  store i32 %6923, ptr %6924, align 4
  %6925 = load i32, ptr %707, align 4
  %6926 = load ptr, ptr %701, align 8
  store i32 %6925, ptr %6926, align 4
  %6927 = load i32, ptr %744, align 4
  %6928 = icmp ne i32 %6927, 0
  %6929 = zext i1 %6928 to i32
  %6930 = load i32, ptr %743, align 4
  %6931 = or i32 %6930, %6929
  store i32 %6931, ptr %743, align 4
  %6932 = load i32, ptr %743, align 4
  %6933 = shl i32 %6932, 1
  %6934 = icmp sle i32 0, %6933
  br i1 %6934, label %6935, label %6940

6935:                                             ; preds = %6856
  %6936 = load i32, ptr %743, align 4
  %6937 = shl i32 %6936, 1
  store i32 %6937, ptr %743, align 4
  %6938 = load i32, ptr %740, align 4
  %6939 = add nsw i32 %6938, -1
  store i32 %6939, ptr %740, align 4
  br label %6940

6940:                                             ; preds = %6935, %6856
  %6941 = load i32, ptr %737, align 4
  %6942 = load i32, ptr %740, align 4
  %6943 = load i32, ptr %743, align 4
  store i32 %6941, ptr %724, align 4
  store i32 %6942, ptr %725, align 4
  store i32 %6943, ptr %726, align 4
  %6944 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %6944, ptr %727, align 4
  %6945 = load i32, ptr %727, align 4
  %6946 = icmp eq i32 %6945, 0
  %6947 = zext i1 %6946 to i32
  store i32 %6947, ptr %728, align 4
  store i32 64, ptr %729, align 4
  %6948 = load i32, ptr %728, align 4
  %6949 = icmp ne i32 %6948, 0
  br i1 %6949, label %6969, label %6950

6950:                                             ; preds = %6940
  %6951 = load i32, ptr %727, align 4
  %6952 = icmp eq i32 %6951, 1
  br i1 %6952, label %6953, label %6954

6953:                                             ; preds = %6950
  store i32 0, ptr %729, align 4
  br label %6968

6954:                                             ; preds = %6950
  store i32 127, ptr %729, align 4
  %6955 = load i32, ptr %724, align 4
  %6956 = icmp ne i32 %6955, 0
  br i1 %6956, label %6957, label %6962

6957:                                             ; preds = %6954
  %6958 = load i32, ptr %727, align 4
  %6959 = icmp eq i32 %6958, 3
  br i1 %6959, label %6960, label %6961

6960:                                             ; preds = %6957
  store i32 0, ptr %729, align 4
  br label %6961

6961:                                             ; preds = %6960, %6957
  br label %6967

6962:                                             ; preds = %6954
  %6963 = load i32, ptr %727, align 4
  %6964 = icmp eq i32 %6963, 2
  br i1 %6964, label %6965, label %6966

6965:                                             ; preds = %6962
  store i32 0, ptr %729, align 4
  br label %6966

6966:                                             ; preds = %6965, %6962
  br label %6967

6967:                                             ; preds = %6966, %6961
  br label %6968

6968:                                             ; preds = %6967, %6953
  br label %6969

6969:                                             ; preds = %6968, %6940
  %6970 = load i32, ptr %726, align 4
  %6971 = and i32 %6970, 127
  store i32 %6971, ptr %730, align 4
  %6972 = load i32, ptr %725, align 4
  %6973 = trunc i32 %6972 to i16
  %6974 = zext i16 %6973 to i32
  %6975 = icmp sle i32 253, %6974
  br i1 %6975, label %6976, label %7062

6976:                                             ; preds = %6969
  %6977 = load i32, ptr %725, align 4
  %6978 = icmp slt i32 253, %6977
  br i1 %6978, label %6987, label %6979

6979:                                             ; preds = %6976
  %6980 = load i32, ptr %725, align 4
  %6981 = icmp eq i32 %6980, 253
  br i1 %6981, label %6982, label %7003

6982:                                             ; preds = %6979
  %6983 = load i32, ptr %726, align 4
  %6984 = load i32, ptr %729, align 4
  %6985 = add i32 %6983, %6984
  %6986 = icmp slt i32 %6985, 0
  br i1 %6986, label %6987, label %7003

6987:                                             ; preds = %6982, %6976
  store i32 5, ptr %711, align 4
  %6988 = load i32, ptr %711, align 4
  %6989 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %6990 = or i32 %6989, %6988
  store i32 %6990, ptr @movlite_inline_float_exception_flags, align 4
  %6991 = load i32, ptr %724, align 4
  store i32 %6991, ptr %712, align 4
  store i32 255, ptr %713, align 4
  store i32 0, ptr %714, align 4
  %6992 = load i32, ptr %712, align 4
  %6993 = shl i32 %6992, 31
  %6994 = load i32, ptr %713, align 4
  %6995 = shl i32 %6994, 23
  %6996 = add i32 %6993, %6995
  %6997 = load i32, ptr %714, align 4
  %6998 = add i32 %6996, %6997
  %6999 = load i32, ptr %729, align 4
  %7000 = icmp eq i32 %6999, 0
  %7001 = zext i1 %7000 to i32
  %7002 = sub i32 %6998, %7001
  store i32 %7002, ptr %723, align 4
  br label %roundAndPackFloat32.exit167

7003:                                             ; preds = %6982, %6979
  %7004 = load i32, ptr %725, align 4
  %7005 = icmp slt i32 %7004, 0
  br i1 %7005, label %7006, label %7061

7006:                                             ; preds = %7003
  %7007 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %7008 = icmp eq i32 %7007, 1
  br i1 %7008, label %7017, label %7009

7009:                                             ; preds = %7006
  %7010 = load i32, ptr %725, align 4
  %7011 = icmp slt i32 %7010, -1
  br i1 %7011, label %7017, label %7012

7012:                                             ; preds = %7009
  %7013 = load i32, ptr %726, align 4
  %7014 = load i32, ptr %729, align 4
  %7015 = add i32 %7013, %7014
  %7016 = icmp ult i32 %7015, -2147483648
  br label %7017

7017:                                             ; preds = %7012, %7009, %7006
  %7018 = phi i1 [ true, %7009 ], [ true, %7006 ], [ %7016, %7012 ]
  %7019 = zext i1 %7018 to i32
  store i32 %7019, ptr %731, align 4
  %7020 = load i32, ptr %726, align 4
  %7021 = load i32, ptr %725, align 4
  %7022 = sub nsw i32 0, %7021
  store i32 %7020, ptr %715, align 4
  store i32 %7022, ptr %716, align 4
  store ptr %726, ptr %717, align 8
  %7023 = load i32, ptr %716, align 4
  %7024 = icmp eq i32 %7023, 0
  br i1 %7024, label %7025, label %7027

7025:                                             ; preds = %7017
  %7026 = load i32, ptr %715, align 4
  store i32 %7026, ptr %718, align 4
  br label %shift32RightJamming.exit168

7027:                                             ; preds = %7017
  %7028 = load i32, ptr %716, align 4
  %7029 = icmp slt i32 %7028, 32
  br i1 %7029, label %7030, label %7042

7030:                                             ; preds = %7027
  %7031 = load i32, ptr %715, align 4
  %7032 = load i32, ptr %716, align 4
  %7033 = lshr i32 %7031, %7032
  %7034 = load i32, ptr %715, align 4
  %7035 = load i32, ptr %716, align 4
  %7036 = sub nsw i32 0, %7035
  %7037 = and i32 %7036, 31
  %7038 = shl i32 %7034, %7037
  %7039 = icmp ne i32 %7038, 0
  %7040 = zext i1 %7039 to i32
  %7041 = or i32 %7033, %7040
  store i32 %7041, ptr %718, align 4
  br label %7046

7042:                                             ; preds = %7027
  %7043 = load i32, ptr %715, align 4
  %7044 = icmp ne i32 %7043, 0
  %7045 = zext i1 %7044 to i32
  store i32 %7045, ptr %718, align 4
  br label %7046

7046:                                             ; preds = %7042, %7030
  br label %shift32RightJamming.exit168

shift32RightJamming.exit168:                      ; preds = %7025, %7046
  %7047 = load i32, ptr %718, align 4
  %7048 = load ptr, ptr %717, align 8
  store i32 %7047, ptr %7048, align 4
  store i32 0, ptr %725, align 4
  %7049 = load i32, ptr %726, align 4
  %7050 = and i32 %7049, 127
  store i32 %7050, ptr %730, align 4
  %7051 = load i32, ptr %731, align 4
  %7052 = icmp ne i32 %7051, 0
  br i1 %7052, label %7053, label %7060

7053:                                             ; preds = %shift32RightJamming.exit168
  %7054 = load i32, ptr %730, align 4
  %7055 = icmp ne i32 %7054, 0
  br i1 %7055, label %7056, label %7060

7056:                                             ; preds = %7053
  store i32 2, ptr %719, align 4
  %7057 = load i32, ptr %719, align 4
  %7058 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7059 = or i32 %7058, %7057
  store i32 %7059, ptr @movlite_inline_float_exception_flags, align 4
  br label %7060

7060:                                             ; preds = %7056, %7053, %shift32RightJamming.exit168
  br label %7061

7061:                                             ; preds = %7060, %7003
  br label %7062

7062:                                             ; preds = %7061, %6969
  %7063 = load i32, ptr %730, align 4
  %7064 = icmp ne i32 %7063, 0
  br i1 %7064, label %7065, label %7068

7065:                                             ; preds = %7062
  %7066 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7067 = or i32 %7066, 1
  store i32 %7067, ptr @movlite_inline_float_exception_flags, align 4
  br label %7068

7068:                                             ; preds = %7065, %7062
  %7069 = load i32, ptr %726, align 4
  %7070 = load i32, ptr %729, align 4
  %7071 = add i32 %7069, %7070
  %7072 = lshr i32 %7071, 7
  store i32 %7072, ptr %726, align 4
  %7073 = load i32, ptr %730, align 4
  %7074 = xor i32 %7073, 64
  %7075 = icmp eq i32 %7074, 0
  %7076 = zext i1 %7075 to i32
  %7077 = load i32, ptr %728, align 4
  %7078 = and i32 %7076, %7077
  %7079 = xor i32 %7078, -1
  %7080 = load i32, ptr %726, align 4
  %7081 = and i32 %7080, %7079
  store i32 %7081, ptr %726, align 4
  %7082 = load i32, ptr %726, align 4
  %7083 = icmp eq i32 %7082, 0
  br i1 %7083, label %7084, label %7085

7084:                                             ; preds = %7068
  store i32 0, ptr %725, align 4
  br label %7085

7085:                                             ; preds = %7084, %7068
  %7086 = load i32, ptr %724, align 4
  %7087 = load i32, ptr %725, align 4
  %7088 = load i32, ptr %726, align 4
  store i32 %7086, ptr %720, align 4
  store i32 %7087, ptr %721, align 4
  store i32 %7088, ptr %722, align 4
  %7089 = load i32, ptr %720, align 4
  %7090 = shl i32 %7089, 31
  %7091 = load i32, ptr %721, align 4
  %7092 = shl i32 %7091, 23
  %7093 = add i32 %7090, %7092
  %7094 = load i32, ptr %722, align 4
  %7095 = add i32 %7093, %7094
  store i32 %7095, ptr %723, align 4
  br label %roundAndPackFloat32.exit167

roundAndPackFloat32.exit167:                      ; preds = %6987, %7085
  %7096 = load i32, ptr %723, align 4
  store i32 %7096, ptr %732, align 4
  br label %float32_mul.exit166

float32_mul.exit166:                              ; preds = %propagateFloat32NaN.exit174, %6615, %6619, %propagateFloat32NaN.exit171, %6745, %6749, %6764, %6813, %roundAndPackFloat32.exit167
  %7097 = load i32, ptr %732, align 4
  %7098 = bitcast i32 %7097 to float
  store float %7098, ptr %2026, align 4
  %7099 = load float, ptr %2025, align 4
  %7100 = load float, ptr %2025, align 4
  %7101 = bitcast float %7099 to i32
  %7102 = bitcast float %7100 to i32
  store i32 %7101, ptr %835, align 4
  store i32 %7102, ptr %836, align 4
  %7103 = load i32, ptr %835, align 4
  store i32 %7103, ptr %745, align 4
  %7104 = load i32, ptr %745, align 4
  %7105 = and i32 %7104, 8388607
  store i32 %7105, ptr %843, align 4
  %7106 = load i32, ptr %835, align 4
  store i32 %7106, ptr %746, align 4
  %7107 = load i32, ptr %746, align 4
  %7108 = lshr i32 %7107, 23
  %7109 = and i32 %7108, 255
  store i32 %7109, ptr %840, align 4
  %7110 = load i32, ptr %835, align 4
  store i32 %7110, ptr %747, align 4
  %7111 = load i32, ptr %747, align 4
  %7112 = lshr i32 %7111, 31
  store i32 %7112, ptr %837, align 4
  %7113 = load i32, ptr %836, align 4
  store i32 %7113, ptr %748, align 4
  %7114 = load i32, ptr %748, align 4
  %7115 = and i32 %7114, 8388607
  store i32 %7115, ptr %844, align 4
  %7116 = load i32, ptr %836, align 4
  store i32 %7116, ptr %749, align 4
  %7117 = load i32, ptr %749, align 4
  %7118 = lshr i32 %7117, 23
  %7119 = and i32 %7118, 255
  store i32 %7119, ptr %841, align 4
  %7120 = load i32, ptr %836, align 4
  store i32 %7120, ptr %750, align 4
  %7121 = load i32, ptr %750, align 4
  %7122 = lshr i32 %7121, 31
  store i32 %7122, ptr %838, align 4
  %7123 = load i32, ptr %837, align 4
  %7124 = load i32, ptr %838, align 4
  %7125 = xor i32 %7123, %7124
  store i32 %7125, ptr %839, align 4
  %7126 = load i32, ptr %840, align 4
  %7127 = icmp eq i32 %7126, 255
  br i1 %7127, label %7128, label %7261

7128:                                             ; preds = %float32_mul.exit166
  %7129 = load i32, ptr %843, align 4
  %7130 = icmp ne i32 %7129, 0
  br i1 %7130, label %7137, label %7131

7131:                                             ; preds = %7128
  %7132 = load i32, ptr %841, align 4
  %7133 = icmp eq i32 %7132, 255
  br i1 %7133, label %7134, label %7243

7134:                                             ; preds = %7131
  %7135 = load i32, ptr %844, align 4
  %7136 = icmp ne i32 %7135, 0
  br i1 %7136, label %7137, label %7243

7137:                                             ; preds = %7134, %7128
  %7138 = load i32, ptr %835, align 4
  %7139 = load i32, ptr %836, align 4
  store i32 %7138, ptr %757, align 4
  store i32 %7139, ptr %758, align 4
  %7140 = load i32, ptr %757, align 4
  store i32 %7140, ptr %751, align 4
  %7141 = load i32, ptr %751, align 4
  %7142 = shl i32 %7141, 1
  %7143 = icmp ult i32 -16777216, %7142
  %7144 = zext i1 %7143 to i32
  store i32 %7144, ptr %759, align 4
  %7145 = load i32, ptr %757, align 4
  store i32 %7145, ptr %752, align 4
  %7146 = load i32, ptr %752, align 4
  %7147 = lshr i32 %7146, 22
  %7148 = and i32 %7147, 511
  %7149 = icmp eq i32 %7148, 510
  br i1 %7149, label %7150, label %float32_is_signaling_nan.exit165

7150:                                             ; preds = %7137
  %7151 = load i32, ptr %752, align 4
  %7152 = and i32 %7151, 4194303
  %7153 = icmp ne i32 %7152, 0
  br label %float32_is_signaling_nan.exit165

float32_is_signaling_nan.exit165:                 ; preds = %7137, %7150
  %7154 = phi i1 [ false, %7137 ], [ %7153, %7150 ]
  %7155 = zext i1 %7154 to i32
  store i32 %7155, ptr %760, align 4
  %7156 = load i32, ptr %758, align 4
  store i32 %7156, ptr %753, align 4
  %7157 = load i32, ptr %753, align 4
  %7158 = shl i32 %7157, 1
  %7159 = icmp ult i32 -16777216, %7158
  %7160 = zext i1 %7159 to i32
  store i32 %7160, ptr %761, align 4
  %7161 = load i32, ptr %758, align 4
  store i32 %7161, ptr %754, align 4
  %7162 = load i32, ptr %754, align 4
  %7163 = lshr i32 %7162, 22
  %7164 = and i32 %7163, 511
  %7165 = icmp eq i32 %7164, 510
  br i1 %7165, label %7166, label %float32_is_signaling_nan.exit164

7166:                                             ; preds = %float32_is_signaling_nan.exit165
  %7167 = load i32, ptr %754, align 4
  %7168 = and i32 %7167, 4194303
  %7169 = icmp ne i32 %7168, 0
  br label %float32_is_signaling_nan.exit164

float32_is_signaling_nan.exit164:                 ; preds = %float32_is_signaling_nan.exit165, %7166
  %7170 = phi i1 [ false, %float32_is_signaling_nan.exit165 ], [ %7169, %7166 ]
  %7171 = zext i1 %7170 to i32
  store i32 %7171, ptr %762, align 4
  %7172 = load i32, ptr %757, align 4
  %7173 = or i32 %7172, 4194304
  store i32 %7173, ptr %757, align 4
  %7174 = load i32, ptr %758, align 4
  %7175 = or i32 %7174, 4194304
  store i32 %7175, ptr %758, align 4
  %7176 = load i32, ptr %760, align 4
  %7177 = load i32, ptr %762, align 4
  %7178 = or i32 %7176, %7177
  %7179 = icmp ne i32 %7178, 0
  br i1 %7179, label %7180, label %7184

7180:                                             ; preds = %float32_is_signaling_nan.exit164
  store i32 16, ptr %755, align 4
  %7181 = load i32, ptr %755, align 4
  %7182 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7183 = or i32 %7182, %7181
  store i32 %7183, ptr @movlite_inline_float_exception_flags, align 4
  br label %7184

7184:                                             ; preds = %7180, %float32_is_signaling_nan.exit164
  %7185 = load i32, ptr %760, align 4
  %7186 = icmp ne i32 %7185, 0
  br i1 %7186, label %7187, label %7200

7187:                                             ; preds = %7184
  %7188 = load i32, ptr %762, align 4
  %7189 = icmp ne i32 %7188, 0
  br i1 %7189, label %7190, label %7191

7190:                                             ; preds = %7187
  br label %7214

7191:                                             ; preds = %7187
  %7192 = load i32, ptr %761, align 4
  %7193 = icmp ne i32 %7192, 0
  br i1 %7193, label %7194, label %7196

7194:                                             ; preds = %7191
  %7195 = load i32, ptr %758, align 4
  br label %7198

7196:                                             ; preds = %7191
  %7197 = load i32, ptr %757, align 4
  br label %7198

7198:                                             ; preds = %7196, %7194
  %7199 = phi i32 [ %7195, %7194 ], [ %7197, %7196 ]
  store i32 %7199, ptr %756, align 4
  br label %propagateFloat32NaN.exit163

7200:                                             ; preds = %7184
  %7201 = load i32, ptr %759, align 4
  %7202 = icmp ne i32 %7201, 0
  br i1 %7202, label %7203, label %7240

7203:                                             ; preds = %7200
  %7204 = load i32, ptr %762, align 4
  %7205 = load i32, ptr %761, align 4
  %7206 = icmp ne i32 %7205, 0
  %7207 = xor i1 %7206, true
  %7208 = zext i1 %7207 to i32
  %7209 = or i32 %7204, %7208
  %7210 = icmp ne i32 %7209, 0
  br i1 %7210, label %7211, label %7213

7211:                                             ; preds = %7203
  %7212 = load i32, ptr %757, align 4
  store i32 %7212, ptr %756, align 4
  br label %propagateFloat32NaN.exit163

7213:                                             ; preds = %7203
  br label %7214

7214:                                             ; preds = %7213, %7190
  %7215 = load i32, ptr %757, align 4
  %7216 = shl i32 %7215, 1
  %7217 = load i32, ptr %758, align 4
  %7218 = shl i32 %7217, 1
  %7219 = icmp ult i32 %7216, %7218
  br i1 %7219, label %7220, label %7222

7220:                                             ; preds = %7214
  %7221 = load i32, ptr %758, align 4
  store i32 %7221, ptr %756, align 4
  br label %propagateFloat32NaN.exit163

7222:                                             ; preds = %7214
  %7223 = load i32, ptr %758, align 4
  %7224 = shl i32 %7223, 1
  %7225 = load i32, ptr %757, align 4
  %7226 = shl i32 %7225, 1
  %7227 = icmp ult i32 %7224, %7226
  br i1 %7227, label %7228, label %7230

7228:                                             ; preds = %7222
  %7229 = load i32, ptr %757, align 4
  store i32 %7229, ptr %756, align 4
  br label %propagateFloat32NaN.exit163

7230:                                             ; preds = %7222
  %7231 = load i32, ptr %757, align 4
  %7232 = load i32, ptr %758, align 4
  %7233 = icmp ult i32 %7231, %7232
  br i1 %7233, label %7234, label %7236

7234:                                             ; preds = %7230
  %7235 = load i32, ptr %757, align 4
  br label %7238

7236:                                             ; preds = %7230
  %7237 = load i32, ptr %758, align 4
  br label %7238

7238:                                             ; preds = %7236, %7234
  %7239 = phi i32 [ %7235, %7234 ], [ %7237, %7236 ]
  store i32 %7239, ptr %756, align 4
  br label %propagateFloat32NaN.exit163

7240:                                             ; preds = %7200
  %7241 = load i32, ptr %758, align 4
  store i32 %7241, ptr %756, align 4
  br label %propagateFloat32NaN.exit163

propagateFloat32NaN.exit163:                      ; preds = %7198, %7211, %7220, %7228, %7238, %7240
  %7242 = load i32, ptr %756, align 4
  store i32 %7242, ptr %834, align 4
  br label %float32_mul.exit155

7243:                                             ; preds = %7134, %7131
  %7244 = load i32, ptr %841, align 4
  %7245 = load i32, ptr %844, align 4
  %7246 = or i32 %7244, %7245
  %7247 = icmp eq i32 %7246, 0
  br i1 %7247, label %7248, label %7252

7248:                                             ; preds = %7243
  store i32 16, ptr %763, align 4
  %7249 = load i32, ptr %763, align 4
  %7250 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7251 = or i32 %7250, %7249
  store i32 %7251, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %834, align 4
  br label %float32_mul.exit155

7252:                                             ; preds = %7243
  %7253 = load i32, ptr %839, align 4
  store i32 %7253, ptr %764, align 4
  store i32 255, ptr %765, align 4
  store i32 0, ptr %766, align 4
  %7254 = load i32, ptr %764, align 4
  %7255 = shl i32 %7254, 31
  %7256 = load i32, ptr %765, align 4
  %7257 = shl i32 %7256, 23
  %7258 = add i32 %7255, %7257
  %7259 = load i32, ptr %766, align 4
  %7260 = add i32 %7258, %7259
  store i32 %7260, ptr %834, align 4
  br label %float32_mul.exit155

7261:                                             ; preds = %float32_mul.exit166
  %7262 = load i32, ptr %841, align 4
  %7263 = icmp eq i32 %7262, 255
  br i1 %7263, label %7264, label %7391

7264:                                             ; preds = %7261
  %7265 = load i32, ptr %844, align 4
  %7266 = icmp ne i32 %7265, 0
  br i1 %7266, label %7267, label %7373

7267:                                             ; preds = %7264
  %7268 = load i32, ptr %835, align 4
  %7269 = load i32, ptr %836, align 4
  store i32 %7268, ptr %773, align 4
  store i32 %7269, ptr %774, align 4
  %7270 = load i32, ptr %773, align 4
  store i32 %7270, ptr %767, align 4
  %7271 = load i32, ptr %767, align 4
  %7272 = shl i32 %7271, 1
  %7273 = icmp ult i32 -16777216, %7272
  %7274 = zext i1 %7273 to i32
  store i32 %7274, ptr %775, align 4
  %7275 = load i32, ptr %773, align 4
  store i32 %7275, ptr %768, align 4
  %7276 = load i32, ptr %768, align 4
  %7277 = lshr i32 %7276, 22
  %7278 = and i32 %7277, 511
  %7279 = icmp eq i32 %7278, 510
  br i1 %7279, label %7280, label %float32_is_signaling_nan.exit162

7280:                                             ; preds = %7267
  %7281 = load i32, ptr %768, align 4
  %7282 = and i32 %7281, 4194303
  %7283 = icmp ne i32 %7282, 0
  br label %float32_is_signaling_nan.exit162

float32_is_signaling_nan.exit162:                 ; preds = %7267, %7280
  %7284 = phi i1 [ false, %7267 ], [ %7283, %7280 ]
  %7285 = zext i1 %7284 to i32
  store i32 %7285, ptr %776, align 4
  %7286 = load i32, ptr %774, align 4
  store i32 %7286, ptr %769, align 4
  %7287 = load i32, ptr %769, align 4
  %7288 = shl i32 %7287, 1
  %7289 = icmp ult i32 -16777216, %7288
  %7290 = zext i1 %7289 to i32
  store i32 %7290, ptr %777, align 4
  %7291 = load i32, ptr %774, align 4
  store i32 %7291, ptr %770, align 4
  %7292 = load i32, ptr %770, align 4
  %7293 = lshr i32 %7292, 22
  %7294 = and i32 %7293, 511
  %7295 = icmp eq i32 %7294, 510
  br i1 %7295, label %7296, label %float32_is_signaling_nan.exit161

7296:                                             ; preds = %float32_is_signaling_nan.exit162
  %7297 = load i32, ptr %770, align 4
  %7298 = and i32 %7297, 4194303
  %7299 = icmp ne i32 %7298, 0
  br label %float32_is_signaling_nan.exit161

float32_is_signaling_nan.exit161:                 ; preds = %float32_is_signaling_nan.exit162, %7296
  %7300 = phi i1 [ false, %float32_is_signaling_nan.exit162 ], [ %7299, %7296 ]
  %7301 = zext i1 %7300 to i32
  store i32 %7301, ptr %778, align 4
  %7302 = load i32, ptr %773, align 4
  %7303 = or i32 %7302, 4194304
  store i32 %7303, ptr %773, align 4
  %7304 = load i32, ptr %774, align 4
  %7305 = or i32 %7304, 4194304
  store i32 %7305, ptr %774, align 4
  %7306 = load i32, ptr %776, align 4
  %7307 = load i32, ptr %778, align 4
  %7308 = or i32 %7306, %7307
  %7309 = icmp ne i32 %7308, 0
  br i1 %7309, label %7310, label %7314

7310:                                             ; preds = %float32_is_signaling_nan.exit161
  store i32 16, ptr %771, align 4
  %7311 = load i32, ptr %771, align 4
  %7312 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7313 = or i32 %7312, %7311
  store i32 %7313, ptr @movlite_inline_float_exception_flags, align 4
  br label %7314

7314:                                             ; preds = %7310, %float32_is_signaling_nan.exit161
  %7315 = load i32, ptr %776, align 4
  %7316 = icmp ne i32 %7315, 0
  br i1 %7316, label %7317, label %7330

7317:                                             ; preds = %7314
  %7318 = load i32, ptr %778, align 4
  %7319 = icmp ne i32 %7318, 0
  br i1 %7319, label %7320, label %7321

7320:                                             ; preds = %7317
  br label %7344

7321:                                             ; preds = %7317
  %7322 = load i32, ptr %777, align 4
  %7323 = icmp ne i32 %7322, 0
  br i1 %7323, label %7324, label %7326

7324:                                             ; preds = %7321
  %7325 = load i32, ptr %774, align 4
  br label %7328

7326:                                             ; preds = %7321
  %7327 = load i32, ptr %773, align 4
  br label %7328

7328:                                             ; preds = %7326, %7324
  %7329 = phi i32 [ %7325, %7324 ], [ %7327, %7326 ]
  store i32 %7329, ptr %772, align 4
  br label %propagateFloat32NaN.exit160

7330:                                             ; preds = %7314
  %7331 = load i32, ptr %775, align 4
  %7332 = icmp ne i32 %7331, 0
  br i1 %7332, label %7333, label %7370

7333:                                             ; preds = %7330
  %7334 = load i32, ptr %778, align 4
  %7335 = load i32, ptr %777, align 4
  %7336 = icmp ne i32 %7335, 0
  %7337 = xor i1 %7336, true
  %7338 = zext i1 %7337 to i32
  %7339 = or i32 %7334, %7338
  %7340 = icmp ne i32 %7339, 0
  br i1 %7340, label %7341, label %7343

7341:                                             ; preds = %7333
  %7342 = load i32, ptr %773, align 4
  store i32 %7342, ptr %772, align 4
  br label %propagateFloat32NaN.exit160

7343:                                             ; preds = %7333
  br label %7344

7344:                                             ; preds = %7343, %7320
  %7345 = load i32, ptr %773, align 4
  %7346 = shl i32 %7345, 1
  %7347 = load i32, ptr %774, align 4
  %7348 = shl i32 %7347, 1
  %7349 = icmp ult i32 %7346, %7348
  br i1 %7349, label %7350, label %7352

7350:                                             ; preds = %7344
  %7351 = load i32, ptr %774, align 4
  store i32 %7351, ptr %772, align 4
  br label %propagateFloat32NaN.exit160

7352:                                             ; preds = %7344
  %7353 = load i32, ptr %774, align 4
  %7354 = shl i32 %7353, 1
  %7355 = load i32, ptr %773, align 4
  %7356 = shl i32 %7355, 1
  %7357 = icmp ult i32 %7354, %7356
  br i1 %7357, label %7358, label %7360

7358:                                             ; preds = %7352
  %7359 = load i32, ptr %773, align 4
  store i32 %7359, ptr %772, align 4
  br label %propagateFloat32NaN.exit160

7360:                                             ; preds = %7352
  %7361 = load i32, ptr %773, align 4
  %7362 = load i32, ptr %774, align 4
  %7363 = icmp ult i32 %7361, %7362
  br i1 %7363, label %7364, label %7366

7364:                                             ; preds = %7360
  %7365 = load i32, ptr %773, align 4
  br label %7368

7366:                                             ; preds = %7360
  %7367 = load i32, ptr %774, align 4
  br label %7368

7368:                                             ; preds = %7366, %7364
  %7369 = phi i32 [ %7365, %7364 ], [ %7367, %7366 ]
  store i32 %7369, ptr %772, align 4
  br label %propagateFloat32NaN.exit160

7370:                                             ; preds = %7330
  %7371 = load i32, ptr %774, align 4
  store i32 %7371, ptr %772, align 4
  br label %propagateFloat32NaN.exit160

propagateFloat32NaN.exit160:                      ; preds = %7328, %7341, %7350, %7358, %7368, %7370
  %7372 = load i32, ptr %772, align 4
  store i32 %7372, ptr %834, align 4
  br label %float32_mul.exit155

7373:                                             ; preds = %7264
  %7374 = load i32, ptr %840, align 4
  %7375 = load i32, ptr %843, align 4
  %7376 = or i32 %7374, %7375
  %7377 = icmp eq i32 %7376, 0
  br i1 %7377, label %7378, label %7382

7378:                                             ; preds = %7373
  store i32 16, ptr %779, align 4
  %7379 = load i32, ptr %779, align 4
  %7380 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7381 = or i32 %7380, %7379
  store i32 %7381, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %834, align 4
  br label %float32_mul.exit155

7382:                                             ; preds = %7373
  %7383 = load i32, ptr %839, align 4
  store i32 %7383, ptr %780, align 4
  store i32 255, ptr %781, align 4
  store i32 0, ptr %782, align 4
  %7384 = load i32, ptr %780, align 4
  %7385 = shl i32 %7384, 31
  %7386 = load i32, ptr %781, align 4
  %7387 = shl i32 %7386, 23
  %7388 = add i32 %7385, %7387
  %7389 = load i32, ptr %782, align 4
  %7390 = add i32 %7388, %7389
  store i32 %7390, ptr %834, align 4
  br label %float32_mul.exit155

7391:                                             ; preds = %7261
  %7392 = load i32, ptr %840, align 4
  %7393 = icmp eq i32 %7392, 0
  br i1 %7393, label %7394, label %7440

7394:                                             ; preds = %7391
  %7395 = load i32, ptr %843, align 4
  %7396 = icmp eq i32 %7395, 0
  br i1 %7396, label %7397, label %7406

7397:                                             ; preds = %7394
  %7398 = load i32, ptr %839, align 4
  store i32 %7398, ptr %783, align 4
  store i32 0, ptr %784, align 4
  store i32 0, ptr %785, align 4
  %7399 = load i32, ptr %783, align 4
  %7400 = shl i32 %7399, 31
  %7401 = load i32, ptr %784, align 4
  %7402 = shl i32 %7401, 23
  %7403 = add i32 %7400, %7402
  %7404 = load i32, ptr %785, align 4
  %7405 = add i32 %7403, %7404
  store i32 %7405, ptr %834, align 4
  br label %float32_mul.exit155

7406:                                             ; preds = %7394
  %7407 = load i32, ptr %843, align 4
  store i32 %7407, ptr %788, align 4
  store ptr %840, ptr %789, align 8
  store ptr %843, ptr %790, align 8
  %7408 = load i32, ptr %788, align 4
  store i32 %7408, ptr %786, align 4
  store i32 0, ptr %787, align 4
  %7409 = load i32, ptr %786, align 4
  %7410 = icmp ult i32 %7409, 65536
  br i1 %7410, label %7411, label %7416

7411:                                             ; preds = %7406
  %7412 = load i32, ptr %787, align 4
  %7413 = add nsw i32 %7412, 16
  store i32 %7413, ptr %787, align 4
  %7414 = load i32, ptr %786, align 4
  %7415 = shl i32 %7414, 16
  store i32 %7415, ptr %786, align 4
  br label %7416

7416:                                             ; preds = %7411, %7406
  %7417 = load i32, ptr %786, align 4
  %7418 = icmp ult i32 %7417, 16777216
  br i1 %7418, label %7419, label %countLeadingZeros32.exit159

7419:                                             ; preds = %7416
  %7420 = load i32, ptr %787, align 4
  %7421 = add nsw i32 %7420, 8
  store i32 %7421, ptr %787, align 4
  %7422 = load i32, ptr %786, align 4
  %7423 = shl i32 %7422, 8
  store i32 %7423, ptr %786, align 4
  br label %countLeadingZeros32.exit159

countLeadingZeros32.exit159:                      ; preds = %7416, %7419
  %7424 = load i32, ptr %786, align 4
  %7425 = lshr i32 %7424, 24
  %7426 = zext i32 %7425 to i64
  %7427 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %7426
  %7428 = load i32, ptr %7427, align 4
  %7429 = load i32, ptr %787, align 4
  %7430 = add nsw i32 %7429, %7428
  store i32 %7430, ptr %787, align 4
  %7431 = load i32, ptr %787, align 4
  %7432 = sub nsw i32 %7431, 8
  store i32 %7432, ptr %791, align 4
  %7433 = load i32, ptr %788, align 4
  %7434 = load i32, ptr %791, align 4
  %7435 = shl i32 %7433, %7434
  %7436 = load ptr, ptr %790, align 8
  store i32 %7435, ptr %7436, align 4
  %7437 = load i32, ptr %791, align 4
  %7438 = sub nsw i32 1, %7437
  %7439 = load ptr, ptr %789, align 8
  store i32 %7438, ptr %7439, align 4
  br label %7440

7440:                                             ; preds = %countLeadingZeros32.exit159, %7391
  %7441 = load i32, ptr %841, align 4
  %7442 = icmp eq i32 %7441, 0
  br i1 %7442, label %7443, label %7489

7443:                                             ; preds = %7440
  %7444 = load i32, ptr %844, align 4
  %7445 = icmp eq i32 %7444, 0
  br i1 %7445, label %7446, label %7455

7446:                                             ; preds = %7443
  %7447 = load i32, ptr %839, align 4
  store i32 %7447, ptr %792, align 4
  store i32 0, ptr %793, align 4
  store i32 0, ptr %794, align 4
  %7448 = load i32, ptr %792, align 4
  %7449 = shl i32 %7448, 31
  %7450 = load i32, ptr %793, align 4
  %7451 = shl i32 %7450, 23
  %7452 = add i32 %7449, %7451
  %7453 = load i32, ptr %794, align 4
  %7454 = add i32 %7452, %7453
  store i32 %7454, ptr %834, align 4
  br label %float32_mul.exit155

7455:                                             ; preds = %7443
  %7456 = load i32, ptr %844, align 4
  store i32 %7456, ptr %797, align 4
  store ptr %841, ptr %798, align 8
  store ptr %844, ptr %799, align 8
  %7457 = load i32, ptr %797, align 4
  store i32 %7457, ptr %795, align 4
  store i32 0, ptr %796, align 4
  %7458 = load i32, ptr %795, align 4
  %7459 = icmp ult i32 %7458, 65536
  br i1 %7459, label %7460, label %7465

7460:                                             ; preds = %7455
  %7461 = load i32, ptr %796, align 4
  %7462 = add nsw i32 %7461, 16
  store i32 %7462, ptr %796, align 4
  %7463 = load i32, ptr %795, align 4
  %7464 = shl i32 %7463, 16
  store i32 %7464, ptr %795, align 4
  br label %7465

7465:                                             ; preds = %7460, %7455
  %7466 = load i32, ptr %795, align 4
  %7467 = icmp ult i32 %7466, 16777216
  br i1 %7467, label %7468, label %countLeadingZeros32.exit158

7468:                                             ; preds = %7465
  %7469 = load i32, ptr %796, align 4
  %7470 = add nsw i32 %7469, 8
  store i32 %7470, ptr %796, align 4
  %7471 = load i32, ptr %795, align 4
  %7472 = shl i32 %7471, 8
  store i32 %7472, ptr %795, align 4
  br label %countLeadingZeros32.exit158

countLeadingZeros32.exit158:                      ; preds = %7465, %7468
  %7473 = load i32, ptr %795, align 4
  %7474 = lshr i32 %7473, 24
  %7475 = zext i32 %7474 to i64
  %7476 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %7475
  %7477 = load i32, ptr %7476, align 4
  %7478 = load i32, ptr %796, align 4
  %7479 = add nsw i32 %7478, %7477
  store i32 %7479, ptr %796, align 4
  %7480 = load i32, ptr %796, align 4
  %7481 = sub nsw i32 %7480, 8
  store i32 %7481, ptr %800, align 4
  %7482 = load i32, ptr %797, align 4
  %7483 = load i32, ptr %800, align 4
  %7484 = shl i32 %7482, %7483
  %7485 = load ptr, ptr %799, align 8
  store i32 %7484, ptr %7485, align 4
  %7486 = load i32, ptr %800, align 4
  %7487 = sub nsw i32 1, %7486
  %7488 = load ptr, ptr %798, align 8
  store i32 %7487, ptr %7488, align 4
  br label %7489

7489:                                             ; preds = %countLeadingZeros32.exit158, %7440
  %7490 = load i32, ptr %840, align 4
  %7491 = load i32, ptr %841, align 4
  %7492 = add nsw i32 %7490, %7491
  %7493 = sub nsw i32 %7492, 127
  store i32 %7493, ptr %842, align 4
  %7494 = load i32, ptr %843, align 4
  %7495 = or i32 %7494, 8388608
  %7496 = shl i32 %7495, 7
  store i32 %7496, ptr %843, align 4
  %7497 = load i32, ptr %844, align 4
  %7498 = or i32 %7497, 8388608
  %7499 = shl i32 %7498, 8
  store i32 %7499, ptr %844, align 4
  %7500 = load i32, ptr %843, align 4
  %7501 = load i32, ptr %844, align 4
  store i32 %7500, ptr %801, align 4
  store i32 %7501, ptr %802, align 4
  store ptr %845, ptr %803, align 8
  store ptr %846, ptr %804, align 8
  %7502 = load i32, ptr %801, align 4
  %7503 = trunc i32 %7502 to i16
  store i16 %7503, ptr %806, align 2
  %7504 = load i32, ptr %801, align 4
  %7505 = lshr i32 %7504, 16
  %7506 = trunc i32 %7505 to i16
  store i16 %7506, ptr %805, align 2
  %7507 = load i32, ptr %802, align 4
  %7508 = trunc i32 %7507 to i16
  store i16 %7508, ptr %808, align 2
  %7509 = load i32, ptr %802, align 4
  %7510 = lshr i32 %7509, 16
  %7511 = trunc i32 %7510 to i16
  store i16 %7511, ptr %807, align 2
  %7512 = load i16, ptr %806, align 2
  %7513 = zext i16 %7512 to i32
  %7514 = load i16, ptr %808, align 2
  %7515 = zext i16 %7514 to i32
  %7516 = mul i32 %7513, %7515
  store i32 %7516, ptr %812, align 4
  %7517 = load i16, ptr %806, align 2
  %7518 = zext i16 %7517 to i32
  %7519 = load i16, ptr %807, align 2
  %7520 = zext i16 %7519 to i32
  %7521 = mul i32 %7518, %7520
  store i32 %7521, ptr %810, align 4
  %7522 = load i16, ptr %805, align 2
  %7523 = zext i16 %7522 to i32
  %7524 = load i16, ptr %808, align 2
  %7525 = zext i16 %7524 to i32
  %7526 = mul i32 %7523, %7525
  store i32 %7526, ptr %811, align 4
  %7527 = load i16, ptr %805, align 2
  %7528 = zext i16 %7527 to i32
  %7529 = load i16, ptr %807, align 2
  %7530 = zext i16 %7529 to i32
  %7531 = mul i32 %7528, %7530
  store i32 %7531, ptr %809, align 4
  %7532 = load i32, ptr %811, align 4
  %7533 = load i32, ptr %810, align 4
  %7534 = add i32 %7533, %7532
  store i32 %7534, ptr %810, align 4
  %7535 = load i32, ptr %810, align 4
  %7536 = load i32, ptr %811, align 4
  %7537 = icmp ult i32 %7535, %7536
  %7538 = zext i1 %7537 to i32
  %7539 = shl i32 %7538, 16
  %7540 = load i32, ptr %810, align 4
  %7541 = lshr i32 %7540, 16
  %7542 = add i32 %7539, %7541
  %7543 = load i32, ptr %809, align 4
  %7544 = add i32 %7543, %7542
  store i32 %7544, ptr %809, align 4
  %7545 = load i32, ptr %810, align 4
  %7546 = shl i32 %7545, 16
  store i32 %7546, ptr %810, align 4
  %7547 = load i32, ptr %810, align 4
  %7548 = load i32, ptr %812, align 4
  %7549 = add i32 %7548, %7547
  store i32 %7549, ptr %812, align 4
  %7550 = load i32, ptr %812, align 4
  %7551 = load i32, ptr %810, align 4
  %7552 = icmp ult i32 %7550, %7551
  %7553 = zext i1 %7552 to i32
  %7554 = load i32, ptr %809, align 4
  %7555 = add i32 %7554, %7553
  store i32 %7555, ptr %809, align 4
  %7556 = load i32, ptr %812, align 4
  %7557 = load ptr, ptr %804, align 8
  store i32 %7556, ptr %7557, align 4
  %7558 = load i32, ptr %809, align 4
  %7559 = load ptr, ptr %803, align 8
  store i32 %7558, ptr %7559, align 4
  %7560 = load i32, ptr %846, align 4
  %7561 = icmp ne i32 %7560, 0
  %7562 = zext i1 %7561 to i32
  %7563 = load i32, ptr %845, align 4
  %7564 = or i32 %7563, %7562
  store i32 %7564, ptr %845, align 4
  %7565 = load i32, ptr %845, align 4
  %7566 = shl i32 %7565, 1
  %7567 = icmp sle i32 0, %7566
  br i1 %7567, label %7568, label %7573

7568:                                             ; preds = %7489
  %7569 = load i32, ptr %845, align 4
  %7570 = shl i32 %7569, 1
  store i32 %7570, ptr %845, align 4
  %7571 = load i32, ptr %842, align 4
  %7572 = add nsw i32 %7571, -1
  store i32 %7572, ptr %842, align 4
  br label %7573

7573:                                             ; preds = %7568, %7489
  %7574 = load i32, ptr %839, align 4
  %7575 = load i32, ptr %842, align 4
  %7576 = load i32, ptr %845, align 4
  store i32 %7574, ptr %826, align 4
  store i32 %7575, ptr %827, align 4
  store i32 %7576, ptr %828, align 4
  %7577 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %7577, ptr %829, align 4
  %7578 = load i32, ptr %829, align 4
  %7579 = icmp eq i32 %7578, 0
  %7580 = zext i1 %7579 to i32
  store i32 %7580, ptr %830, align 4
  store i32 64, ptr %831, align 4
  %7581 = load i32, ptr %830, align 4
  %7582 = icmp ne i32 %7581, 0
  br i1 %7582, label %7602, label %7583

7583:                                             ; preds = %7573
  %7584 = load i32, ptr %829, align 4
  %7585 = icmp eq i32 %7584, 1
  br i1 %7585, label %7586, label %7587

7586:                                             ; preds = %7583
  store i32 0, ptr %831, align 4
  br label %7601

7587:                                             ; preds = %7583
  store i32 127, ptr %831, align 4
  %7588 = load i32, ptr %826, align 4
  %7589 = icmp ne i32 %7588, 0
  br i1 %7589, label %7590, label %7595

7590:                                             ; preds = %7587
  %7591 = load i32, ptr %829, align 4
  %7592 = icmp eq i32 %7591, 3
  br i1 %7592, label %7593, label %7594

7593:                                             ; preds = %7590
  store i32 0, ptr %831, align 4
  br label %7594

7594:                                             ; preds = %7593, %7590
  br label %7600

7595:                                             ; preds = %7587
  %7596 = load i32, ptr %829, align 4
  %7597 = icmp eq i32 %7596, 2
  br i1 %7597, label %7598, label %7599

7598:                                             ; preds = %7595
  store i32 0, ptr %831, align 4
  br label %7599

7599:                                             ; preds = %7598, %7595
  br label %7600

7600:                                             ; preds = %7599, %7594
  br label %7601

7601:                                             ; preds = %7600, %7586
  br label %7602

7602:                                             ; preds = %7601, %7573
  %7603 = load i32, ptr %828, align 4
  %7604 = and i32 %7603, 127
  store i32 %7604, ptr %832, align 4
  %7605 = load i32, ptr %827, align 4
  %7606 = trunc i32 %7605 to i16
  %7607 = zext i16 %7606 to i32
  %7608 = icmp sle i32 253, %7607
  br i1 %7608, label %7609, label %7695

7609:                                             ; preds = %7602
  %7610 = load i32, ptr %827, align 4
  %7611 = icmp slt i32 253, %7610
  br i1 %7611, label %7620, label %7612

7612:                                             ; preds = %7609
  %7613 = load i32, ptr %827, align 4
  %7614 = icmp eq i32 %7613, 253
  br i1 %7614, label %7615, label %7636

7615:                                             ; preds = %7612
  %7616 = load i32, ptr %828, align 4
  %7617 = load i32, ptr %831, align 4
  %7618 = add i32 %7616, %7617
  %7619 = icmp slt i32 %7618, 0
  br i1 %7619, label %7620, label %7636

7620:                                             ; preds = %7615, %7609
  store i32 5, ptr %813, align 4
  %7621 = load i32, ptr %813, align 4
  %7622 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7623 = or i32 %7622, %7621
  store i32 %7623, ptr @movlite_inline_float_exception_flags, align 4
  %7624 = load i32, ptr %826, align 4
  store i32 %7624, ptr %814, align 4
  store i32 255, ptr %815, align 4
  store i32 0, ptr %816, align 4
  %7625 = load i32, ptr %814, align 4
  %7626 = shl i32 %7625, 31
  %7627 = load i32, ptr %815, align 4
  %7628 = shl i32 %7627, 23
  %7629 = add i32 %7626, %7628
  %7630 = load i32, ptr %816, align 4
  %7631 = add i32 %7629, %7630
  %7632 = load i32, ptr %831, align 4
  %7633 = icmp eq i32 %7632, 0
  %7634 = zext i1 %7633 to i32
  %7635 = sub i32 %7631, %7634
  store i32 %7635, ptr %825, align 4
  br label %roundAndPackFloat32.exit156

7636:                                             ; preds = %7615, %7612
  %7637 = load i32, ptr %827, align 4
  %7638 = icmp slt i32 %7637, 0
  br i1 %7638, label %7639, label %7694

7639:                                             ; preds = %7636
  %7640 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %7641 = icmp eq i32 %7640, 1
  br i1 %7641, label %7650, label %7642

7642:                                             ; preds = %7639
  %7643 = load i32, ptr %827, align 4
  %7644 = icmp slt i32 %7643, -1
  br i1 %7644, label %7650, label %7645

7645:                                             ; preds = %7642
  %7646 = load i32, ptr %828, align 4
  %7647 = load i32, ptr %831, align 4
  %7648 = add i32 %7646, %7647
  %7649 = icmp ult i32 %7648, -2147483648
  br label %7650

7650:                                             ; preds = %7645, %7642, %7639
  %7651 = phi i1 [ true, %7642 ], [ true, %7639 ], [ %7649, %7645 ]
  %7652 = zext i1 %7651 to i32
  store i32 %7652, ptr %833, align 4
  %7653 = load i32, ptr %828, align 4
  %7654 = load i32, ptr %827, align 4
  %7655 = sub nsw i32 0, %7654
  store i32 %7653, ptr %817, align 4
  store i32 %7655, ptr %818, align 4
  store ptr %828, ptr %819, align 8
  %7656 = load i32, ptr %818, align 4
  %7657 = icmp eq i32 %7656, 0
  br i1 %7657, label %7658, label %7660

7658:                                             ; preds = %7650
  %7659 = load i32, ptr %817, align 4
  store i32 %7659, ptr %820, align 4
  br label %shift32RightJamming.exit157

7660:                                             ; preds = %7650
  %7661 = load i32, ptr %818, align 4
  %7662 = icmp slt i32 %7661, 32
  br i1 %7662, label %7663, label %7675

7663:                                             ; preds = %7660
  %7664 = load i32, ptr %817, align 4
  %7665 = load i32, ptr %818, align 4
  %7666 = lshr i32 %7664, %7665
  %7667 = load i32, ptr %817, align 4
  %7668 = load i32, ptr %818, align 4
  %7669 = sub nsw i32 0, %7668
  %7670 = and i32 %7669, 31
  %7671 = shl i32 %7667, %7670
  %7672 = icmp ne i32 %7671, 0
  %7673 = zext i1 %7672 to i32
  %7674 = or i32 %7666, %7673
  store i32 %7674, ptr %820, align 4
  br label %7679

7675:                                             ; preds = %7660
  %7676 = load i32, ptr %817, align 4
  %7677 = icmp ne i32 %7676, 0
  %7678 = zext i1 %7677 to i32
  store i32 %7678, ptr %820, align 4
  br label %7679

7679:                                             ; preds = %7675, %7663
  br label %shift32RightJamming.exit157

shift32RightJamming.exit157:                      ; preds = %7658, %7679
  %7680 = load i32, ptr %820, align 4
  %7681 = load ptr, ptr %819, align 8
  store i32 %7680, ptr %7681, align 4
  store i32 0, ptr %827, align 4
  %7682 = load i32, ptr %828, align 4
  %7683 = and i32 %7682, 127
  store i32 %7683, ptr %832, align 4
  %7684 = load i32, ptr %833, align 4
  %7685 = icmp ne i32 %7684, 0
  br i1 %7685, label %7686, label %7693

7686:                                             ; preds = %shift32RightJamming.exit157
  %7687 = load i32, ptr %832, align 4
  %7688 = icmp ne i32 %7687, 0
  br i1 %7688, label %7689, label %7693

7689:                                             ; preds = %7686
  store i32 2, ptr %821, align 4
  %7690 = load i32, ptr %821, align 4
  %7691 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7692 = or i32 %7691, %7690
  store i32 %7692, ptr @movlite_inline_float_exception_flags, align 4
  br label %7693

7693:                                             ; preds = %7689, %7686, %shift32RightJamming.exit157
  br label %7694

7694:                                             ; preds = %7693, %7636
  br label %7695

7695:                                             ; preds = %7694, %7602
  %7696 = load i32, ptr %832, align 4
  %7697 = icmp ne i32 %7696, 0
  br i1 %7697, label %7698, label %7701

7698:                                             ; preds = %7695
  %7699 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7700 = or i32 %7699, 1
  store i32 %7700, ptr @movlite_inline_float_exception_flags, align 4
  br label %7701

7701:                                             ; preds = %7698, %7695
  %7702 = load i32, ptr %828, align 4
  %7703 = load i32, ptr %831, align 4
  %7704 = add i32 %7702, %7703
  %7705 = lshr i32 %7704, 7
  store i32 %7705, ptr %828, align 4
  %7706 = load i32, ptr %832, align 4
  %7707 = xor i32 %7706, 64
  %7708 = icmp eq i32 %7707, 0
  %7709 = zext i1 %7708 to i32
  %7710 = load i32, ptr %830, align 4
  %7711 = and i32 %7709, %7710
  %7712 = xor i32 %7711, -1
  %7713 = load i32, ptr %828, align 4
  %7714 = and i32 %7713, %7712
  store i32 %7714, ptr %828, align 4
  %7715 = load i32, ptr %828, align 4
  %7716 = icmp eq i32 %7715, 0
  br i1 %7716, label %7717, label %7718

7717:                                             ; preds = %7701
  store i32 0, ptr %827, align 4
  br label %7718

7718:                                             ; preds = %7717, %7701
  %7719 = load i32, ptr %826, align 4
  %7720 = load i32, ptr %827, align 4
  %7721 = load i32, ptr %828, align 4
  store i32 %7719, ptr %822, align 4
  store i32 %7720, ptr %823, align 4
  store i32 %7721, ptr %824, align 4
  %7722 = load i32, ptr %822, align 4
  %7723 = shl i32 %7722, 31
  %7724 = load i32, ptr %823, align 4
  %7725 = shl i32 %7724, 23
  %7726 = add i32 %7723, %7725
  %7727 = load i32, ptr %824, align 4
  %7728 = add i32 %7726, %7727
  store i32 %7728, ptr %825, align 4
  br label %roundAndPackFloat32.exit156

roundAndPackFloat32.exit156:                      ; preds = %7620, %7718
  %7729 = load i32, ptr %825, align 4
  store i32 %7729, ptr %834, align 4
  br label %float32_mul.exit155

float32_mul.exit155:                              ; preds = %propagateFloat32NaN.exit163, %7248, %7252, %propagateFloat32NaN.exit160, %7378, %7382, %7397, %7446, %roundAndPackFloat32.exit156
  %7730 = load i32, ptr %834, align 4
  %7731 = bitcast i32 %7730 to float
  store float %7731, ptr %2027, align 4
  store i32 0, ptr %2028, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 5) #3
  br label %7732

7732:                                             ; preds = %15802, %float32_mul.exit155
  %7733 = load i32, ptr %2028, align 4
  %7734 = icmp slt i32 %7733, 50
  store i1 false, ptr %.reg2mem, align 1
  %7735 = zext i1 %7734 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %7735, i32 7, i32 6) #3
  br i1 %7734, label %7736, label %9171

7736:                                             ; preds = %7732
  %7737 = load float, ptr %2026, align 4
  %7738 = load float, ptr %2027, align 4
  %7739 = bitcast float %7737 to i32
  %7740 = bitcast float %7738 to i32
  store i32 %7739, ptr %1029, align 4
  store i32 %7740, ptr %1030, align 4
  %7741 = load i32, ptr %1029, align 4
  store i32 %7741, ptr %847, align 4
  %7742 = load i32, ptr %847, align 4
  %7743 = lshr i32 %7742, 31
  store i32 %7743, ptr %1031, align 4
  %7744 = load i32, ptr %1030, align 4
  store i32 %7744, ptr %848, align 4
  %7745 = load i32, ptr %848, align 4
  %7746 = lshr i32 %7745, 31
  store i32 %7746, ptr %1032, align 4
  %7747 = load i32, ptr %1031, align 4
  %7748 = load i32, ptr %1032, align 4
  %7749 = icmp eq i32 %7747, %7748
  br i1 %7749, label %7750, label %8408

7750:                                             ; preds = %7736
  %7751 = load i32, ptr %1029, align 4
  %7752 = load i32, ptr %1030, align 4
  %7753 = load i32, ptr %1031, align 4
  store i32 %7751, ptr %925, align 4
  store i32 %7752, ptr %926, align 4
  store i32 %7753, ptr %927, align 4
  %7754 = load i32, ptr %925, align 4
  store i32 %7754, ptr %849, align 4
  %7755 = load i32, ptr %849, align 4
  %7756 = and i32 %7755, 8388607
  store i32 %7756, ptr %931, align 4
  %7757 = load i32, ptr %925, align 4
  store i32 %7757, ptr %850, align 4
  %7758 = load i32, ptr %850, align 4
  %7759 = lshr i32 %7758, 23
  %7760 = and i32 %7759, 255
  store i32 %7760, ptr %928, align 4
  %7761 = load i32, ptr %926, align 4
  store i32 %7761, ptr %851, align 4
  %7762 = load i32, ptr %851, align 4
  %7763 = and i32 %7762, 8388607
  store i32 %7763, ptr %932, align 4
  %7764 = load i32, ptr %926, align 4
  store i32 %7764, ptr %852, align 4
  %7765 = load i32, ptr %852, align 4
  %7766 = lshr i32 %7765, 23
  %7767 = and i32 %7766, 255
  store i32 %7767, ptr %929, align 4
  %7768 = load i32, ptr %928, align 4
  %7769 = load i32, ptr %929, align 4
  %7770 = sub nsw i32 %7768, %7769
  store i32 %7770, ptr %934, align 4
  %7771 = load i32, ptr %931, align 4
  %7772 = shl i32 %7771, 6
  store i32 %7772, ptr %931, align 4
  %7773 = load i32, ptr %932, align 4
  %7774 = shl i32 %7773, 6
  store i32 %7774, ptr %932, align 4
  %7775 = load i32, ptr %934, align 4
  %7776 = icmp slt i32 0, %7775
  br i1 %7776, label %7777, label %7930

7777:                                             ; preds = %7750
  %7778 = load i32, ptr %928, align 4
  %7779 = icmp eq i32 %7778, 255
  br i1 %7779, label %7780, label %7891

7780:                                             ; preds = %7777
  %7781 = load i32, ptr %931, align 4
  %7782 = icmp ne i32 %7781, 0
  br i1 %7782, label %7783, label %7889

7783:                                             ; preds = %7780
  %7784 = load i32, ptr %925, align 4
  %7785 = load i32, ptr %926, align 4
  store i32 %7784, ptr %859, align 4
  store i32 %7785, ptr %860, align 4
  %7786 = load i32, ptr %859, align 4
  store i32 %7786, ptr %853, align 4
  %7787 = load i32, ptr %853, align 4
  %7788 = shl i32 %7787, 1
  %7789 = icmp ult i32 -16777216, %7788
  %7790 = zext i1 %7789 to i32
  store i32 %7790, ptr %861, align 4
  %7791 = load i32, ptr %859, align 4
  store i32 %7791, ptr %854, align 4
  %7792 = load i32, ptr %854, align 4
  %7793 = lshr i32 %7792, 22
  %7794 = and i32 %7793, 511
  %7795 = icmp eq i32 %7794, 510
  br i1 %7795, label %7796, label %float32_is_signaling_nan.exit154

7796:                                             ; preds = %7783
  %7797 = load i32, ptr %854, align 4
  %7798 = and i32 %7797, 4194303
  %7799 = icmp ne i32 %7798, 0
  br label %float32_is_signaling_nan.exit154

float32_is_signaling_nan.exit154:                 ; preds = %7783, %7796
  %7800 = phi i1 [ false, %7783 ], [ %7799, %7796 ]
  %7801 = zext i1 %7800 to i32
  store i32 %7801, ptr %862, align 4
  %7802 = load i32, ptr %860, align 4
  store i32 %7802, ptr %855, align 4
  %7803 = load i32, ptr %855, align 4
  %7804 = shl i32 %7803, 1
  %7805 = icmp ult i32 -16777216, %7804
  %7806 = zext i1 %7805 to i32
  store i32 %7806, ptr %863, align 4
  %7807 = load i32, ptr %860, align 4
  store i32 %7807, ptr %856, align 4
  %7808 = load i32, ptr %856, align 4
  %7809 = lshr i32 %7808, 22
  %7810 = and i32 %7809, 511
  %7811 = icmp eq i32 %7810, 510
  br i1 %7811, label %7812, label %float32_is_signaling_nan.exit153

7812:                                             ; preds = %float32_is_signaling_nan.exit154
  %7813 = load i32, ptr %856, align 4
  %7814 = and i32 %7813, 4194303
  %7815 = icmp ne i32 %7814, 0
  br label %float32_is_signaling_nan.exit153

float32_is_signaling_nan.exit153:                 ; preds = %float32_is_signaling_nan.exit154, %7812
  %7816 = phi i1 [ false, %float32_is_signaling_nan.exit154 ], [ %7815, %7812 ]
  %7817 = zext i1 %7816 to i32
  store i32 %7817, ptr %864, align 4
  %7818 = load i32, ptr %859, align 4
  %7819 = or i32 %7818, 4194304
  store i32 %7819, ptr %859, align 4
  %7820 = load i32, ptr %860, align 4
  %7821 = or i32 %7820, 4194304
  store i32 %7821, ptr %860, align 4
  %7822 = load i32, ptr %862, align 4
  %7823 = load i32, ptr %864, align 4
  %7824 = or i32 %7822, %7823
  %7825 = icmp ne i32 %7824, 0
  br i1 %7825, label %7826, label %7830

7826:                                             ; preds = %float32_is_signaling_nan.exit153
  store i32 16, ptr %857, align 4
  %7827 = load i32, ptr %857, align 4
  %7828 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7829 = or i32 %7828, %7827
  store i32 %7829, ptr @movlite_inline_float_exception_flags, align 4
  br label %7830

7830:                                             ; preds = %7826, %float32_is_signaling_nan.exit153
  %7831 = load i32, ptr %862, align 4
  %7832 = icmp ne i32 %7831, 0
  br i1 %7832, label %7833, label %7846

7833:                                             ; preds = %7830
  %7834 = load i32, ptr %864, align 4
  %7835 = icmp ne i32 %7834, 0
  br i1 %7835, label %7836, label %7837

7836:                                             ; preds = %7833
  br label %7860

7837:                                             ; preds = %7833
  %7838 = load i32, ptr %863, align 4
  %7839 = icmp ne i32 %7838, 0
  br i1 %7839, label %7840, label %7842

7840:                                             ; preds = %7837
  %7841 = load i32, ptr %860, align 4
  br label %7844

7842:                                             ; preds = %7837
  %7843 = load i32, ptr %859, align 4
  br label %7844

7844:                                             ; preds = %7842, %7840
  %7845 = phi i32 [ %7841, %7840 ], [ %7843, %7842 ]
  store i32 %7845, ptr %858, align 4
  br label %propagateFloat32NaN.exit152

7846:                                             ; preds = %7830
  %7847 = load i32, ptr %861, align 4
  %7848 = icmp ne i32 %7847, 0
  br i1 %7848, label %7849, label %7886

7849:                                             ; preds = %7846
  %7850 = load i32, ptr %864, align 4
  %7851 = load i32, ptr %863, align 4
  %7852 = icmp ne i32 %7851, 0
  %7853 = xor i1 %7852, true
  %7854 = zext i1 %7853 to i32
  %7855 = or i32 %7850, %7854
  %7856 = icmp ne i32 %7855, 0
  br i1 %7856, label %7857, label %7859

7857:                                             ; preds = %7849
  %7858 = load i32, ptr %859, align 4
  store i32 %7858, ptr %858, align 4
  br label %propagateFloat32NaN.exit152

7859:                                             ; preds = %7849
  br label %7860

7860:                                             ; preds = %7859, %7836
  %7861 = load i32, ptr %859, align 4
  %7862 = shl i32 %7861, 1
  %7863 = load i32, ptr %860, align 4
  %7864 = shl i32 %7863, 1
  %7865 = icmp ult i32 %7862, %7864
  br i1 %7865, label %7866, label %7868

7866:                                             ; preds = %7860
  %7867 = load i32, ptr %860, align 4
  store i32 %7867, ptr %858, align 4
  br label %propagateFloat32NaN.exit152

7868:                                             ; preds = %7860
  %7869 = load i32, ptr %860, align 4
  %7870 = shl i32 %7869, 1
  %7871 = load i32, ptr %859, align 4
  %7872 = shl i32 %7871, 1
  %7873 = icmp ult i32 %7870, %7872
  br i1 %7873, label %7874, label %7876

7874:                                             ; preds = %7868
  %7875 = load i32, ptr %859, align 4
  store i32 %7875, ptr %858, align 4
  br label %propagateFloat32NaN.exit152

7876:                                             ; preds = %7868
  %7877 = load i32, ptr %859, align 4
  %7878 = load i32, ptr %860, align 4
  %7879 = icmp ult i32 %7877, %7878
  br i1 %7879, label %7880, label %7882

7880:                                             ; preds = %7876
  %7881 = load i32, ptr %859, align 4
  br label %7884

7882:                                             ; preds = %7876
  %7883 = load i32, ptr %860, align 4
  br label %7884

7884:                                             ; preds = %7882, %7880
  %7885 = phi i32 [ %7881, %7880 ], [ %7883, %7882 ]
  store i32 %7885, ptr %858, align 4
  br label %propagateFloat32NaN.exit152

7886:                                             ; preds = %7846
  %7887 = load i32, ptr %860, align 4
  store i32 %7887, ptr %858, align 4
  br label %propagateFloat32NaN.exit152

propagateFloat32NaN.exit152:                      ; preds = %7844, %7857, %7866, %7874, %7884, %7886
  %7888 = load i32, ptr %858, align 4
  store i32 %7888, ptr %924, align 4
  br label %addFloat32Sigs.exit141

7889:                                             ; preds = %7780
  %7890 = load i32, ptr %925, align 4
  store i32 %7890, ptr %924, align 4
  br label %addFloat32Sigs.exit141

7891:                                             ; preds = %7777
  %7892 = load i32, ptr %929, align 4
  %7893 = icmp eq i32 %7892, 0
  br i1 %7893, label %7894, label %7897

7894:                                             ; preds = %7891
  %7895 = load i32, ptr %934, align 4
  %7896 = add nsw i32 %7895, -1
  store i32 %7896, ptr %934, align 4
  br label %7900

7897:                                             ; preds = %7891
  %7898 = load i32, ptr %932, align 4
  %7899 = or i32 %7898, 536870912
  store i32 %7899, ptr %932, align 4
  br label %7900

7900:                                             ; preds = %7897, %7894
  %7901 = load i32, ptr %932, align 4
  %7902 = load i32, ptr %934, align 4
  store i32 %7901, ptr %865, align 4
  store i32 %7902, ptr %866, align 4
  store ptr %932, ptr %867, align 8
  %7903 = load i32, ptr %866, align 4
  %7904 = icmp eq i32 %7903, 0
  br i1 %7904, label %7905, label %7907

7905:                                             ; preds = %7900
  %7906 = load i32, ptr %865, align 4
  store i32 %7906, ptr %868, align 4
  br label %shift32RightJamming.exit151

7907:                                             ; preds = %7900
  %7908 = load i32, ptr %866, align 4
  %7909 = icmp slt i32 %7908, 32
  br i1 %7909, label %7910, label %7922

7910:                                             ; preds = %7907
  %7911 = load i32, ptr %865, align 4
  %7912 = load i32, ptr %866, align 4
  %7913 = lshr i32 %7911, %7912
  %7914 = load i32, ptr %865, align 4
  %7915 = load i32, ptr %866, align 4
  %7916 = sub nsw i32 0, %7915
  %7917 = and i32 %7916, 31
  %7918 = shl i32 %7914, %7917
  %7919 = icmp ne i32 %7918, 0
  %7920 = zext i1 %7919 to i32
  %7921 = or i32 %7913, %7920
  store i32 %7921, ptr %868, align 4
  br label %7926

7922:                                             ; preds = %7907
  %7923 = load i32, ptr %865, align 4
  %7924 = icmp ne i32 %7923, 0
  %7925 = zext i1 %7924 to i32
  store i32 %7925, ptr %868, align 4
  br label %7926

7926:                                             ; preds = %7922, %7910
  br label %shift32RightJamming.exit151

shift32RightJamming.exit151:                      ; preds = %7905, %7926
  %7927 = load i32, ptr %868, align 4
  %7928 = load ptr, ptr %867, align 8
  store i32 %7927, ptr %7928, align 4
  %7929 = load i32, ptr %928, align 4
  store i32 %7929, ptr %930, align 4
  br label %8232

7930:                                             ; preds = %7750
  %7931 = load i32, ptr %934, align 4
  %7932 = icmp slt i32 %7931, 0
  br i1 %7932, label %7933, label %8094

7933:                                             ; preds = %7930
  %7934 = load i32, ptr %929, align 4
  %7935 = icmp eq i32 %7934, 255
  br i1 %7935, label %7936, label %8054

7936:                                             ; preds = %7933
  %7937 = load i32, ptr %932, align 4
  %7938 = icmp ne i32 %7937, 0
  br i1 %7938, label %7939, label %8045

7939:                                             ; preds = %7936
  %7940 = load i32, ptr %925, align 4
  %7941 = load i32, ptr %926, align 4
  store i32 %7940, ptr %875, align 4
  store i32 %7941, ptr %876, align 4
  %7942 = load i32, ptr %875, align 4
  store i32 %7942, ptr %869, align 4
  %7943 = load i32, ptr %869, align 4
  %7944 = shl i32 %7943, 1
  %7945 = icmp ult i32 -16777216, %7944
  %7946 = zext i1 %7945 to i32
  store i32 %7946, ptr %877, align 4
  %7947 = load i32, ptr %875, align 4
  store i32 %7947, ptr %870, align 4
  %7948 = load i32, ptr %870, align 4
  %7949 = lshr i32 %7948, 22
  %7950 = and i32 %7949, 511
  %7951 = icmp eq i32 %7950, 510
  br i1 %7951, label %7952, label %float32_is_signaling_nan.exit150

7952:                                             ; preds = %7939
  %7953 = load i32, ptr %870, align 4
  %7954 = and i32 %7953, 4194303
  %7955 = icmp ne i32 %7954, 0
  br label %float32_is_signaling_nan.exit150

float32_is_signaling_nan.exit150:                 ; preds = %7939, %7952
  %7956 = phi i1 [ false, %7939 ], [ %7955, %7952 ]
  %7957 = zext i1 %7956 to i32
  store i32 %7957, ptr %878, align 4
  %7958 = load i32, ptr %876, align 4
  store i32 %7958, ptr %871, align 4
  %7959 = load i32, ptr %871, align 4
  %7960 = shl i32 %7959, 1
  %7961 = icmp ult i32 -16777216, %7960
  %7962 = zext i1 %7961 to i32
  store i32 %7962, ptr %879, align 4
  %7963 = load i32, ptr %876, align 4
  store i32 %7963, ptr %872, align 4
  %7964 = load i32, ptr %872, align 4
  %7965 = lshr i32 %7964, 22
  %7966 = and i32 %7965, 511
  %7967 = icmp eq i32 %7966, 510
  br i1 %7967, label %7968, label %float32_is_signaling_nan.exit149

7968:                                             ; preds = %float32_is_signaling_nan.exit150
  %7969 = load i32, ptr %872, align 4
  %7970 = and i32 %7969, 4194303
  %7971 = icmp ne i32 %7970, 0
  br label %float32_is_signaling_nan.exit149

float32_is_signaling_nan.exit149:                 ; preds = %float32_is_signaling_nan.exit150, %7968
  %7972 = phi i1 [ false, %float32_is_signaling_nan.exit150 ], [ %7971, %7968 ]
  %7973 = zext i1 %7972 to i32
  store i32 %7973, ptr %880, align 4
  %7974 = load i32, ptr %875, align 4
  %7975 = or i32 %7974, 4194304
  store i32 %7975, ptr %875, align 4
  %7976 = load i32, ptr %876, align 4
  %7977 = or i32 %7976, 4194304
  store i32 %7977, ptr %876, align 4
  %7978 = load i32, ptr %878, align 4
  %7979 = load i32, ptr %880, align 4
  %7980 = or i32 %7978, %7979
  %7981 = icmp ne i32 %7980, 0
  br i1 %7981, label %7982, label %7986

7982:                                             ; preds = %float32_is_signaling_nan.exit149
  store i32 16, ptr %873, align 4
  %7983 = load i32, ptr %873, align 4
  %7984 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %7985 = or i32 %7984, %7983
  store i32 %7985, ptr @movlite_inline_float_exception_flags, align 4
  br label %7986

7986:                                             ; preds = %7982, %float32_is_signaling_nan.exit149
  %7987 = load i32, ptr %878, align 4
  %7988 = icmp ne i32 %7987, 0
  br i1 %7988, label %7989, label %8002

7989:                                             ; preds = %7986
  %7990 = load i32, ptr %880, align 4
  %7991 = icmp ne i32 %7990, 0
  br i1 %7991, label %7992, label %7993

7992:                                             ; preds = %7989
  br label %8016

7993:                                             ; preds = %7989
  %7994 = load i32, ptr %879, align 4
  %7995 = icmp ne i32 %7994, 0
  br i1 %7995, label %7996, label %7998

7996:                                             ; preds = %7993
  %7997 = load i32, ptr %876, align 4
  br label %8000

7998:                                             ; preds = %7993
  %7999 = load i32, ptr %875, align 4
  br label %8000

8000:                                             ; preds = %7998, %7996
  %8001 = phi i32 [ %7997, %7996 ], [ %7999, %7998 ]
  store i32 %8001, ptr %874, align 4
  br label %propagateFloat32NaN.exit148

8002:                                             ; preds = %7986
  %8003 = load i32, ptr %877, align 4
  %8004 = icmp ne i32 %8003, 0
  br i1 %8004, label %8005, label %8042

8005:                                             ; preds = %8002
  %8006 = load i32, ptr %880, align 4
  %8007 = load i32, ptr %879, align 4
  %8008 = icmp ne i32 %8007, 0
  %8009 = xor i1 %8008, true
  %8010 = zext i1 %8009 to i32
  %8011 = or i32 %8006, %8010
  %8012 = icmp ne i32 %8011, 0
  br i1 %8012, label %8013, label %8015

8013:                                             ; preds = %8005
  %8014 = load i32, ptr %875, align 4
  store i32 %8014, ptr %874, align 4
  br label %propagateFloat32NaN.exit148

8015:                                             ; preds = %8005
  br label %8016

8016:                                             ; preds = %8015, %7992
  %8017 = load i32, ptr %875, align 4
  %8018 = shl i32 %8017, 1
  %8019 = load i32, ptr %876, align 4
  %8020 = shl i32 %8019, 1
  %8021 = icmp ult i32 %8018, %8020
  br i1 %8021, label %8022, label %8024

8022:                                             ; preds = %8016
  %8023 = load i32, ptr %876, align 4
  store i32 %8023, ptr %874, align 4
  br label %propagateFloat32NaN.exit148

8024:                                             ; preds = %8016
  %8025 = load i32, ptr %876, align 4
  %8026 = shl i32 %8025, 1
  %8027 = load i32, ptr %875, align 4
  %8028 = shl i32 %8027, 1
  %8029 = icmp ult i32 %8026, %8028
  br i1 %8029, label %8030, label %8032

8030:                                             ; preds = %8024
  %8031 = load i32, ptr %875, align 4
  store i32 %8031, ptr %874, align 4
  br label %propagateFloat32NaN.exit148

8032:                                             ; preds = %8024
  %8033 = load i32, ptr %875, align 4
  %8034 = load i32, ptr %876, align 4
  %8035 = icmp ult i32 %8033, %8034
  br i1 %8035, label %8036, label %8038

8036:                                             ; preds = %8032
  %8037 = load i32, ptr %875, align 4
  br label %8040

8038:                                             ; preds = %8032
  %8039 = load i32, ptr %876, align 4
  br label %8040

8040:                                             ; preds = %8038, %8036
  %8041 = phi i32 [ %8037, %8036 ], [ %8039, %8038 ]
  store i32 %8041, ptr %874, align 4
  br label %propagateFloat32NaN.exit148

8042:                                             ; preds = %8002
  %8043 = load i32, ptr %876, align 4
  store i32 %8043, ptr %874, align 4
  br label %propagateFloat32NaN.exit148

propagateFloat32NaN.exit148:                      ; preds = %8000, %8013, %8022, %8030, %8040, %8042
  %8044 = load i32, ptr %874, align 4
  store i32 %8044, ptr %924, align 4
  br label %addFloat32Sigs.exit141

8045:                                             ; preds = %7936
  %8046 = load i32, ptr %927, align 4
  store i32 %8046, ptr %881, align 4
  store i32 255, ptr %882, align 4
  store i32 0, ptr %883, align 4
  %8047 = load i32, ptr %881, align 4
  %8048 = shl i32 %8047, 31
  %8049 = load i32, ptr %882, align 4
  %8050 = shl i32 %8049, 23
  %8051 = add i32 %8048, %8050
  %8052 = load i32, ptr %883, align 4
  %8053 = add i32 %8051, %8052
  store i32 %8053, ptr %924, align 4
  br label %addFloat32Sigs.exit141

8054:                                             ; preds = %7933
  %8055 = load i32, ptr %928, align 4
  %8056 = icmp eq i32 %8055, 0
  br i1 %8056, label %8057, label %8060

8057:                                             ; preds = %8054
  %8058 = load i32, ptr %934, align 4
  %8059 = add nsw i32 %8058, 1
  store i32 %8059, ptr %934, align 4
  br label %8063

8060:                                             ; preds = %8054
  %8061 = load i32, ptr %931, align 4
  %8062 = or i32 %8061, 536870912
  store i32 %8062, ptr %931, align 4
  br label %8063

8063:                                             ; preds = %8060, %8057
  %8064 = load i32, ptr %931, align 4
  %8065 = load i32, ptr %934, align 4
  %8066 = sub nsw i32 0, %8065
  store i32 %8064, ptr %884, align 4
  store i32 %8066, ptr %885, align 4
  store ptr %931, ptr %886, align 8
  %8067 = load i32, ptr %885, align 4
  %8068 = icmp eq i32 %8067, 0
  br i1 %8068, label %8069, label %8071

8069:                                             ; preds = %8063
  %8070 = load i32, ptr %884, align 4
  store i32 %8070, ptr %887, align 4
  br label %shift32RightJamming.exit147

8071:                                             ; preds = %8063
  %8072 = load i32, ptr %885, align 4
  %8073 = icmp slt i32 %8072, 32
  br i1 %8073, label %8074, label %8086

8074:                                             ; preds = %8071
  %8075 = load i32, ptr %884, align 4
  %8076 = load i32, ptr %885, align 4
  %8077 = lshr i32 %8075, %8076
  %8078 = load i32, ptr %884, align 4
  %8079 = load i32, ptr %885, align 4
  %8080 = sub nsw i32 0, %8079
  %8081 = and i32 %8080, 31
  %8082 = shl i32 %8078, %8081
  %8083 = icmp ne i32 %8082, 0
  %8084 = zext i1 %8083 to i32
  %8085 = or i32 %8077, %8084
  store i32 %8085, ptr %887, align 4
  br label %8090

8086:                                             ; preds = %8071
  %8087 = load i32, ptr %884, align 4
  %8088 = icmp ne i32 %8087, 0
  %8089 = zext i1 %8088 to i32
  store i32 %8089, ptr %887, align 4
  br label %8090

8090:                                             ; preds = %8086, %8074
  br label %shift32RightJamming.exit147

shift32RightJamming.exit147:                      ; preds = %8069, %8090
  %8091 = load i32, ptr %887, align 4
  %8092 = load ptr, ptr %886, align 8
  store i32 %8091, ptr %8092, align 4
  %8093 = load i32, ptr %929, align 4
  store i32 %8093, ptr %930, align 4
  br label %8232

8094:                                             ; preds = %7930
  %8095 = load i32, ptr %928, align 4
  %8096 = icmp eq i32 %8095, 255
  br i1 %8096, label %8097, label %8210

8097:                                             ; preds = %8094
  %8098 = load i32, ptr %931, align 4
  %8099 = load i32, ptr %932, align 4
  %8100 = or i32 %8098, %8099
  %8101 = icmp ne i32 %8100, 0
  br i1 %8101, label %8102, label %8208

8102:                                             ; preds = %8097
  %8103 = load i32, ptr %925, align 4
  %8104 = load i32, ptr %926, align 4
  store i32 %8103, ptr %894, align 4
  store i32 %8104, ptr %895, align 4
  %8105 = load i32, ptr %894, align 4
  store i32 %8105, ptr %888, align 4
  %8106 = load i32, ptr %888, align 4
  %8107 = shl i32 %8106, 1
  %8108 = icmp ult i32 -16777216, %8107
  %8109 = zext i1 %8108 to i32
  store i32 %8109, ptr %896, align 4
  %8110 = load i32, ptr %894, align 4
  store i32 %8110, ptr %889, align 4
  %8111 = load i32, ptr %889, align 4
  %8112 = lshr i32 %8111, 22
  %8113 = and i32 %8112, 511
  %8114 = icmp eq i32 %8113, 510
  br i1 %8114, label %8115, label %float32_is_signaling_nan.exit146

8115:                                             ; preds = %8102
  %8116 = load i32, ptr %889, align 4
  %8117 = and i32 %8116, 4194303
  %8118 = icmp ne i32 %8117, 0
  br label %float32_is_signaling_nan.exit146

float32_is_signaling_nan.exit146:                 ; preds = %8102, %8115
  %8119 = phi i1 [ false, %8102 ], [ %8118, %8115 ]
  %8120 = zext i1 %8119 to i32
  store i32 %8120, ptr %897, align 4
  %8121 = load i32, ptr %895, align 4
  store i32 %8121, ptr %890, align 4
  %8122 = load i32, ptr %890, align 4
  %8123 = shl i32 %8122, 1
  %8124 = icmp ult i32 -16777216, %8123
  %8125 = zext i1 %8124 to i32
  store i32 %8125, ptr %898, align 4
  %8126 = load i32, ptr %895, align 4
  store i32 %8126, ptr %891, align 4
  %8127 = load i32, ptr %891, align 4
  %8128 = lshr i32 %8127, 22
  %8129 = and i32 %8128, 511
  %8130 = icmp eq i32 %8129, 510
  br i1 %8130, label %8131, label %float32_is_signaling_nan.exit145

8131:                                             ; preds = %float32_is_signaling_nan.exit146
  %8132 = load i32, ptr %891, align 4
  %8133 = and i32 %8132, 4194303
  %8134 = icmp ne i32 %8133, 0
  br label %float32_is_signaling_nan.exit145

float32_is_signaling_nan.exit145:                 ; preds = %float32_is_signaling_nan.exit146, %8131
  %8135 = phi i1 [ false, %float32_is_signaling_nan.exit146 ], [ %8134, %8131 ]
  %8136 = zext i1 %8135 to i32
  store i32 %8136, ptr %899, align 4
  %8137 = load i32, ptr %894, align 4
  %8138 = or i32 %8137, 4194304
  store i32 %8138, ptr %894, align 4
  %8139 = load i32, ptr %895, align 4
  %8140 = or i32 %8139, 4194304
  store i32 %8140, ptr %895, align 4
  %8141 = load i32, ptr %897, align 4
  %8142 = load i32, ptr %899, align 4
  %8143 = or i32 %8141, %8142
  %8144 = icmp ne i32 %8143, 0
  br i1 %8144, label %8145, label %8149

8145:                                             ; preds = %float32_is_signaling_nan.exit145
  store i32 16, ptr %892, align 4
  %8146 = load i32, ptr %892, align 4
  %8147 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8148 = or i32 %8147, %8146
  store i32 %8148, ptr @movlite_inline_float_exception_flags, align 4
  br label %8149

8149:                                             ; preds = %8145, %float32_is_signaling_nan.exit145
  %8150 = load i32, ptr %897, align 4
  %8151 = icmp ne i32 %8150, 0
  br i1 %8151, label %8152, label %8165

8152:                                             ; preds = %8149
  %8153 = load i32, ptr %899, align 4
  %8154 = icmp ne i32 %8153, 0
  br i1 %8154, label %8155, label %8156

8155:                                             ; preds = %8152
  br label %8179

8156:                                             ; preds = %8152
  %8157 = load i32, ptr %898, align 4
  %8158 = icmp ne i32 %8157, 0
  br i1 %8158, label %8159, label %8161

8159:                                             ; preds = %8156
  %8160 = load i32, ptr %895, align 4
  br label %8163

8161:                                             ; preds = %8156
  %8162 = load i32, ptr %894, align 4
  br label %8163

8163:                                             ; preds = %8161, %8159
  %8164 = phi i32 [ %8160, %8159 ], [ %8162, %8161 ]
  store i32 %8164, ptr %893, align 4
  br label %propagateFloat32NaN.exit144

8165:                                             ; preds = %8149
  %8166 = load i32, ptr %896, align 4
  %8167 = icmp ne i32 %8166, 0
  br i1 %8167, label %8168, label %8205

8168:                                             ; preds = %8165
  %8169 = load i32, ptr %899, align 4
  %8170 = load i32, ptr %898, align 4
  %8171 = icmp ne i32 %8170, 0
  %8172 = xor i1 %8171, true
  %8173 = zext i1 %8172 to i32
  %8174 = or i32 %8169, %8173
  %8175 = icmp ne i32 %8174, 0
  br i1 %8175, label %8176, label %8178

8176:                                             ; preds = %8168
  %8177 = load i32, ptr %894, align 4
  store i32 %8177, ptr %893, align 4
  br label %propagateFloat32NaN.exit144

8178:                                             ; preds = %8168
  br label %8179

8179:                                             ; preds = %8178, %8155
  %8180 = load i32, ptr %894, align 4
  %8181 = shl i32 %8180, 1
  %8182 = load i32, ptr %895, align 4
  %8183 = shl i32 %8182, 1
  %8184 = icmp ult i32 %8181, %8183
  br i1 %8184, label %8185, label %8187

8185:                                             ; preds = %8179
  %8186 = load i32, ptr %895, align 4
  store i32 %8186, ptr %893, align 4
  br label %propagateFloat32NaN.exit144

8187:                                             ; preds = %8179
  %8188 = load i32, ptr %895, align 4
  %8189 = shl i32 %8188, 1
  %8190 = load i32, ptr %894, align 4
  %8191 = shl i32 %8190, 1
  %8192 = icmp ult i32 %8189, %8191
  br i1 %8192, label %8193, label %8195

8193:                                             ; preds = %8187
  %8194 = load i32, ptr %894, align 4
  store i32 %8194, ptr %893, align 4
  br label %propagateFloat32NaN.exit144

8195:                                             ; preds = %8187
  %8196 = load i32, ptr %894, align 4
  %8197 = load i32, ptr %895, align 4
  %8198 = icmp ult i32 %8196, %8197
  br i1 %8198, label %8199, label %8201

8199:                                             ; preds = %8195
  %8200 = load i32, ptr %894, align 4
  br label %8203

8201:                                             ; preds = %8195
  %8202 = load i32, ptr %895, align 4
  br label %8203

8203:                                             ; preds = %8201, %8199
  %8204 = phi i32 [ %8200, %8199 ], [ %8202, %8201 ]
  store i32 %8204, ptr %893, align 4
  br label %propagateFloat32NaN.exit144

8205:                                             ; preds = %8165
  %8206 = load i32, ptr %895, align 4
  store i32 %8206, ptr %893, align 4
  br label %propagateFloat32NaN.exit144

propagateFloat32NaN.exit144:                      ; preds = %8163, %8176, %8185, %8193, %8203, %8205
  %8207 = load i32, ptr %893, align 4
  store i32 %8207, ptr %924, align 4
  br label %addFloat32Sigs.exit141

8208:                                             ; preds = %8097
  %8209 = load i32, ptr %925, align 4
  store i32 %8209, ptr %924, align 4
  br label %addFloat32Sigs.exit141

8210:                                             ; preds = %8094
  %8211 = load i32, ptr %928, align 4
  %8212 = icmp eq i32 %8211, 0
  br i1 %8212, label %8213, label %8226

8213:                                             ; preds = %8210
  %8214 = load i32, ptr %927, align 4
  %8215 = load i32, ptr %931, align 4
  %8216 = load i32, ptr %932, align 4
  %8217 = add i32 %8215, %8216
  %8218 = lshr i32 %8217, 6
  store i32 %8214, ptr %900, align 4
  store i32 0, ptr %901, align 4
  store i32 %8218, ptr %902, align 4
  %8219 = load i32, ptr %900, align 4
  %8220 = shl i32 %8219, 31
  %8221 = load i32, ptr %901, align 4
  %8222 = shl i32 %8221, 23
  %8223 = add i32 %8220, %8222
  %8224 = load i32, ptr %902, align 4
  %8225 = add i32 %8223, %8224
  store i32 %8225, ptr %924, align 4
  br label %addFloat32Sigs.exit141

8226:                                             ; preds = %8210
  %8227 = load i32, ptr %931, align 4
  %8228 = add i32 1073741824, %8227
  %8229 = load i32, ptr %932, align 4
  %8230 = add i32 %8228, %8229
  store i32 %8230, ptr %933, align 4
  %8231 = load i32, ptr %928, align 4
  store i32 %8231, ptr %930, align 4
  br label %8250

8232:                                             ; preds = %shift32RightJamming.exit147, %shift32RightJamming.exit151
  %8233 = load i32, ptr %931, align 4
  %8234 = or i32 %8233, 536870912
  store i32 %8234, ptr %931, align 4
  %8235 = load i32, ptr %931, align 4
  %8236 = load i32, ptr %932, align 4
  %8237 = add i32 %8235, %8236
  %8238 = shl i32 %8237, 1
  store i32 %8238, ptr %933, align 4
  %8239 = load i32, ptr %930, align 4
  %8240 = add nsw i32 %8239, -1
  store i32 %8240, ptr %930, align 4
  %8241 = load i32, ptr %933, align 4
  %8242 = icmp slt i32 %8241, 0
  br i1 %8242, label %8243, label %8249

8243:                                             ; preds = %8232
  %8244 = load i32, ptr %931, align 4
  %8245 = load i32, ptr %932, align 4
  %8246 = add i32 %8244, %8245
  store i32 %8246, ptr %933, align 4
  %8247 = load i32, ptr %930, align 4
  %8248 = add nsw i32 %8247, 1
  store i32 %8248, ptr %930, align 4
  br label %8249

8249:                                             ; preds = %8243, %8232
  br label %8250

8250:                                             ; preds = %8249, %8226
  %8251 = load i32, ptr %927, align 4
  %8252 = load i32, ptr %930, align 4
  %8253 = load i32, ptr %933, align 4
  store i32 %8251, ptr %916, align 4
  store i32 %8252, ptr %917, align 4
  store i32 %8253, ptr %918, align 4
  %8254 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %8254, ptr %919, align 4
  %8255 = load i32, ptr %919, align 4
  %8256 = icmp eq i32 %8255, 0
  %8257 = zext i1 %8256 to i32
  store i32 %8257, ptr %920, align 4
  store i32 64, ptr %921, align 4
  %8258 = load i32, ptr %920, align 4
  %8259 = icmp ne i32 %8258, 0
  br i1 %8259, label %8279, label %8260

8260:                                             ; preds = %8250
  %8261 = load i32, ptr %919, align 4
  %8262 = icmp eq i32 %8261, 1
  br i1 %8262, label %8263, label %8264

8263:                                             ; preds = %8260
  store i32 0, ptr %921, align 4
  br label %8278

8264:                                             ; preds = %8260
  store i32 127, ptr %921, align 4
  %8265 = load i32, ptr %916, align 4
  %8266 = icmp ne i32 %8265, 0
  br i1 %8266, label %8267, label %8272

8267:                                             ; preds = %8264
  %8268 = load i32, ptr %919, align 4
  %8269 = icmp eq i32 %8268, 3
  br i1 %8269, label %8270, label %8271

8270:                                             ; preds = %8267
  store i32 0, ptr %921, align 4
  br label %8271

8271:                                             ; preds = %8270, %8267
  br label %8277

8272:                                             ; preds = %8264
  %8273 = load i32, ptr %919, align 4
  %8274 = icmp eq i32 %8273, 2
  br i1 %8274, label %8275, label %8276

8275:                                             ; preds = %8272
  store i32 0, ptr %921, align 4
  br label %8276

8276:                                             ; preds = %8275, %8272
  br label %8277

8277:                                             ; preds = %8276, %8271
  br label %8278

8278:                                             ; preds = %8277, %8263
  br label %8279

8279:                                             ; preds = %8278, %8250
  %8280 = load i32, ptr %918, align 4
  %8281 = and i32 %8280, 127
  store i32 %8281, ptr %922, align 4
  %8282 = load i32, ptr %917, align 4
  %8283 = trunc i32 %8282 to i16
  %8284 = zext i16 %8283 to i32
  %8285 = icmp sle i32 253, %8284
  br i1 %8285, label %8286, label %8372

8286:                                             ; preds = %8279
  %8287 = load i32, ptr %917, align 4
  %8288 = icmp slt i32 253, %8287
  br i1 %8288, label %8297, label %8289

8289:                                             ; preds = %8286
  %8290 = load i32, ptr %917, align 4
  %8291 = icmp eq i32 %8290, 253
  br i1 %8291, label %8292, label %8313

8292:                                             ; preds = %8289
  %8293 = load i32, ptr %918, align 4
  %8294 = load i32, ptr %921, align 4
  %8295 = add i32 %8293, %8294
  %8296 = icmp slt i32 %8295, 0
  br i1 %8296, label %8297, label %8313

8297:                                             ; preds = %8292, %8286
  store i32 5, ptr %903, align 4
  %8298 = load i32, ptr %903, align 4
  %8299 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8300 = or i32 %8299, %8298
  store i32 %8300, ptr @movlite_inline_float_exception_flags, align 4
  %8301 = load i32, ptr %916, align 4
  store i32 %8301, ptr %904, align 4
  store i32 255, ptr %905, align 4
  store i32 0, ptr %906, align 4
  %8302 = load i32, ptr %904, align 4
  %8303 = shl i32 %8302, 31
  %8304 = load i32, ptr %905, align 4
  %8305 = shl i32 %8304, 23
  %8306 = add i32 %8303, %8305
  %8307 = load i32, ptr %906, align 4
  %8308 = add i32 %8306, %8307
  %8309 = load i32, ptr %921, align 4
  %8310 = icmp eq i32 %8309, 0
  %8311 = zext i1 %8310 to i32
  %8312 = sub i32 %8308, %8311
  store i32 %8312, ptr %915, align 4
  br label %roundAndPackFloat32.exit142

8313:                                             ; preds = %8292, %8289
  %8314 = load i32, ptr %917, align 4
  %8315 = icmp slt i32 %8314, 0
  br i1 %8315, label %8316, label %8371

8316:                                             ; preds = %8313
  %8317 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %8318 = icmp eq i32 %8317, 1
  br i1 %8318, label %8327, label %8319

8319:                                             ; preds = %8316
  %8320 = load i32, ptr %917, align 4
  %8321 = icmp slt i32 %8320, -1
  br i1 %8321, label %8327, label %8322

8322:                                             ; preds = %8319
  %8323 = load i32, ptr %918, align 4
  %8324 = load i32, ptr %921, align 4
  %8325 = add i32 %8323, %8324
  %8326 = icmp ult i32 %8325, -2147483648
  br label %8327

8327:                                             ; preds = %8322, %8319, %8316
  %8328 = phi i1 [ true, %8319 ], [ true, %8316 ], [ %8326, %8322 ]
  %8329 = zext i1 %8328 to i32
  store i32 %8329, ptr %923, align 4
  %8330 = load i32, ptr %918, align 4
  %8331 = load i32, ptr %917, align 4
  %8332 = sub nsw i32 0, %8331
  store i32 %8330, ptr %907, align 4
  store i32 %8332, ptr %908, align 4
  store ptr %918, ptr %909, align 8
  %8333 = load i32, ptr %908, align 4
  %8334 = icmp eq i32 %8333, 0
  br i1 %8334, label %8335, label %8337

8335:                                             ; preds = %8327
  %8336 = load i32, ptr %907, align 4
  store i32 %8336, ptr %910, align 4
  br label %shift32RightJamming.exit143

8337:                                             ; preds = %8327
  %8338 = load i32, ptr %908, align 4
  %8339 = icmp slt i32 %8338, 32
  br i1 %8339, label %8340, label %8352

8340:                                             ; preds = %8337
  %8341 = load i32, ptr %907, align 4
  %8342 = load i32, ptr %908, align 4
  %8343 = lshr i32 %8341, %8342
  %8344 = load i32, ptr %907, align 4
  %8345 = load i32, ptr %908, align 4
  %8346 = sub nsw i32 0, %8345
  %8347 = and i32 %8346, 31
  %8348 = shl i32 %8344, %8347
  %8349 = icmp ne i32 %8348, 0
  %8350 = zext i1 %8349 to i32
  %8351 = or i32 %8343, %8350
  store i32 %8351, ptr %910, align 4
  br label %8356

8352:                                             ; preds = %8337
  %8353 = load i32, ptr %907, align 4
  %8354 = icmp ne i32 %8353, 0
  %8355 = zext i1 %8354 to i32
  store i32 %8355, ptr %910, align 4
  br label %8356

8356:                                             ; preds = %8352, %8340
  br label %shift32RightJamming.exit143

shift32RightJamming.exit143:                      ; preds = %8335, %8356
  %8357 = load i32, ptr %910, align 4
  %8358 = load ptr, ptr %909, align 8
  store i32 %8357, ptr %8358, align 4
  store i32 0, ptr %917, align 4
  %8359 = load i32, ptr %918, align 4
  %8360 = and i32 %8359, 127
  store i32 %8360, ptr %922, align 4
  %8361 = load i32, ptr %923, align 4
  %8362 = icmp ne i32 %8361, 0
  br i1 %8362, label %8363, label %8370

8363:                                             ; preds = %shift32RightJamming.exit143
  %8364 = load i32, ptr %922, align 4
  %8365 = icmp ne i32 %8364, 0
  br i1 %8365, label %8366, label %8370

8366:                                             ; preds = %8363
  store i32 2, ptr %911, align 4
  %8367 = load i32, ptr %911, align 4
  %8368 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8369 = or i32 %8368, %8367
  store i32 %8369, ptr @movlite_inline_float_exception_flags, align 4
  br label %8370

8370:                                             ; preds = %8366, %8363, %shift32RightJamming.exit143
  br label %8371

8371:                                             ; preds = %8370, %8313
  br label %8372

8372:                                             ; preds = %8371, %8279
  %8373 = load i32, ptr %922, align 4
  %8374 = icmp ne i32 %8373, 0
  br i1 %8374, label %8375, label %8378

8375:                                             ; preds = %8372
  %8376 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8377 = or i32 %8376, 1
  store i32 %8377, ptr @movlite_inline_float_exception_flags, align 4
  br label %8378

8378:                                             ; preds = %8375, %8372
  %8379 = load i32, ptr %918, align 4
  %8380 = load i32, ptr %921, align 4
  %8381 = add i32 %8379, %8380
  %8382 = lshr i32 %8381, 7
  store i32 %8382, ptr %918, align 4
  %8383 = load i32, ptr %922, align 4
  %8384 = xor i32 %8383, 64
  %8385 = icmp eq i32 %8384, 0
  %8386 = zext i1 %8385 to i32
  %8387 = load i32, ptr %920, align 4
  %8388 = and i32 %8386, %8387
  %8389 = xor i32 %8388, -1
  %8390 = load i32, ptr %918, align 4
  %8391 = and i32 %8390, %8389
  store i32 %8391, ptr %918, align 4
  %8392 = load i32, ptr %918, align 4
  %8393 = icmp eq i32 %8392, 0
  br i1 %8393, label %8394, label %8395

8394:                                             ; preds = %8378
  store i32 0, ptr %917, align 4
  br label %8395

8395:                                             ; preds = %8394, %8378
  %8396 = load i32, ptr %916, align 4
  %8397 = load i32, ptr %917, align 4
  %8398 = load i32, ptr %918, align 4
  store i32 %8396, ptr %912, align 4
  store i32 %8397, ptr %913, align 4
  store i32 %8398, ptr %914, align 4
  %8399 = load i32, ptr %912, align 4
  %8400 = shl i32 %8399, 31
  %8401 = load i32, ptr %913, align 4
  %8402 = shl i32 %8401, 23
  %8403 = add i32 %8400, %8402
  %8404 = load i32, ptr %914, align 4
  %8405 = add i32 %8403, %8404
  store i32 %8405, ptr %915, align 4
  br label %roundAndPackFloat32.exit142

roundAndPackFloat32.exit142:                      ; preds = %8297, %8395
  %8406 = load i32, ptr %915, align 4
  store i32 %8406, ptr %924, align 4
  br label %addFloat32Sigs.exit141

addFloat32Sigs.exit141:                           ; preds = %propagateFloat32NaN.exit152, %7889, %propagateFloat32NaN.exit148, %8045, %propagateFloat32NaN.exit144, %8208, %8213, %roundAndPackFloat32.exit142
  %8407 = load i32, ptr %924, align 4
  store i32 %8407, ptr %1028, align 4
  br label %float32_add.exit125

8408:                                             ; preds = %7736
  %8409 = load i32, ptr %1029, align 4
  %8410 = load i32, ptr %1030, align 4
  %8411 = load i32, ptr %1031, align 4
  store i32 %8409, ptr %1018, align 4
  store i32 %8410, ptr %1019, align 4
  store i32 %8411, ptr %1020, align 4
  %8412 = load i32, ptr %1018, align 4
  store i32 %8412, ptr %935, align 4
  %8413 = load i32, ptr %935, align 4
  %8414 = and i32 %8413, 8388607
  store i32 %8414, ptr %1024, align 4
  %8415 = load i32, ptr %1018, align 4
  store i32 %8415, ptr %936, align 4
  %8416 = load i32, ptr %936, align 4
  %8417 = lshr i32 %8416, 23
  %8418 = and i32 %8417, 255
  store i32 %8418, ptr %1021, align 4
  %8419 = load i32, ptr %1019, align 4
  store i32 %8419, ptr %937, align 4
  %8420 = load i32, ptr %937, align 4
  %8421 = and i32 %8420, 8388607
  store i32 %8421, ptr %1025, align 4
  %8422 = load i32, ptr %1019, align 4
  store i32 %8422, ptr %938, align 4
  %8423 = load i32, ptr %938, align 4
  %8424 = lshr i32 %8423, 23
  %8425 = and i32 %8424, 255
  store i32 %8425, ptr %1022, align 4
  %8426 = load i32, ptr %1021, align 4
  %8427 = load i32, ptr %1022, align 4
  %8428 = sub nsw i32 %8426, %8427
  store i32 %8428, ptr %1027, align 4
  %8429 = load i32, ptr %1024, align 4
  %8430 = shl i32 %8429, 7
  store i32 %8430, ptr %1024, align 4
  %8431 = load i32, ptr %1025, align 4
  %8432 = shl i32 %8431, 7
  store i32 %8432, ptr %1025, align 4
  %8433 = load i32, ptr %1027, align 4
  %8434 = icmp slt i32 0, %8433
  br i1 %8434, label %8435, label %8438

8435:                                             ; preds = %8408
  %8436 = load i32, ptr %1021, align 4
  %8437 = icmp eq i32 %8436, 255
  br i1 %8437, label %8754, label %8865

8438:                                             ; preds = %8408
  %8439 = load i32, ptr %1027, align 4
  %8440 = icmp slt i32 %8439, 0
  br i1 %8440, label %8441, label %8444

8441:                                             ; preds = %8438
  %8442 = load i32, ptr %1022, align 4
  %8443 = icmp eq i32 %8442, 255
  br i1 %8443, label %8587, label %8706

8444:                                             ; preds = %8438
  %8445 = load i32, ptr %1021, align 4
  %8446 = icmp eq i32 %8445, 255
  br i1 %8446, label %8447, label %8562

8447:                                             ; preds = %8444
  %8448 = load i32, ptr %1024, align 4
  %8449 = load i32, ptr %1025, align 4
  %8450 = or i32 %8448, %8449
  %8451 = icmp ne i32 %8450, 0
  br i1 %8451, label %8452, label %8558

8452:                                             ; preds = %8447
  %8453 = load i32, ptr %1018, align 4
  %8454 = load i32, ptr %1019, align 4
  store i32 %8453, ptr %945, align 4
  store i32 %8454, ptr %946, align 4
  %8455 = load i32, ptr %945, align 4
  store i32 %8455, ptr %939, align 4
  %8456 = load i32, ptr %939, align 4
  %8457 = shl i32 %8456, 1
  %8458 = icmp ult i32 -16777216, %8457
  %8459 = zext i1 %8458 to i32
  store i32 %8459, ptr %947, align 4
  %8460 = load i32, ptr %945, align 4
  store i32 %8460, ptr %940, align 4
  %8461 = load i32, ptr %940, align 4
  %8462 = lshr i32 %8461, 22
  %8463 = and i32 %8462, 511
  %8464 = icmp eq i32 %8463, 510
  br i1 %8464, label %8465, label %float32_is_signaling_nan.exit140

8465:                                             ; preds = %8452
  %8466 = load i32, ptr %940, align 4
  %8467 = and i32 %8466, 4194303
  %8468 = icmp ne i32 %8467, 0
  br label %float32_is_signaling_nan.exit140

float32_is_signaling_nan.exit140:                 ; preds = %8452, %8465
  %8469 = phi i1 [ false, %8452 ], [ %8468, %8465 ]
  %8470 = zext i1 %8469 to i32
  store i32 %8470, ptr %948, align 4
  %8471 = load i32, ptr %946, align 4
  store i32 %8471, ptr %941, align 4
  %8472 = load i32, ptr %941, align 4
  %8473 = shl i32 %8472, 1
  %8474 = icmp ult i32 -16777216, %8473
  %8475 = zext i1 %8474 to i32
  store i32 %8475, ptr %949, align 4
  %8476 = load i32, ptr %946, align 4
  store i32 %8476, ptr %942, align 4
  %8477 = load i32, ptr %942, align 4
  %8478 = lshr i32 %8477, 22
  %8479 = and i32 %8478, 511
  %8480 = icmp eq i32 %8479, 510
  br i1 %8480, label %8481, label %float32_is_signaling_nan.exit139

8481:                                             ; preds = %float32_is_signaling_nan.exit140
  %8482 = load i32, ptr %942, align 4
  %8483 = and i32 %8482, 4194303
  %8484 = icmp ne i32 %8483, 0
  br label %float32_is_signaling_nan.exit139

float32_is_signaling_nan.exit139:                 ; preds = %float32_is_signaling_nan.exit140, %8481
  %8485 = phi i1 [ false, %float32_is_signaling_nan.exit140 ], [ %8484, %8481 ]
  %8486 = zext i1 %8485 to i32
  store i32 %8486, ptr %950, align 4
  %8487 = load i32, ptr %945, align 4
  %8488 = or i32 %8487, 4194304
  store i32 %8488, ptr %945, align 4
  %8489 = load i32, ptr %946, align 4
  %8490 = or i32 %8489, 4194304
  store i32 %8490, ptr %946, align 4
  %8491 = load i32, ptr %948, align 4
  %8492 = load i32, ptr %950, align 4
  %8493 = or i32 %8491, %8492
  %8494 = icmp ne i32 %8493, 0
  br i1 %8494, label %8495, label %8499

8495:                                             ; preds = %float32_is_signaling_nan.exit139
  store i32 16, ptr %943, align 4
  %8496 = load i32, ptr %943, align 4
  %8497 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8498 = or i32 %8497, %8496
  store i32 %8498, ptr @movlite_inline_float_exception_flags, align 4
  br label %8499

8499:                                             ; preds = %8495, %float32_is_signaling_nan.exit139
  %8500 = load i32, ptr %948, align 4
  %8501 = icmp ne i32 %8500, 0
  br i1 %8501, label %8502, label %8515

8502:                                             ; preds = %8499
  %8503 = load i32, ptr %950, align 4
  %8504 = icmp ne i32 %8503, 0
  br i1 %8504, label %8505, label %8506

8505:                                             ; preds = %8502
  br label %8529

8506:                                             ; preds = %8502
  %8507 = load i32, ptr %949, align 4
  %8508 = icmp ne i32 %8507, 0
  br i1 %8508, label %8509, label %8511

8509:                                             ; preds = %8506
  %8510 = load i32, ptr %946, align 4
  br label %8513

8511:                                             ; preds = %8506
  %8512 = load i32, ptr %945, align 4
  br label %8513

8513:                                             ; preds = %8511, %8509
  %8514 = phi i32 [ %8510, %8509 ], [ %8512, %8511 ]
  store i32 %8514, ptr %944, align 4
  br label %propagateFloat32NaN.exit138

8515:                                             ; preds = %8499
  %8516 = load i32, ptr %947, align 4
  %8517 = icmp ne i32 %8516, 0
  br i1 %8517, label %8518, label %8555

8518:                                             ; preds = %8515
  %8519 = load i32, ptr %950, align 4
  %8520 = load i32, ptr %949, align 4
  %8521 = icmp ne i32 %8520, 0
  %8522 = xor i1 %8521, true
  %8523 = zext i1 %8522 to i32
  %8524 = or i32 %8519, %8523
  %8525 = icmp ne i32 %8524, 0
  br i1 %8525, label %8526, label %8528

8526:                                             ; preds = %8518
  %8527 = load i32, ptr %945, align 4
  store i32 %8527, ptr %944, align 4
  br label %propagateFloat32NaN.exit138

8528:                                             ; preds = %8518
  br label %8529

8529:                                             ; preds = %8528, %8505
  %8530 = load i32, ptr %945, align 4
  %8531 = shl i32 %8530, 1
  %8532 = load i32, ptr %946, align 4
  %8533 = shl i32 %8532, 1
  %8534 = icmp ult i32 %8531, %8533
  br i1 %8534, label %8535, label %8537

8535:                                             ; preds = %8529
  %8536 = load i32, ptr %946, align 4
  store i32 %8536, ptr %944, align 4
  br label %propagateFloat32NaN.exit138

8537:                                             ; preds = %8529
  %8538 = load i32, ptr %946, align 4
  %8539 = shl i32 %8538, 1
  %8540 = load i32, ptr %945, align 4
  %8541 = shl i32 %8540, 1
  %8542 = icmp ult i32 %8539, %8541
  br i1 %8542, label %8543, label %8545

8543:                                             ; preds = %8537
  %8544 = load i32, ptr %945, align 4
  store i32 %8544, ptr %944, align 4
  br label %propagateFloat32NaN.exit138

8545:                                             ; preds = %8537
  %8546 = load i32, ptr %945, align 4
  %8547 = load i32, ptr %946, align 4
  %8548 = icmp ult i32 %8546, %8547
  br i1 %8548, label %8549, label %8551

8549:                                             ; preds = %8545
  %8550 = load i32, ptr %945, align 4
  br label %8553

8551:                                             ; preds = %8545
  %8552 = load i32, ptr %946, align 4
  br label %8553

8553:                                             ; preds = %8551, %8549
  %8554 = phi i32 [ %8550, %8549 ], [ %8552, %8551 ]
  store i32 %8554, ptr %944, align 4
  br label %propagateFloat32NaN.exit138

8555:                                             ; preds = %8515
  %8556 = load i32, ptr %946, align 4
  store i32 %8556, ptr %944, align 4
  br label %propagateFloat32NaN.exit138

propagateFloat32NaN.exit138:                      ; preds = %8513, %8526, %8535, %8543, %8553, %8555
  %8557 = load i32, ptr %944, align 4
  store i32 %8557, ptr %1017, align 4
  br label %subFloat32Sigs.exit126

8558:                                             ; preds = %8447
  store i32 16, ptr %951, align 4
  %8559 = load i32, ptr %951, align 4
  %8560 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8561 = or i32 %8560, %8559
  store i32 %8561, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1017, align 4
  br label %subFloat32Sigs.exit126

8562:                                             ; preds = %8444
  %8563 = load i32, ptr %1021, align 4
  %8564 = icmp eq i32 %8563, 0
  br i1 %8564, label %8565, label %8566

8565:                                             ; preds = %8562
  store i32 1, ptr %1021, align 4
  store i32 1, ptr %1022, align 4
  br label %8566

8566:                                             ; preds = %8565, %8562
  %8567 = load i32, ptr %1025, align 4
  %8568 = load i32, ptr %1024, align 4
  %8569 = icmp ult i32 %8567, %8568
  br i1 %8569, label %8570, label %8571

8570:                                             ; preds = %8566
  br label %8905

8571:                                             ; preds = %8566
  %8572 = load i32, ptr %1024, align 4
  %8573 = load i32, ptr %1025, align 4
  %8574 = icmp ult i32 %8572, %8573
  br i1 %8574, label %8575, label %8576

8575:                                             ; preds = %8571
  br label %8747

8576:                                             ; preds = %8571
  %8577 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  %8578 = icmp eq i32 %8577, 2
  %8579 = zext i1 %8578 to i32
  store i32 %8579, ptr %952, align 4
  store i32 0, ptr %953, align 4
  store i32 0, ptr %954, align 4
  %8580 = load i32, ptr %952, align 4
  %8581 = shl i32 %8580, 31
  %8582 = load i32, ptr %953, align 4
  %8583 = shl i32 %8582, 23
  %8584 = add i32 %8581, %8583
  %8585 = load i32, ptr %954, align 4
  %8586 = add i32 %8584, %8585
  store i32 %8586, ptr %1017, align 4
  br label %subFloat32Sigs.exit126

8587:                                             ; preds = %8441
  %8588 = load i32, ptr %1025, align 4
  %8589 = icmp ne i32 %8588, 0
  br i1 %8589, label %8590, label %8696

8590:                                             ; preds = %8587
  %8591 = load i32, ptr %1018, align 4
  %8592 = load i32, ptr %1019, align 4
  store i32 %8591, ptr %961, align 4
  store i32 %8592, ptr %962, align 4
  %8593 = load i32, ptr %961, align 4
  store i32 %8593, ptr %955, align 4
  %8594 = load i32, ptr %955, align 4
  %8595 = shl i32 %8594, 1
  %8596 = icmp ult i32 -16777216, %8595
  %8597 = zext i1 %8596 to i32
  store i32 %8597, ptr %963, align 4
  %8598 = load i32, ptr %961, align 4
  store i32 %8598, ptr %956, align 4
  %8599 = load i32, ptr %956, align 4
  %8600 = lshr i32 %8599, 22
  %8601 = and i32 %8600, 511
  %8602 = icmp eq i32 %8601, 510
  br i1 %8602, label %8603, label %float32_is_signaling_nan.exit137

8603:                                             ; preds = %8590
  %8604 = load i32, ptr %956, align 4
  %8605 = and i32 %8604, 4194303
  %8606 = icmp ne i32 %8605, 0
  br label %float32_is_signaling_nan.exit137

float32_is_signaling_nan.exit137:                 ; preds = %8590, %8603
  %8607 = phi i1 [ false, %8590 ], [ %8606, %8603 ]
  %8608 = zext i1 %8607 to i32
  store i32 %8608, ptr %964, align 4
  %8609 = load i32, ptr %962, align 4
  store i32 %8609, ptr %957, align 4
  %8610 = load i32, ptr %957, align 4
  %8611 = shl i32 %8610, 1
  %8612 = icmp ult i32 -16777216, %8611
  %8613 = zext i1 %8612 to i32
  store i32 %8613, ptr %965, align 4
  %8614 = load i32, ptr %962, align 4
  store i32 %8614, ptr %958, align 4
  %8615 = load i32, ptr %958, align 4
  %8616 = lshr i32 %8615, 22
  %8617 = and i32 %8616, 511
  %8618 = icmp eq i32 %8617, 510
  br i1 %8618, label %8619, label %float32_is_signaling_nan.exit136

8619:                                             ; preds = %float32_is_signaling_nan.exit137
  %8620 = load i32, ptr %958, align 4
  %8621 = and i32 %8620, 4194303
  %8622 = icmp ne i32 %8621, 0
  br label %float32_is_signaling_nan.exit136

float32_is_signaling_nan.exit136:                 ; preds = %float32_is_signaling_nan.exit137, %8619
  %8623 = phi i1 [ false, %float32_is_signaling_nan.exit137 ], [ %8622, %8619 ]
  %8624 = zext i1 %8623 to i32
  store i32 %8624, ptr %966, align 4
  %8625 = load i32, ptr %961, align 4
  %8626 = or i32 %8625, 4194304
  store i32 %8626, ptr %961, align 4
  %8627 = load i32, ptr %962, align 4
  %8628 = or i32 %8627, 4194304
  store i32 %8628, ptr %962, align 4
  %8629 = load i32, ptr %964, align 4
  %8630 = load i32, ptr %966, align 4
  %8631 = or i32 %8629, %8630
  %8632 = icmp ne i32 %8631, 0
  br i1 %8632, label %8633, label %8637

8633:                                             ; preds = %float32_is_signaling_nan.exit136
  store i32 16, ptr %959, align 4
  %8634 = load i32, ptr %959, align 4
  %8635 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8636 = or i32 %8635, %8634
  store i32 %8636, ptr @movlite_inline_float_exception_flags, align 4
  br label %8637

8637:                                             ; preds = %8633, %float32_is_signaling_nan.exit136
  %8638 = load i32, ptr %964, align 4
  %8639 = icmp ne i32 %8638, 0
  br i1 %8639, label %8640, label %8653

8640:                                             ; preds = %8637
  %8641 = load i32, ptr %966, align 4
  %8642 = icmp ne i32 %8641, 0
  br i1 %8642, label %8643, label %8644

8643:                                             ; preds = %8640
  br label %8667

8644:                                             ; preds = %8640
  %8645 = load i32, ptr %965, align 4
  %8646 = icmp ne i32 %8645, 0
  br i1 %8646, label %8647, label %8649

8647:                                             ; preds = %8644
  %8648 = load i32, ptr %962, align 4
  br label %8651

8649:                                             ; preds = %8644
  %8650 = load i32, ptr %961, align 4
  br label %8651

8651:                                             ; preds = %8649, %8647
  %8652 = phi i32 [ %8648, %8647 ], [ %8650, %8649 ]
  store i32 %8652, ptr %960, align 4
  br label %propagateFloat32NaN.exit135

8653:                                             ; preds = %8637
  %8654 = load i32, ptr %963, align 4
  %8655 = icmp ne i32 %8654, 0
  br i1 %8655, label %8656, label %8693

8656:                                             ; preds = %8653
  %8657 = load i32, ptr %966, align 4
  %8658 = load i32, ptr %965, align 4
  %8659 = icmp ne i32 %8658, 0
  %8660 = xor i1 %8659, true
  %8661 = zext i1 %8660 to i32
  %8662 = or i32 %8657, %8661
  %8663 = icmp ne i32 %8662, 0
  br i1 %8663, label %8664, label %8666

8664:                                             ; preds = %8656
  %8665 = load i32, ptr %961, align 4
  store i32 %8665, ptr %960, align 4
  br label %propagateFloat32NaN.exit135

8666:                                             ; preds = %8656
  br label %8667

8667:                                             ; preds = %8666, %8643
  %8668 = load i32, ptr %961, align 4
  %8669 = shl i32 %8668, 1
  %8670 = load i32, ptr %962, align 4
  %8671 = shl i32 %8670, 1
  %8672 = icmp ult i32 %8669, %8671
  br i1 %8672, label %8673, label %8675

8673:                                             ; preds = %8667
  %8674 = load i32, ptr %962, align 4
  store i32 %8674, ptr %960, align 4
  br label %propagateFloat32NaN.exit135

8675:                                             ; preds = %8667
  %8676 = load i32, ptr %962, align 4
  %8677 = shl i32 %8676, 1
  %8678 = load i32, ptr %961, align 4
  %8679 = shl i32 %8678, 1
  %8680 = icmp ult i32 %8677, %8679
  br i1 %8680, label %8681, label %8683

8681:                                             ; preds = %8675
  %8682 = load i32, ptr %961, align 4
  store i32 %8682, ptr %960, align 4
  br label %propagateFloat32NaN.exit135

8683:                                             ; preds = %8675
  %8684 = load i32, ptr %961, align 4
  %8685 = load i32, ptr %962, align 4
  %8686 = icmp ult i32 %8684, %8685
  br i1 %8686, label %8687, label %8689

8687:                                             ; preds = %8683
  %8688 = load i32, ptr %961, align 4
  br label %8691

8689:                                             ; preds = %8683
  %8690 = load i32, ptr %962, align 4
  br label %8691

8691:                                             ; preds = %8689, %8687
  %8692 = phi i32 [ %8688, %8687 ], [ %8690, %8689 ]
  store i32 %8692, ptr %960, align 4
  br label %propagateFloat32NaN.exit135

8693:                                             ; preds = %8653
  %8694 = load i32, ptr %962, align 4
  store i32 %8694, ptr %960, align 4
  br label %propagateFloat32NaN.exit135

propagateFloat32NaN.exit135:                      ; preds = %8651, %8664, %8673, %8681, %8691, %8693
  %8695 = load i32, ptr %960, align 4
  store i32 %8695, ptr %1017, align 4
  br label %subFloat32Sigs.exit126

8696:                                             ; preds = %8587
  %8697 = load i32, ptr %1020, align 4
  %8698 = xor i32 %8697, 1
  store i32 %8698, ptr %967, align 4
  store i32 255, ptr %968, align 4
  store i32 0, ptr %969, align 4
  %8699 = load i32, ptr %967, align 4
  %8700 = shl i32 %8699, 31
  %8701 = load i32, ptr %968, align 4
  %8702 = shl i32 %8701, 23
  %8703 = add i32 %8700, %8702
  %8704 = load i32, ptr %969, align 4
  %8705 = add i32 %8703, %8704
  store i32 %8705, ptr %1017, align 4
  br label %subFloat32Sigs.exit126

8706:                                             ; preds = %8441
  %8707 = load i32, ptr %1021, align 4
  %8708 = icmp eq i32 %8707, 0
  br i1 %8708, label %8709, label %8712

8709:                                             ; preds = %8706
  %8710 = load i32, ptr %1027, align 4
  %8711 = add nsw i32 %8710, 1
  store i32 %8711, ptr %1027, align 4
  br label %8715

8712:                                             ; preds = %8706
  %8713 = load i32, ptr %1024, align 4
  %8714 = or i32 %8713, 1073741824
  store i32 %8714, ptr %1024, align 4
  br label %8715

8715:                                             ; preds = %8712, %8709
  %8716 = load i32, ptr %1024, align 4
  %8717 = load i32, ptr %1027, align 4
  %8718 = sub nsw i32 0, %8717
  store i32 %8716, ptr %970, align 4
  store i32 %8718, ptr %971, align 4
  store ptr %1024, ptr %972, align 8
  %8719 = load i32, ptr %971, align 4
  %8720 = icmp eq i32 %8719, 0
  br i1 %8720, label %8721, label %8723

8721:                                             ; preds = %8715
  %8722 = load i32, ptr %970, align 4
  store i32 %8722, ptr %973, align 4
  br label %shift32RightJamming.exit134

8723:                                             ; preds = %8715
  %8724 = load i32, ptr %971, align 4
  %8725 = icmp slt i32 %8724, 32
  br i1 %8725, label %8726, label %8738

8726:                                             ; preds = %8723
  %8727 = load i32, ptr %970, align 4
  %8728 = load i32, ptr %971, align 4
  %8729 = lshr i32 %8727, %8728
  %8730 = load i32, ptr %970, align 4
  %8731 = load i32, ptr %971, align 4
  %8732 = sub nsw i32 0, %8731
  %8733 = and i32 %8732, 31
  %8734 = shl i32 %8730, %8733
  %8735 = icmp ne i32 %8734, 0
  %8736 = zext i1 %8735 to i32
  %8737 = or i32 %8729, %8736
  store i32 %8737, ptr %973, align 4
  br label %8742

8738:                                             ; preds = %8723
  %8739 = load i32, ptr %970, align 4
  %8740 = icmp ne i32 %8739, 0
  %8741 = zext i1 %8740 to i32
  store i32 %8741, ptr %973, align 4
  br label %8742

8742:                                             ; preds = %8738, %8726
  br label %shift32RightJamming.exit134

shift32RightJamming.exit134:                      ; preds = %8721, %8742
  %8743 = load i32, ptr %973, align 4
  %8744 = load ptr, ptr %972, align 8
  store i32 %8743, ptr %8744, align 4
  %8745 = load i32, ptr %1025, align 4
  %8746 = or i32 %8745, 1073741824
  store i32 %8746, ptr %1025, align 4
  br label %8747

8747:                                             ; preds = %shift32RightJamming.exit134, %8575
  %8748 = load i32, ptr %1025, align 4
  %8749 = load i32, ptr %1024, align 4
  %8750 = sub i32 %8748, %8749
  store i32 %8750, ptr %1026, align 4
  %8751 = load i32, ptr %1022, align 4
  store i32 %8751, ptr %1023, align 4
  %8752 = load i32, ptr %1020, align 4
  %8753 = xor i32 %8752, 1
  store i32 %8753, ptr %1020, align 4
  br label %8910

8754:                                             ; preds = %8435
  %8755 = load i32, ptr %1024, align 4
  %8756 = icmp ne i32 %8755, 0
  br i1 %8756, label %8757, label %8863

8757:                                             ; preds = %8754
  %8758 = load i32, ptr %1018, align 4
  %8759 = load i32, ptr %1019, align 4
  store i32 %8758, ptr %980, align 4
  store i32 %8759, ptr %981, align 4
  %8760 = load i32, ptr %980, align 4
  store i32 %8760, ptr %974, align 4
  %8761 = load i32, ptr %974, align 4
  %8762 = shl i32 %8761, 1
  %8763 = icmp ult i32 -16777216, %8762
  %8764 = zext i1 %8763 to i32
  store i32 %8764, ptr %982, align 4
  %8765 = load i32, ptr %980, align 4
  store i32 %8765, ptr %975, align 4
  %8766 = load i32, ptr %975, align 4
  %8767 = lshr i32 %8766, 22
  %8768 = and i32 %8767, 511
  %8769 = icmp eq i32 %8768, 510
  br i1 %8769, label %8770, label %float32_is_signaling_nan.exit133

8770:                                             ; preds = %8757
  %8771 = load i32, ptr %975, align 4
  %8772 = and i32 %8771, 4194303
  %8773 = icmp ne i32 %8772, 0
  br label %float32_is_signaling_nan.exit133

float32_is_signaling_nan.exit133:                 ; preds = %8757, %8770
  %8774 = phi i1 [ false, %8757 ], [ %8773, %8770 ]
  %8775 = zext i1 %8774 to i32
  store i32 %8775, ptr %983, align 4
  %8776 = load i32, ptr %981, align 4
  store i32 %8776, ptr %976, align 4
  %8777 = load i32, ptr %976, align 4
  %8778 = shl i32 %8777, 1
  %8779 = icmp ult i32 -16777216, %8778
  %8780 = zext i1 %8779 to i32
  store i32 %8780, ptr %984, align 4
  %8781 = load i32, ptr %981, align 4
  store i32 %8781, ptr %977, align 4
  %8782 = load i32, ptr %977, align 4
  %8783 = lshr i32 %8782, 22
  %8784 = and i32 %8783, 511
  %8785 = icmp eq i32 %8784, 510
  br i1 %8785, label %8786, label %float32_is_signaling_nan.exit132

8786:                                             ; preds = %float32_is_signaling_nan.exit133
  %8787 = load i32, ptr %977, align 4
  %8788 = and i32 %8787, 4194303
  %8789 = icmp ne i32 %8788, 0
  br label %float32_is_signaling_nan.exit132

float32_is_signaling_nan.exit132:                 ; preds = %float32_is_signaling_nan.exit133, %8786
  %8790 = phi i1 [ false, %float32_is_signaling_nan.exit133 ], [ %8789, %8786 ]
  %8791 = zext i1 %8790 to i32
  store i32 %8791, ptr %985, align 4
  %8792 = load i32, ptr %980, align 4
  %8793 = or i32 %8792, 4194304
  store i32 %8793, ptr %980, align 4
  %8794 = load i32, ptr %981, align 4
  %8795 = or i32 %8794, 4194304
  store i32 %8795, ptr %981, align 4
  %8796 = load i32, ptr %983, align 4
  %8797 = load i32, ptr %985, align 4
  %8798 = or i32 %8796, %8797
  %8799 = icmp ne i32 %8798, 0
  br i1 %8799, label %8800, label %8804

8800:                                             ; preds = %float32_is_signaling_nan.exit132
  store i32 16, ptr %978, align 4
  %8801 = load i32, ptr %978, align 4
  %8802 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8803 = or i32 %8802, %8801
  store i32 %8803, ptr @movlite_inline_float_exception_flags, align 4
  br label %8804

8804:                                             ; preds = %8800, %float32_is_signaling_nan.exit132
  %8805 = load i32, ptr %983, align 4
  %8806 = icmp ne i32 %8805, 0
  br i1 %8806, label %8807, label %8820

8807:                                             ; preds = %8804
  %8808 = load i32, ptr %985, align 4
  %8809 = icmp ne i32 %8808, 0
  br i1 %8809, label %8810, label %8811

8810:                                             ; preds = %8807
  br label %8834

8811:                                             ; preds = %8807
  %8812 = load i32, ptr %984, align 4
  %8813 = icmp ne i32 %8812, 0
  br i1 %8813, label %8814, label %8816

8814:                                             ; preds = %8811
  %8815 = load i32, ptr %981, align 4
  br label %8818

8816:                                             ; preds = %8811
  %8817 = load i32, ptr %980, align 4
  br label %8818

8818:                                             ; preds = %8816, %8814
  %8819 = phi i32 [ %8815, %8814 ], [ %8817, %8816 ]
  store i32 %8819, ptr %979, align 4
  br label %propagateFloat32NaN.exit131

8820:                                             ; preds = %8804
  %8821 = load i32, ptr %982, align 4
  %8822 = icmp ne i32 %8821, 0
  br i1 %8822, label %8823, label %8860

8823:                                             ; preds = %8820
  %8824 = load i32, ptr %985, align 4
  %8825 = load i32, ptr %984, align 4
  %8826 = icmp ne i32 %8825, 0
  %8827 = xor i1 %8826, true
  %8828 = zext i1 %8827 to i32
  %8829 = or i32 %8824, %8828
  %8830 = icmp ne i32 %8829, 0
  br i1 %8830, label %8831, label %8833

8831:                                             ; preds = %8823
  %8832 = load i32, ptr %980, align 4
  store i32 %8832, ptr %979, align 4
  br label %propagateFloat32NaN.exit131

8833:                                             ; preds = %8823
  br label %8834

8834:                                             ; preds = %8833, %8810
  %8835 = load i32, ptr %980, align 4
  %8836 = shl i32 %8835, 1
  %8837 = load i32, ptr %981, align 4
  %8838 = shl i32 %8837, 1
  %8839 = icmp ult i32 %8836, %8838
  br i1 %8839, label %8840, label %8842

8840:                                             ; preds = %8834
  %8841 = load i32, ptr %981, align 4
  store i32 %8841, ptr %979, align 4
  br label %propagateFloat32NaN.exit131

8842:                                             ; preds = %8834
  %8843 = load i32, ptr %981, align 4
  %8844 = shl i32 %8843, 1
  %8845 = load i32, ptr %980, align 4
  %8846 = shl i32 %8845, 1
  %8847 = icmp ult i32 %8844, %8846
  br i1 %8847, label %8848, label %8850

8848:                                             ; preds = %8842
  %8849 = load i32, ptr %980, align 4
  store i32 %8849, ptr %979, align 4
  br label %propagateFloat32NaN.exit131

8850:                                             ; preds = %8842
  %8851 = load i32, ptr %980, align 4
  %8852 = load i32, ptr %981, align 4
  %8853 = icmp ult i32 %8851, %8852
  br i1 %8853, label %8854, label %8856

8854:                                             ; preds = %8850
  %8855 = load i32, ptr %980, align 4
  br label %8858

8856:                                             ; preds = %8850
  %8857 = load i32, ptr %981, align 4
  br label %8858

8858:                                             ; preds = %8856, %8854
  %8859 = phi i32 [ %8855, %8854 ], [ %8857, %8856 ]
  store i32 %8859, ptr %979, align 4
  br label %propagateFloat32NaN.exit131

8860:                                             ; preds = %8820
  %8861 = load i32, ptr %981, align 4
  store i32 %8861, ptr %979, align 4
  br label %propagateFloat32NaN.exit131

propagateFloat32NaN.exit131:                      ; preds = %8818, %8831, %8840, %8848, %8858, %8860
  %8862 = load i32, ptr %979, align 4
  store i32 %8862, ptr %1017, align 4
  br label %subFloat32Sigs.exit126

8863:                                             ; preds = %8754
  %8864 = load i32, ptr %1018, align 4
  store i32 %8864, ptr %1017, align 4
  br label %subFloat32Sigs.exit126

8865:                                             ; preds = %8435
  %8866 = load i32, ptr %1022, align 4
  %8867 = icmp eq i32 %8866, 0
  br i1 %8867, label %8868, label %8871

8868:                                             ; preds = %8865
  %8869 = load i32, ptr %1027, align 4
  %8870 = add nsw i32 %8869, -1
  store i32 %8870, ptr %1027, align 4
  br label %8874

8871:                                             ; preds = %8865
  %8872 = load i32, ptr %1025, align 4
  %8873 = or i32 %8872, 1073741824
  store i32 %8873, ptr %1025, align 4
  br label %8874

8874:                                             ; preds = %8871, %8868
  %8875 = load i32, ptr %1025, align 4
  %8876 = load i32, ptr %1027, align 4
  store i32 %8875, ptr %986, align 4
  store i32 %8876, ptr %987, align 4
  store ptr %1025, ptr %988, align 8
  %8877 = load i32, ptr %987, align 4
  %8878 = icmp eq i32 %8877, 0
  br i1 %8878, label %8879, label %8881

8879:                                             ; preds = %8874
  %8880 = load i32, ptr %986, align 4
  store i32 %8880, ptr %989, align 4
  br label %shift32RightJamming.exit130

8881:                                             ; preds = %8874
  %8882 = load i32, ptr %987, align 4
  %8883 = icmp slt i32 %8882, 32
  br i1 %8883, label %8884, label %8896

8884:                                             ; preds = %8881
  %8885 = load i32, ptr %986, align 4
  %8886 = load i32, ptr %987, align 4
  %8887 = lshr i32 %8885, %8886
  %8888 = load i32, ptr %986, align 4
  %8889 = load i32, ptr %987, align 4
  %8890 = sub nsw i32 0, %8889
  %8891 = and i32 %8890, 31
  %8892 = shl i32 %8888, %8891
  %8893 = icmp ne i32 %8892, 0
  %8894 = zext i1 %8893 to i32
  %8895 = or i32 %8887, %8894
  store i32 %8895, ptr %989, align 4
  br label %8900

8896:                                             ; preds = %8881
  %8897 = load i32, ptr %986, align 4
  %8898 = icmp ne i32 %8897, 0
  %8899 = zext i1 %8898 to i32
  store i32 %8899, ptr %989, align 4
  br label %8900

8900:                                             ; preds = %8896, %8884
  br label %shift32RightJamming.exit130

shift32RightJamming.exit130:                      ; preds = %8879, %8900
  %8901 = load i32, ptr %989, align 4
  %8902 = load ptr, ptr %988, align 8
  store i32 %8901, ptr %8902, align 4
  %8903 = load i32, ptr %1024, align 4
  %8904 = or i32 %8903, 1073741824
  store i32 %8904, ptr %1024, align 4
  br label %8905

8905:                                             ; preds = %shift32RightJamming.exit130, %8570
  %8906 = load i32, ptr %1024, align 4
  %8907 = load i32, ptr %1025, align 4
  %8908 = sub i32 %8906, %8907
  store i32 %8908, ptr %1026, align 4
  %8909 = load i32, ptr %1021, align 4
  store i32 %8909, ptr %1023, align 4
  br label %8910

8910:                                             ; preds = %8905, %8747
  %8911 = load i32, ptr %1023, align 4
  %8912 = add nsw i32 %8911, -1
  store i32 %8912, ptr %1023, align 4
  %8913 = load i32, ptr %1020, align 4
  %8914 = load i32, ptr %1023, align 4
  %8915 = load i32, ptr %1026, align 4
  store i32 %8913, ptr %1013, align 4
  store i32 %8914, ptr %1014, align 4
  store i32 %8915, ptr %1015, align 4
  %8916 = load i32, ptr %1015, align 4
  store i32 %8916, ptr %990, align 4
  store i32 0, ptr %991, align 4
  %8917 = load i32, ptr %990, align 4
  %8918 = icmp ult i32 %8917, 65536
  br i1 %8918, label %8919, label %8924

8919:                                             ; preds = %8910
  %8920 = load i32, ptr %991, align 4
  %8921 = add nsw i32 %8920, 16
  store i32 %8921, ptr %991, align 4
  %8922 = load i32, ptr %990, align 4
  %8923 = shl i32 %8922, 16
  store i32 %8923, ptr %990, align 4
  br label %8924

8924:                                             ; preds = %8919, %8910
  %8925 = load i32, ptr %990, align 4
  %8926 = icmp ult i32 %8925, 16777216
  br i1 %8926, label %8927, label %countLeadingZeros32.exit129

8927:                                             ; preds = %8924
  %8928 = load i32, ptr %991, align 4
  %8929 = add nsw i32 %8928, 8
  store i32 %8929, ptr %991, align 4
  %8930 = load i32, ptr %990, align 4
  %8931 = shl i32 %8930, 8
  store i32 %8931, ptr %990, align 4
  br label %countLeadingZeros32.exit129

countLeadingZeros32.exit129:                      ; preds = %8924, %8927
  %8932 = load i32, ptr %990, align 4
  %8933 = lshr i32 %8932, 24
  %8934 = zext i32 %8933 to i64
  %8935 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %8934
  %8936 = load i32, ptr %8935, align 4
  %8937 = load i32, ptr %991, align 4
  %8938 = add nsw i32 %8937, %8936
  store i32 %8938, ptr %991, align 4
  %8939 = load i32, ptr %991, align 4
  %8940 = sub nsw i32 %8939, 1
  store i32 %8940, ptr %1016, align 4
  %8941 = load i32, ptr %1013, align 4
  %8942 = load i32, ptr %1014, align 4
  %8943 = load i32, ptr %1016, align 4
  %8944 = sub nsw i32 %8942, %8943
  %8945 = load i32, ptr %1015, align 4
  %8946 = load i32, ptr %1016, align 4
  %8947 = shl i32 %8945, %8946
  store i32 %8941, ptr %1005, align 4
  store i32 %8944, ptr %1006, align 4
  store i32 %8947, ptr %1007, align 4
  %8948 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %8948, ptr %1008, align 4
  %8949 = load i32, ptr %1008, align 4
  %8950 = icmp eq i32 %8949, 0
  %8951 = zext i1 %8950 to i32
  store i32 %8951, ptr %1009, align 4
  store i32 64, ptr %1010, align 4
  %8952 = load i32, ptr %1009, align 4
  %8953 = icmp ne i32 %8952, 0
  br i1 %8953, label %8973, label %8954

8954:                                             ; preds = %countLeadingZeros32.exit129
  %8955 = load i32, ptr %1008, align 4
  %8956 = icmp eq i32 %8955, 1
  br i1 %8956, label %8957, label %8958

8957:                                             ; preds = %8954
  store i32 0, ptr %1010, align 4
  br label %8972

8958:                                             ; preds = %8954
  store i32 127, ptr %1010, align 4
  %8959 = load i32, ptr %1005, align 4
  %8960 = icmp ne i32 %8959, 0
  br i1 %8960, label %8961, label %8966

8961:                                             ; preds = %8958
  %8962 = load i32, ptr %1008, align 4
  %8963 = icmp eq i32 %8962, 3
  br i1 %8963, label %8964, label %8965

8964:                                             ; preds = %8961
  store i32 0, ptr %1010, align 4
  br label %8965

8965:                                             ; preds = %8964, %8961
  br label %8971

8966:                                             ; preds = %8958
  %8967 = load i32, ptr %1008, align 4
  %8968 = icmp eq i32 %8967, 2
  br i1 %8968, label %8969, label %8970

8969:                                             ; preds = %8966
  store i32 0, ptr %1010, align 4
  br label %8970

8970:                                             ; preds = %8969, %8966
  br label %8971

8971:                                             ; preds = %8970, %8965
  br label %8972

8972:                                             ; preds = %8971, %8957
  br label %8973

8973:                                             ; preds = %8972, %countLeadingZeros32.exit129
  %8974 = load i32, ptr %1007, align 4
  %8975 = and i32 %8974, 127
  store i32 %8975, ptr %1011, align 4
  %8976 = load i32, ptr %1006, align 4
  %8977 = trunc i32 %8976 to i16
  %8978 = zext i16 %8977 to i32
  %8979 = icmp sle i32 253, %8978
  br i1 %8979, label %8980, label %9066

8980:                                             ; preds = %8973
  %8981 = load i32, ptr %1006, align 4
  %8982 = icmp slt i32 253, %8981
  br i1 %8982, label %8991, label %8983

8983:                                             ; preds = %8980
  %8984 = load i32, ptr %1006, align 4
  %8985 = icmp eq i32 %8984, 253
  br i1 %8985, label %8986, label %9007

8986:                                             ; preds = %8983
  %8987 = load i32, ptr %1007, align 4
  %8988 = load i32, ptr %1010, align 4
  %8989 = add i32 %8987, %8988
  %8990 = icmp slt i32 %8989, 0
  br i1 %8990, label %8991, label %9007

8991:                                             ; preds = %8986, %8980
  store i32 5, ptr %992, align 4
  %8992 = load i32, ptr %992, align 4
  %8993 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %8994 = or i32 %8993, %8992
  store i32 %8994, ptr @movlite_inline_float_exception_flags, align 4
  %8995 = load i32, ptr %1005, align 4
  store i32 %8995, ptr %993, align 4
  store i32 255, ptr %994, align 4
  store i32 0, ptr %995, align 4
  %8996 = load i32, ptr %993, align 4
  %8997 = shl i32 %8996, 31
  %8998 = load i32, ptr %994, align 4
  %8999 = shl i32 %8998, 23
  %9000 = add i32 %8997, %8999
  %9001 = load i32, ptr %995, align 4
  %9002 = add i32 %9000, %9001
  %9003 = load i32, ptr %1010, align 4
  %9004 = icmp eq i32 %9003, 0
  %9005 = zext i1 %9004 to i32
  %9006 = sub i32 %9002, %9005
  store i32 %9006, ptr %1004, align 4
  br label %roundAndPackFloat32.exit127

9007:                                             ; preds = %8986, %8983
  %9008 = load i32, ptr %1006, align 4
  %9009 = icmp slt i32 %9008, 0
  br i1 %9009, label %9010, label %9065

9010:                                             ; preds = %9007
  %9011 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %9012 = icmp eq i32 %9011, 1
  br i1 %9012, label %9021, label %9013

9013:                                             ; preds = %9010
  %9014 = load i32, ptr %1006, align 4
  %9015 = icmp slt i32 %9014, -1
  br i1 %9015, label %9021, label %9016

9016:                                             ; preds = %9013
  %9017 = load i32, ptr %1007, align 4
  %9018 = load i32, ptr %1010, align 4
  %9019 = add i32 %9017, %9018
  %9020 = icmp ult i32 %9019, -2147483648
  br label %9021

9021:                                             ; preds = %9016, %9013, %9010
  %9022 = phi i1 [ true, %9013 ], [ true, %9010 ], [ %9020, %9016 ]
  %9023 = zext i1 %9022 to i32
  store i32 %9023, ptr %1012, align 4
  %9024 = load i32, ptr %1007, align 4
  %9025 = load i32, ptr %1006, align 4
  %9026 = sub nsw i32 0, %9025
  store i32 %9024, ptr %996, align 4
  store i32 %9026, ptr %997, align 4
  store ptr %1007, ptr %998, align 8
  %9027 = load i32, ptr %997, align 4
  %9028 = icmp eq i32 %9027, 0
  br i1 %9028, label %9029, label %9031

9029:                                             ; preds = %9021
  %9030 = load i32, ptr %996, align 4
  store i32 %9030, ptr %999, align 4
  br label %shift32RightJamming.exit128

9031:                                             ; preds = %9021
  %9032 = load i32, ptr %997, align 4
  %9033 = icmp slt i32 %9032, 32
  br i1 %9033, label %9034, label %9046

9034:                                             ; preds = %9031
  %9035 = load i32, ptr %996, align 4
  %9036 = load i32, ptr %997, align 4
  %9037 = lshr i32 %9035, %9036
  %9038 = load i32, ptr %996, align 4
  %9039 = load i32, ptr %997, align 4
  %9040 = sub nsw i32 0, %9039
  %9041 = and i32 %9040, 31
  %9042 = shl i32 %9038, %9041
  %9043 = icmp ne i32 %9042, 0
  %9044 = zext i1 %9043 to i32
  %9045 = or i32 %9037, %9044
  store i32 %9045, ptr %999, align 4
  br label %9050

9046:                                             ; preds = %9031
  %9047 = load i32, ptr %996, align 4
  %9048 = icmp ne i32 %9047, 0
  %9049 = zext i1 %9048 to i32
  store i32 %9049, ptr %999, align 4
  br label %9050

9050:                                             ; preds = %9046, %9034
  br label %shift32RightJamming.exit128

shift32RightJamming.exit128:                      ; preds = %9029, %9050
  %9051 = load i32, ptr %999, align 4
  %9052 = load ptr, ptr %998, align 8
  store i32 %9051, ptr %9052, align 4
  store i32 0, ptr %1006, align 4
  %9053 = load i32, ptr %1007, align 4
  %9054 = and i32 %9053, 127
  store i32 %9054, ptr %1011, align 4
  %9055 = load i32, ptr %1012, align 4
  %9056 = icmp ne i32 %9055, 0
  br i1 %9056, label %9057, label %9064

9057:                                             ; preds = %shift32RightJamming.exit128
  %9058 = load i32, ptr %1011, align 4
  %9059 = icmp ne i32 %9058, 0
  br i1 %9059, label %9060, label %9064

9060:                                             ; preds = %9057
  store i32 2, ptr %1000, align 4
  %9061 = load i32, ptr %1000, align 4
  %9062 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9063 = or i32 %9062, %9061
  store i32 %9063, ptr @movlite_inline_float_exception_flags, align 4
  br label %9064

9064:                                             ; preds = %9060, %9057, %shift32RightJamming.exit128
  br label %9065

9065:                                             ; preds = %9064, %9007
  br label %9066

9066:                                             ; preds = %9065, %8973
  %9067 = load i32, ptr %1011, align 4
  %9068 = icmp ne i32 %9067, 0
  br i1 %9068, label %9069, label %9072

9069:                                             ; preds = %9066
  %9070 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9071 = or i32 %9070, 1
  store i32 %9071, ptr @movlite_inline_float_exception_flags, align 4
  br label %9072

9072:                                             ; preds = %9069, %9066
  %9073 = load i32, ptr %1007, align 4
  %9074 = load i32, ptr %1010, align 4
  %9075 = add i32 %9073, %9074
  %9076 = lshr i32 %9075, 7
  store i32 %9076, ptr %1007, align 4
  %9077 = load i32, ptr %1011, align 4
  %9078 = xor i32 %9077, 64
  %9079 = icmp eq i32 %9078, 0
  %9080 = zext i1 %9079 to i32
  %9081 = load i32, ptr %1009, align 4
  %9082 = and i32 %9080, %9081
  %9083 = xor i32 %9082, -1
  %9084 = load i32, ptr %1007, align 4
  %9085 = and i32 %9084, %9083
  store i32 %9085, ptr %1007, align 4
  %9086 = load i32, ptr %1007, align 4
  %9087 = icmp eq i32 %9086, 0
  br i1 %9087, label %9088, label %9089

9088:                                             ; preds = %9072
  store i32 0, ptr %1006, align 4
  br label %9089

9089:                                             ; preds = %9088, %9072
  %9090 = load i32, ptr %1005, align 4
  %9091 = load i32, ptr %1006, align 4
  %9092 = load i32, ptr %1007, align 4
  store i32 %9090, ptr %1001, align 4
  store i32 %9091, ptr %1002, align 4
  store i32 %9092, ptr %1003, align 4
  %9093 = load i32, ptr %1001, align 4
  %9094 = shl i32 %9093, 31
  %9095 = load i32, ptr %1002, align 4
  %9096 = shl i32 %9095, 23
  %9097 = add i32 %9094, %9096
  %9098 = load i32, ptr %1003, align 4
  %9099 = add i32 %9097, %9098
  store i32 %9099, ptr %1004, align 4
  br label %roundAndPackFloat32.exit127

roundAndPackFloat32.exit127:                      ; preds = %8991, %9089
  %9100 = load i32, ptr %1004, align 4
  store i32 %9100, ptr %1017, align 4
  br label %subFloat32Sigs.exit126

subFloat32Sigs.exit126:                           ; preds = %propagateFloat32NaN.exit138, %8558, %8576, %propagateFloat32NaN.exit135, %8696, %propagateFloat32NaN.exit131, %8863, %roundAndPackFloat32.exit127
  %9101 = load i32, ptr %1017, align 4
  store i32 %9101, ptr %1028, align 4
  br label %float32_add.exit125

float32_add.exit125:                              ; preds = %addFloat32Sigs.exit141, %subFloat32Sigs.exit126
  %9102 = load i32, ptr %1028, align 4
  %9103 = bitcast i32 %9102 to float
  %9104 = load float, ptr %2031, align 4
  %9105 = bitcast float %9103 to i32
  %9106 = bitcast float %9104 to i32
  store i32 %9105, ptr %1041, align 4
  store i32 %9106, ptr %1042, align 4
  %9107 = load i32, ptr %1041, align 4
  store i32 %9107, ptr %1033, align 4
  %9108 = load i32, ptr %1033, align 4
  %9109 = lshr i32 %9108, 23
  %9110 = and i32 %9109, 255
  %9111 = icmp eq i32 %9110, 255
  br i1 %9111, label %9112, label %9117

9112:                                             ; preds = %float32_add.exit125
  %9113 = load i32, ptr %1041, align 4
  store i32 %9113, ptr %1034, align 4
  %9114 = load i32, ptr %1034, align 4
  %9115 = and i32 %9114, 8388607
  %9116 = icmp ne i32 %9115, 0
  br i1 %9116, label %9128, label %9117

9117:                                             ; preds = %9112, %float32_add.exit125
  %9118 = load i32, ptr %1042, align 4
  store i32 %9118, ptr %1035, align 4
  %9119 = load i32, ptr %1035, align 4
  %9120 = lshr i32 %9119, 23
  %9121 = and i32 %9120, 255
  %9122 = icmp eq i32 %9121, 255
  br i1 %9122, label %9123, label %9132

9123:                                             ; preds = %9117
  %9124 = load i32, ptr %1042, align 4
  store i32 %9124, ptr %1036, align 4
  %9125 = load i32, ptr %1036, align 4
  %9126 = and i32 %9125, 8388607
  %9127 = icmp ne i32 %9126, 0
  br i1 %9127, label %9128, label %9132

9128:                                             ; preds = %9123, %9112
  store i32 16, ptr %1037, align 4
  %9129 = load i32, ptr %1037, align 4
  %9130 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9131 = or i32 %9130, %9129
  store i32 %9131, ptr @movlite_inline_float_exception_flags, align 4
  store i32 0, ptr %1040, align 4
  br label %float32_lt.exit

9132:                                             ; preds = %9123, %9117
  %9133 = load i32, ptr %1041, align 4
  store i32 %9133, ptr %1038, align 4
  %9134 = load i32, ptr %1038, align 4
  %9135 = lshr i32 %9134, 31
  store i32 %9135, ptr %1043, align 4
  %9136 = load i32, ptr %1042, align 4
  store i32 %9136, ptr %1039, align 4
  %9137 = load i32, ptr %1039, align 4
  %9138 = lshr i32 %9137, 31
  store i32 %9138, ptr %1044, align 4
  %9139 = load i32, ptr %1043, align 4
  %9140 = load i32, ptr %1044, align 4
  %9141 = icmp ne i32 %9139, %9140
  br i1 %9141, label %9142, label %9154

9142:                                             ; preds = %9132
  %9143 = load i32, ptr %1043, align 4
  %9144 = icmp ne i32 %9143, 0
  br i1 %9144, label %9145, label %9151

9145:                                             ; preds = %9142
  %9146 = load i32, ptr %1041, align 4
  %9147 = load i32, ptr %1042, align 4
  %9148 = or i32 %9146, %9147
  %9149 = shl i32 %9148, 1
  %9150 = icmp ne i32 %9149, 0
  br label %9151

9151:                                             ; preds = %9145, %9142
  %9152 = phi i1 [ false, %9142 ], [ %9150, %9145 ]
  %9153 = zext i1 %9152 to i32
  store i32 %9153, ptr %1040, align 4
  br label %float32_lt.exit

9154:                                             ; preds = %9132
  %9155 = load i32, ptr %1041, align 4
  %9156 = load i32, ptr %1042, align 4
  %9157 = icmp ne i32 %9155, %9156
  br i1 %9157, label %9158, label %9166

9158:                                             ; preds = %9154
  %9159 = load i32, ptr %1043, align 4
  %9160 = load i32, ptr %1041, align 4
  %9161 = load i32, ptr %1042, align 4
  %9162 = icmp ult i32 %9160, %9161
  %9163 = zext i1 %9162 to i32
  %9164 = xor i32 %9159, %9163
  %9165 = icmp ne i32 %9164, 0
  br label %9166

9166:                                             ; preds = %9158, %9154
  %9167 = phi i1 [ false, %9154 ], [ %9165, %9158 ]
  %9168 = zext i1 %9167 to i32
  store i32 %9168, ptr %1040, align 4
  br label %float32_lt.exit

float32_lt.exit:                                  ; preds = %9128, %9151, %9166
  %9169 = load i32, ptr %1040, align 4
  %9170 = icmp ne i32 %9169, 0
  store i1 %9170, ptr %.reg2mem, align 1
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 7) #3
  br label %9171

9171:                                             ; preds = %float32_lt.exit, %7732
  %.reload = load i1, ptr %.reg2mem, align 1
  %9172 = zext i1 %.reload to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %9172, i32 10, i32 8) #3
  br i1 %.reload, label %9173, label %15805

9173:                                             ; preds = %9171
  %9174 = load float, ptr %2024, align 4
  %9175 = bitcast float %9174 to i32
  store i32 1073741824, ptr %1135, align 4
  store i32 %9175, ptr %1136, align 4
  %9176 = load i32, ptr %1135, align 4
  store i32 %9176, ptr %1045, align 4
  %9177 = load i32, ptr %1045, align 4
  %9178 = and i32 %9177, 8388607
  store i32 %9178, ptr %1143, align 4
  %9179 = load i32, ptr %1135, align 4
  store i32 %9179, ptr %1046, align 4
  %9180 = load i32, ptr %1046, align 4
  %9181 = lshr i32 %9180, 23
  %9182 = and i32 %9181, 255
  store i32 %9182, ptr %1140, align 4
  %9183 = load i32, ptr %1135, align 4
  store i32 %9183, ptr %1047, align 4
  %9184 = load i32, ptr %1047, align 4
  %9185 = lshr i32 %9184, 31
  store i32 %9185, ptr %1137, align 4
  %9186 = load i32, ptr %1136, align 4
  store i32 %9186, ptr %1048, align 4
  %9187 = load i32, ptr %1048, align 4
  %9188 = and i32 %9187, 8388607
  store i32 %9188, ptr %1144, align 4
  %9189 = load i32, ptr %1136, align 4
  store i32 %9189, ptr %1049, align 4
  %9190 = load i32, ptr %1049, align 4
  %9191 = lshr i32 %9190, 23
  %9192 = and i32 %9191, 255
  store i32 %9192, ptr %1141, align 4
  %9193 = load i32, ptr %1136, align 4
  store i32 %9193, ptr %1050, align 4
  %9194 = load i32, ptr %1050, align 4
  %9195 = lshr i32 %9194, 31
  store i32 %9195, ptr %1138, align 4
  %9196 = load i32, ptr %1137, align 4
  %9197 = load i32, ptr %1138, align 4
  %9198 = xor i32 %9196, %9197
  store i32 %9198, ptr %1139, align 4
  %9199 = load i32, ptr %1140, align 4
  %9200 = icmp eq i32 %9199, 255
  br i1 %9200, label %9201, label %9334

9201:                                             ; preds = %9173
  %9202 = load i32, ptr %1143, align 4
  %9203 = icmp ne i32 %9202, 0
  br i1 %9203, label %9210, label %9204

9204:                                             ; preds = %9201
  %9205 = load i32, ptr %1141, align 4
  %9206 = icmp eq i32 %9205, 255
  br i1 %9206, label %9207, label %9316

9207:                                             ; preds = %9204
  %9208 = load i32, ptr %1144, align 4
  %9209 = icmp ne i32 %9208, 0
  br i1 %9209, label %9210, label %9316

9210:                                             ; preds = %9207, %9201
  %9211 = load i32, ptr %1135, align 4
  %9212 = load i32, ptr %1136, align 4
  store i32 %9211, ptr %1057, align 4
  store i32 %9212, ptr %1058, align 4
  %9213 = load i32, ptr %1057, align 4
  store i32 %9213, ptr %1051, align 4
  %9214 = load i32, ptr %1051, align 4
  %9215 = shl i32 %9214, 1
  %9216 = icmp ult i32 -16777216, %9215
  %9217 = zext i1 %9216 to i32
  store i32 %9217, ptr %1059, align 4
  %9218 = load i32, ptr %1057, align 4
  store i32 %9218, ptr %1052, align 4
  %9219 = load i32, ptr %1052, align 4
  %9220 = lshr i32 %9219, 22
  %9221 = and i32 %9220, 511
  %9222 = icmp eq i32 %9221, 510
  br i1 %9222, label %9223, label %float32_is_signaling_nan.exit124

9223:                                             ; preds = %9210
  %9224 = load i32, ptr %1052, align 4
  %9225 = and i32 %9224, 4194303
  %9226 = icmp ne i32 %9225, 0
  br label %float32_is_signaling_nan.exit124

float32_is_signaling_nan.exit124:                 ; preds = %9210, %9223
  %9227 = phi i1 [ false, %9210 ], [ %9226, %9223 ]
  %9228 = zext i1 %9227 to i32
  store i32 %9228, ptr %1060, align 4
  %9229 = load i32, ptr %1058, align 4
  store i32 %9229, ptr %1053, align 4
  %9230 = load i32, ptr %1053, align 4
  %9231 = shl i32 %9230, 1
  %9232 = icmp ult i32 -16777216, %9231
  %9233 = zext i1 %9232 to i32
  store i32 %9233, ptr %1061, align 4
  %9234 = load i32, ptr %1058, align 4
  store i32 %9234, ptr %1054, align 4
  %9235 = load i32, ptr %1054, align 4
  %9236 = lshr i32 %9235, 22
  %9237 = and i32 %9236, 511
  %9238 = icmp eq i32 %9237, 510
  br i1 %9238, label %9239, label %float32_is_signaling_nan.exit123

9239:                                             ; preds = %float32_is_signaling_nan.exit124
  %9240 = load i32, ptr %1054, align 4
  %9241 = and i32 %9240, 4194303
  %9242 = icmp ne i32 %9241, 0
  br label %float32_is_signaling_nan.exit123

float32_is_signaling_nan.exit123:                 ; preds = %float32_is_signaling_nan.exit124, %9239
  %9243 = phi i1 [ false, %float32_is_signaling_nan.exit124 ], [ %9242, %9239 ]
  %9244 = zext i1 %9243 to i32
  store i32 %9244, ptr %1062, align 4
  %9245 = load i32, ptr %1057, align 4
  %9246 = or i32 %9245, 4194304
  store i32 %9246, ptr %1057, align 4
  %9247 = load i32, ptr %1058, align 4
  %9248 = or i32 %9247, 4194304
  store i32 %9248, ptr %1058, align 4
  %9249 = load i32, ptr %1060, align 4
  %9250 = load i32, ptr %1062, align 4
  %9251 = or i32 %9249, %9250
  %9252 = icmp ne i32 %9251, 0
  br i1 %9252, label %9253, label %9257

9253:                                             ; preds = %float32_is_signaling_nan.exit123
  store i32 16, ptr %1055, align 4
  %9254 = load i32, ptr %1055, align 4
  %9255 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9256 = or i32 %9255, %9254
  store i32 %9256, ptr @movlite_inline_float_exception_flags, align 4
  br label %9257

9257:                                             ; preds = %9253, %float32_is_signaling_nan.exit123
  %9258 = load i32, ptr %1060, align 4
  %9259 = icmp ne i32 %9258, 0
  br i1 %9259, label %9260, label %9273

9260:                                             ; preds = %9257
  %9261 = load i32, ptr %1062, align 4
  %9262 = icmp ne i32 %9261, 0
  br i1 %9262, label %9263, label %9264

9263:                                             ; preds = %9260
  br label %9287

9264:                                             ; preds = %9260
  %9265 = load i32, ptr %1061, align 4
  %9266 = icmp ne i32 %9265, 0
  br i1 %9266, label %9267, label %9269

9267:                                             ; preds = %9264
  %9268 = load i32, ptr %1058, align 4
  br label %9271

9269:                                             ; preds = %9264
  %9270 = load i32, ptr %1057, align 4
  br label %9271

9271:                                             ; preds = %9269, %9267
  %9272 = phi i32 [ %9268, %9267 ], [ %9270, %9269 ]
  store i32 %9272, ptr %1056, align 4
  br label %propagateFloat32NaN.exit122

9273:                                             ; preds = %9257
  %9274 = load i32, ptr %1059, align 4
  %9275 = icmp ne i32 %9274, 0
  br i1 %9275, label %9276, label %9313

9276:                                             ; preds = %9273
  %9277 = load i32, ptr %1062, align 4
  %9278 = load i32, ptr %1061, align 4
  %9279 = icmp ne i32 %9278, 0
  %9280 = xor i1 %9279, true
  %9281 = zext i1 %9280 to i32
  %9282 = or i32 %9277, %9281
  %9283 = icmp ne i32 %9282, 0
  br i1 %9283, label %9284, label %9286

9284:                                             ; preds = %9276
  %9285 = load i32, ptr %1057, align 4
  store i32 %9285, ptr %1056, align 4
  br label %propagateFloat32NaN.exit122

9286:                                             ; preds = %9276
  br label %9287

9287:                                             ; preds = %9286, %9263
  %9288 = load i32, ptr %1057, align 4
  %9289 = shl i32 %9288, 1
  %9290 = load i32, ptr %1058, align 4
  %9291 = shl i32 %9290, 1
  %9292 = icmp ult i32 %9289, %9291
  br i1 %9292, label %9293, label %9295

9293:                                             ; preds = %9287
  %9294 = load i32, ptr %1058, align 4
  store i32 %9294, ptr %1056, align 4
  br label %propagateFloat32NaN.exit122

9295:                                             ; preds = %9287
  %9296 = load i32, ptr %1058, align 4
  %9297 = shl i32 %9296, 1
  %9298 = load i32, ptr %1057, align 4
  %9299 = shl i32 %9298, 1
  %9300 = icmp ult i32 %9297, %9299
  br i1 %9300, label %9301, label %9303

9301:                                             ; preds = %9295
  %9302 = load i32, ptr %1057, align 4
  store i32 %9302, ptr %1056, align 4
  br label %propagateFloat32NaN.exit122

9303:                                             ; preds = %9295
  %9304 = load i32, ptr %1057, align 4
  %9305 = load i32, ptr %1058, align 4
  %9306 = icmp ult i32 %9304, %9305
  br i1 %9306, label %9307, label %9309

9307:                                             ; preds = %9303
  %9308 = load i32, ptr %1057, align 4
  br label %9311

9309:                                             ; preds = %9303
  %9310 = load i32, ptr %1058, align 4
  br label %9311

9311:                                             ; preds = %9309, %9307
  %9312 = phi i32 [ %9308, %9307 ], [ %9310, %9309 ]
  store i32 %9312, ptr %1056, align 4
  br label %propagateFloat32NaN.exit122

9313:                                             ; preds = %9273
  %9314 = load i32, ptr %1058, align 4
  store i32 %9314, ptr %1056, align 4
  br label %propagateFloat32NaN.exit122

propagateFloat32NaN.exit122:                      ; preds = %9271, %9284, %9293, %9301, %9311, %9313
  %9315 = load i32, ptr %1056, align 4
  store i32 %9315, ptr %1134, align 4
  br label %float32_mul.exit114

9316:                                             ; preds = %9207, %9204
  %9317 = load i32, ptr %1141, align 4
  %9318 = load i32, ptr %1144, align 4
  %9319 = or i32 %9317, %9318
  %9320 = icmp eq i32 %9319, 0
  br i1 %9320, label %9321, label %9325

9321:                                             ; preds = %9316
  store i32 16, ptr %1063, align 4
  %9322 = load i32, ptr %1063, align 4
  %9323 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9324 = or i32 %9323, %9322
  store i32 %9324, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1134, align 4
  br label %float32_mul.exit114

9325:                                             ; preds = %9316
  %9326 = load i32, ptr %1139, align 4
  store i32 %9326, ptr %1064, align 4
  store i32 255, ptr %1065, align 4
  store i32 0, ptr %1066, align 4
  %9327 = load i32, ptr %1064, align 4
  %9328 = shl i32 %9327, 31
  %9329 = load i32, ptr %1065, align 4
  %9330 = shl i32 %9329, 23
  %9331 = add i32 %9328, %9330
  %9332 = load i32, ptr %1066, align 4
  %9333 = add i32 %9331, %9332
  store i32 %9333, ptr %1134, align 4
  br label %float32_mul.exit114

9334:                                             ; preds = %9173
  %9335 = load i32, ptr %1141, align 4
  %9336 = icmp eq i32 %9335, 255
  br i1 %9336, label %9337, label %9464

9337:                                             ; preds = %9334
  %9338 = load i32, ptr %1144, align 4
  %9339 = icmp ne i32 %9338, 0
  br i1 %9339, label %9340, label %9446

9340:                                             ; preds = %9337
  %9341 = load i32, ptr %1135, align 4
  %9342 = load i32, ptr %1136, align 4
  store i32 %9341, ptr %1073, align 4
  store i32 %9342, ptr %1074, align 4
  %9343 = load i32, ptr %1073, align 4
  store i32 %9343, ptr %1067, align 4
  %9344 = load i32, ptr %1067, align 4
  %9345 = shl i32 %9344, 1
  %9346 = icmp ult i32 -16777216, %9345
  %9347 = zext i1 %9346 to i32
  store i32 %9347, ptr %1075, align 4
  %9348 = load i32, ptr %1073, align 4
  store i32 %9348, ptr %1068, align 4
  %9349 = load i32, ptr %1068, align 4
  %9350 = lshr i32 %9349, 22
  %9351 = and i32 %9350, 511
  %9352 = icmp eq i32 %9351, 510
  br i1 %9352, label %9353, label %float32_is_signaling_nan.exit121

9353:                                             ; preds = %9340
  %9354 = load i32, ptr %1068, align 4
  %9355 = and i32 %9354, 4194303
  %9356 = icmp ne i32 %9355, 0
  br label %float32_is_signaling_nan.exit121

float32_is_signaling_nan.exit121:                 ; preds = %9340, %9353
  %9357 = phi i1 [ false, %9340 ], [ %9356, %9353 ]
  %9358 = zext i1 %9357 to i32
  store i32 %9358, ptr %1076, align 4
  %9359 = load i32, ptr %1074, align 4
  store i32 %9359, ptr %1069, align 4
  %9360 = load i32, ptr %1069, align 4
  %9361 = shl i32 %9360, 1
  %9362 = icmp ult i32 -16777216, %9361
  %9363 = zext i1 %9362 to i32
  store i32 %9363, ptr %1077, align 4
  %9364 = load i32, ptr %1074, align 4
  store i32 %9364, ptr %1070, align 4
  %9365 = load i32, ptr %1070, align 4
  %9366 = lshr i32 %9365, 22
  %9367 = and i32 %9366, 511
  %9368 = icmp eq i32 %9367, 510
  br i1 %9368, label %9369, label %float32_is_signaling_nan.exit120

9369:                                             ; preds = %float32_is_signaling_nan.exit121
  %9370 = load i32, ptr %1070, align 4
  %9371 = and i32 %9370, 4194303
  %9372 = icmp ne i32 %9371, 0
  br label %float32_is_signaling_nan.exit120

float32_is_signaling_nan.exit120:                 ; preds = %float32_is_signaling_nan.exit121, %9369
  %9373 = phi i1 [ false, %float32_is_signaling_nan.exit121 ], [ %9372, %9369 ]
  %9374 = zext i1 %9373 to i32
  store i32 %9374, ptr %1078, align 4
  %9375 = load i32, ptr %1073, align 4
  %9376 = or i32 %9375, 4194304
  store i32 %9376, ptr %1073, align 4
  %9377 = load i32, ptr %1074, align 4
  %9378 = or i32 %9377, 4194304
  store i32 %9378, ptr %1074, align 4
  %9379 = load i32, ptr %1076, align 4
  %9380 = load i32, ptr %1078, align 4
  %9381 = or i32 %9379, %9380
  %9382 = icmp ne i32 %9381, 0
  br i1 %9382, label %9383, label %9387

9383:                                             ; preds = %float32_is_signaling_nan.exit120
  store i32 16, ptr %1071, align 4
  %9384 = load i32, ptr %1071, align 4
  %9385 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9386 = or i32 %9385, %9384
  store i32 %9386, ptr @movlite_inline_float_exception_flags, align 4
  br label %9387

9387:                                             ; preds = %9383, %float32_is_signaling_nan.exit120
  %9388 = load i32, ptr %1076, align 4
  %9389 = icmp ne i32 %9388, 0
  br i1 %9389, label %9390, label %9403

9390:                                             ; preds = %9387
  %9391 = load i32, ptr %1078, align 4
  %9392 = icmp ne i32 %9391, 0
  br i1 %9392, label %9393, label %9394

9393:                                             ; preds = %9390
  br label %9417

9394:                                             ; preds = %9390
  %9395 = load i32, ptr %1077, align 4
  %9396 = icmp ne i32 %9395, 0
  br i1 %9396, label %9397, label %9399

9397:                                             ; preds = %9394
  %9398 = load i32, ptr %1074, align 4
  br label %9401

9399:                                             ; preds = %9394
  %9400 = load i32, ptr %1073, align 4
  br label %9401

9401:                                             ; preds = %9399, %9397
  %9402 = phi i32 [ %9398, %9397 ], [ %9400, %9399 ]
  store i32 %9402, ptr %1072, align 4
  br label %propagateFloat32NaN.exit119

9403:                                             ; preds = %9387
  %9404 = load i32, ptr %1075, align 4
  %9405 = icmp ne i32 %9404, 0
  br i1 %9405, label %9406, label %9443

9406:                                             ; preds = %9403
  %9407 = load i32, ptr %1078, align 4
  %9408 = load i32, ptr %1077, align 4
  %9409 = icmp ne i32 %9408, 0
  %9410 = xor i1 %9409, true
  %9411 = zext i1 %9410 to i32
  %9412 = or i32 %9407, %9411
  %9413 = icmp ne i32 %9412, 0
  br i1 %9413, label %9414, label %9416

9414:                                             ; preds = %9406
  %9415 = load i32, ptr %1073, align 4
  store i32 %9415, ptr %1072, align 4
  br label %propagateFloat32NaN.exit119

9416:                                             ; preds = %9406
  br label %9417

9417:                                             ; preds = %9416, %9393
  %9418 = load i32, ptr %1073, align 4
  %9419 = shl i32 %9418, 1
  %9420 = load i32, ptr %1074, align 4
  %9421 = shl i32 %9420, 1
  %9422 = icmp ult i32 %9419, %9421
  br i1 %9422, label %9423, label %9425

9423:                                             ; preds = %9417
  %9424 = load i32, ptr %1074, align 4
  store i32 %9424, ptr %1072, align 4
  br label %propagateFloat32NaN.exit119

9425:                                             ; preds = %9417
  %9426 = load i32, ptr %1074, align 4
  %9427 = shl i32 %9426, 1
  %9428 = load i32, ptr %1073, align 4
  %9429 = shl i32 %9428, 1
  %9430 = icmp ult i32 %9427, %9429
  br i1 %9430, label %9431, label %9433

9431:                                             ; preds = %9425
  %9432 = load i32, ptr %1073, align 4
  store i32 %9432, ptr %1072, align 4
  br label %propagateFloat32NaN.exit119

9433:                                             ; preds = %9425
  %9434 = load i32, ptr %1073, align 4
  %9435 = load i32, ptr %1074, align 4
  %9436 = icmp ult i32 %9434, %9435
  br i1 %9436, label %9437, label %9439

9437:                                             ; preds = %9433
  %9438 = load i32, ptr %1073, align 4
  br label %9441

9439:                                             ; preds = %9433
  %9440 = load i32, ptr %1074, align 4
  br label %9441

9441:                                             ; preds = %9439, %9437
  %9442 = phi i32 [ %9438, %9437 ], [ %9440, %9439 ]
  store i32 %9442, ptr %1072, align 4
  br label %propagateFloat32NaN.exit119

9443:                                             ; preds = %9403
  %9444 = load i32, ptr %1074, align 4
  store i32 %9444, ptr %1072, align 4
  br label %propagateFloat32NaN.exit119

propagateFloat32NaN.exit119:                      ; preds = %9401, %9414, %9423, %9431, %9441, %9443
  %9445 = load i32, ptr %1072, align 4
  store i32 %9445, ptr %1134, align 4
  br label %float32_mul.exit114

9446:                                             ; preds = %9337
  %9447 = load i32, ptr %1140, align 4
  %9448 = load i32, ptr %1143, align 4
  %9449 = or i32 %9447, %9448
  %9450 = icmp eq i32 %9449, 0
  br i1 %9450, label %9451, label %9455

9451:                                             ; preds = %9446
  store i32 16, ptr %1079, align 4
  %9452 = load i32, ptr %1079, align 4
  %9453 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9454 = or i32 %9453, %9452
  store i32 %9454, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1134, align 4
  br label %float32_mul.exit114

9455:                                             ; preds = %9446
  %9456 = load i32, ptr %1139, align 4
  store i32 %9456, ptr %1080, align 4
  store i32 255, ptr %1081, align 4
  store i32 0, ptr %1082, align 4
  %9457 = load i32, ptr %1080, align 4
  %9458 = shl i32 %9457, 31
  %9459 = load i32, ptr %1081, align 4
  %9460 = shl i32 %9459, 23
  %9461 = add i32 %9458, %9460
  %9462 = load i32, ptr %1082, align 4
  %9463 = add i32 %9461, %9462
  store i32 %9463, ptr %1134, align 4
  br label %float32_mul.exit114

9464:                                             ; preds = %9334
  %9465 = load i32, ptr %1140, align 4
  %9466 = icmp eq i32 %9465, 0
  br i1 %9466, label %9467, label %9513

9467:                                             ; preds = %9464
  %9468 = load i32, ptr %1143, align 4
  %9469 = icmp eq i32 %9468, 0
  br i1 %9469, label %9470, label %9479

9470:                                             ; preds = %9467
  %9471 = load i32, ptr %1139, align 4
  store i32 %9471, ptr %1083, align 4
  store i32 0, ptr %1084, align 4
  store i32 0, ptr %1085, align 4
  %9472 = load i32, ptr %1083, align 4
  %9473 = shl i32 %9472, 31
  %9474 = load i32, ptr %1084, align 4
  %9475 = shl i32 %9474, 23
  %9476 = add i32 %9473, %9475
  %9477 = load i32, ptr %1085, align 4
  %9478 = add i32 %9476, %9477
  store i32 %9478, ptr %1134, align 4
  br label %float32_mul.exit114

9479:                                             ; preds = %9467
  %9480 = load i32, ptr %1143, align 4
  store i32 %9480, ptr %1088, align 4
  store ptr %1140, ptr %1089, align 8
  store ptr %1143, ptr %1090, align 8
  %9481 = load i32, ptr %1088, align 4
  store i32 %9481, ptr %1086, align 4
  store i32 0, ptr %1087, align 4
  %9482 = load i32, ptr %1086, align 4
  %9483 = icmp ult i32 %9482, 65536
  br i1 %9483, label %9484, label %9489

9484:                                             ; preds = %9479
  %9485 = load i32, ptr %1087, align 4
  %9486 = add nsw i32 %9485, 16
  store i32 %9486, ptr %1087, align 4
  %9487 = load i32, ptr %1086, align 4
  %9488 = shl i32 %9487, 16
  store i32 %9488, ptr %1086, align 4
  br label %9489

9489:                                             ; preds = %9484, %9479
  %9490 = load i32, ptr %1086, align 4
  %9491 = icmp ult i32 %9490, 16777216
  br i1 %9491, label %9492, label %countLeadingZeros32.exit118

9492:                                             ; preds = %9489
  %9493 = load i32, ptr %1087, align 4
  %9494 = add nsw i32 %9493, 8
  store i32 %9494, ptr %1087, align 4
  %9495 = load i32, ptr %1086, align 4
  %9496 = shl i32 %9495, 8
  store i32 %9496, ptr %1086, align 4
  br label %countLeadingZeros32.exit118

countLeadingZeros32.exit118:                      ; preds = %9489, %9492
  %9497 = load i32, ptr %1086, align 4
  %9498 = lshr i32 %9497, 24
  %9499 = zext i32 %9498 to i64
  %9500 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %9499
  %9501 = load i32, ptr %9500, align 4
  %9502 = load i32, ptr %1087, align 4
  %9503 = add nsw i32 %9502, %9501
  store i32 %9503, ptr %1087, align 4
  %9504 = load i32, ptr %1087, align 4
  %9505 = sub nsw i32 %9504, 8
  store i32 %9505, ptr %1091, align 4
  %9506 = load i32, ptr %1088, align 4
  %9507 = load i32, ptr %1091, align 4
  %9508 = shl i32 %9506, %9507
  %9509 = load ptr, ptr %1090, align 8
  store i32 %9508, ptr %9509, align 4
  %9510 = load i32, ptr %1091, align 4
  %9511 = sub nsw i32 1, %9510
  %9512 = load ptr, ptr %1089, align 8
  store i32 %9511, ptr %9512, align 4
  br label %9513

9513:                                             ; preds = %countLeadingZeros32.exit118, %9464
  %9514 = load i32, ptr %1141, align 4
  %9515 = icmp eq i32 %9514, 0
  br i1 %9515, label %9516, label %9562

9516:                                             ; preds = %9513
  %9517 = load i32, ptr %1144, align 4
  %9518 = icmp eq i32 %9517, 0
  br i1 %9518, label %9519, label %9528

9519:                                             ; preds = %9516
  %9520 = load i32, ptr %1139, align 4
  store i32 %9520, ptr %1092, align 4
  store i32 0, ptr %1093, align 4
  store i32 0, ptr %1094, align 4
  %9521 = load i32, ptr %1092, align 4
  %9522 = shl i32 %9521, 31
  %9523 = load i32, ptr %1093, align 4
  %9524 = shl i32 %9523, 23
  %9525 = add i32 %9522, %9524
  %9526 = load i32, ptr %1094, align 4
  %9527 = add i32 %9525, %9526
  store i32 %9527, ptr %1134, align 4
  br label %float32_mul.exit114

9528:                                             ; preds = %9516
  %9529 = load i32, ptr %1144, align 4
  store i32 %9529, ptr %1097, align 4
  store ptr %1141, ptr %1098, align 8
  store ptr %1144, ptr %1099, align 8
  %9530 = load i32, ptr %1097, align 4
  store i32 %9530, ptr %1095, align 4
  store i32 0, ptr %1096, align 4
  %9531 = load i32, ptr %1095, align 4
  %9532 = icmp ult i32 %9531, 65536
  br i1 %9532, label %9533, label %9538

9533:                                             ; preds = %9528
  %9534 = load i32, ptr %1096, align 4
  %9535 = add nsw i32 %9534, 16
  store i32 %9535, ptr %1096, align 4
  %9536 = load i32, ptr %1095, align 4
  %9537 = shl i32 %9536, 16
  store i32 %9537, ptr %1095, align 4
  br label %9538

9538:                                             ; preds = %9533, %9528
  %9539 = load i32, ptr %1095, align 4
  %9540 = icmp ult i32 %9539, 16777216
  br i1 %9540, label %9541, label %countLeadingZeros32.exit117

9541:                                             ; preds = %9538
  %9542 = load i32, ptr %1096, align 4
  %9543 = add nsw i32 %9542, 8
  store i32 %9543, ptr %1096, align 4
  %9544 = load i32, ptr %1095, align 4
  %9545 = shl i32 %9544, 8
  store i32 %9545, ptr %1095, align 4
  br label %countLeadingZeros32.exit117

countLeadingZeros32.exit117:                      ; preds = %9538, %9541
  %9546 = load i32, ptr %1095, align 4
  %9547 = lshr i32 %9546, 24
  %9548 = zext i32 %9547 to i64
  %9549 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %9548
  %9550 = load i32, ptr %9549, align 4
  %9551 = load i32, ptr %1096, align 4
  %9552 = add nsw i32 %9551, %9550
  store i32 %9552, ptr %1096, align 4
  %9553 = load i32, ptr %1096, align 4
  %9554 = sub nsw i32 %9553, 8
  store i32 %9554, ptr %1100, align 4
  %9555 = load i32, ptr %1097, align 4
  %9556 = load i32, ptr %1100, align 4
  %9557 = shl i32 %9555, %9556
  %9558 = load ptr, ptr %1099, align 8
  store i32 %9557, ptr %9558, align 4
  %9559 = load i32, ptr %1100, align 4
  %9560 = sub nsw i32 1, %9559
  %9561 = load ptr, ptr %1098, align 8
  store i32 %9560, ptr %9561, align 4
  br label %9562

9562:                                             ; preds = %countLeadingZeros32.exit117, %9513
  %9563 = load i32, ptr %1140, align 4
  %9564 = load i32, ptr %1141, align 4
  %9565 = add nsw i32 %9563, %9564
  %9566 = sub nsw i32 %9565, 127
  store i32 %9566, ptr %1142, align 4
  %9567 = load i32, ptr %1143, align 4
  %9568 = or i32 %9567, 8388608
  %9569 = shl i32 %9568, 7
  store i32 %9569, ptr %1143, align 4
  %9570 = load i32, ptr %1144, align 4
  %9571 = or i32 %9570, 8388608
  %9572 = shl i32 %9571, 8
  store i32 %9572, ptr %1144, align 4
  %9573 = load i32, ptr %1143, align 4
  %9574 = load i32, ptr %1144, align 4
  store i32 %9573, ptr %1101, align 4
  store i32 %9574, ptr %1102, align 4
  store ptr %1145, ptr %1103, align 8
  store ptr %1146, ptr %1104, align 8
  %9575 = load i32, ptr %1101, align 4
  %9576 = trunc i32 %9575 to i16
  store i16 %9576, ptr %1106, align 2
  %9577 = load i32, ptr %1101, align 4
  %9578 = lshr i32 %9577, 16
  %9579 = trunc i32 %9578 to i16
  store i16 %9579, ptr %1105, align 2
  %9580 = load i32, ptr %1102, align 4
  %9581 = trunc i32 %9580 to i16
  store i16 %9581, ptr %1108, align 2
  %9582 = load i32, ptr %1102, align 4
  %9583 = lshr i32 %9582, 16
  %9584 = trunc i32 %9583 to i16
  store i16 %9584, ptr %1107, align 2
  %9585 = load i16, ptr %1106, align 2
  %9586 = zext i16 %9585 to i32
  %9587 = load i16, ptr %1108, align 2
  %9588 = zext i16 %9587 to i32
  %9589 = mul i32 %9586, %9588
  store i32 %9589, ptr %1112, align 4
  %9590 = load i16, ptr %1106, align 2
  %9591 = zext i16 %9590 to i32
  %9592 = load i16, ptr %1107, align 2
  %9593 = zext i16 %9592 to i32
  %9594 = mul i32 %9591, %9593
  store i32 %9594, ptr %1110, align 4
  %9595 = load i16, ptr %1105, align 2
  %9596 = zext i16 %9595 to i32
  %9597 = load i16, ptr %1108, align 2
  %9598 = zext i16 %9597 to i32
  %9599 = mul i32 %9596, %9598
  store i32 %9599, ptr %1111, align 4
  %9600 = load i16, ptr %1105, align 2
  %9601 = zext i16 %9600 to i32
  %9602 = load i16, ptr %1107, align 2
  %9603 = zext i16 %9602 to i32
  %9604 = mul i32 %9601, %9603
  store i32 %9604, ptr %1109, align 4
  %9605 = load i32, ptr %1111, align 4
  %9606 = load i32, ptr %1110, align 4
  %9607 = add i32 %9606, %9605
  store i32 %9607, ptr %1110, align 4
  %9608 = load i32, ptr %1110, align 4
  %9609 = load i32, ptr %1111, align 4
  %9610 = icmp ult i32 %9608, %9609
  %9611 = zext i1 %9610 to i32
  %9612 = shl i32 %9611, 16
  %9613 = load i32, ptr %1110, align 4
  %9614 = lshr i32 %9613, 16
  %9615 = add i32 %9612, %9614
  %9616 = load i32, ptr %1109, align 4
  %9617 = add i32 %9616, %9615
  store i32 %9617, ptr %1109, align 4
  %9618 = load i32, ptr %1110, align 4
  %9619 = shl i32 %9618, 16
  store i32 %9619, ptr %1110, align 4
  %9620 = load i32, ptr %1110, align 4
  %9621 = load i32, ptr %1112, align 4
  %9622 = add i32 %9621, %9620
  store i32 %9622, ptr %1112, align 4
  %9623 = load i32, ptr %1112, align 4
  %9624 = load i32, ptr %1110, align 4
  %9625 = icmp ult i32 %9623, %9624
  %9626 = zext i1 %9625 to i32
  %9627 = load i32, ptr %1109, align 4
  %9628 = add i32 %9627, %9626
  store i32 %9628, ptr %1109, align 4
  %9629 = load i32, ptr %1112, align 4
  %9630 = load ptr, ptr %1104, align 8
  store i32 %9629, ptr %9630, align 4
  %9631 = load i32, ptr %1109, align 4
  %9632 = load ptr, ptr %1103, align 8
  store i32 %9631, ptr %9632, align 4
  %9633 = load i32, ptr %1146, align 4
  %9634 = icmp ne i32 %9633, 0
  %9635 = zext i1 %9634 to i32
  %9636 = load i32, ptr %1145, align 4
  %9637 = or i32 %9636, %9635
  store i32 %9637, ptr %1145, align 4
  %9638 = load i32, ptr %1145, align 4
  %9639 = shl i32 %9638, 1
  %9640 = icmp sle i32 0, %9639
  br i1 %9640, label %9641, label %9646

9641:                                             ; preds = %9562
  %9642 = load i32, ptr %1145, align 4
  %9643 = shl i32 %9642, 1
  store i32 %9643, ptr %1145, align 4
  %9644 = load i32, ptr %1142, align 4
  %9645 = add nsw i32 %9644, -1
  store i32 %9645, ptr %1142, align 4
  br label %9646

9646:                                             ; preds = %9641, %9562
  %9647 = load i32, ptr %1139, align 4
  %9648 = load i32, ptr %1142, align 4
  %9649 = load i32, ptr %1145, align 4
  store i32 %9647, ptr %1126, align 4
  store i32 %9648, ptr %1127, align 4
  store i32 %9649, ptr %1128, align 4
  %9650 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %9650, ptr %1129, align 4
  %9651 = load i32, ptr %1129, align 4
  %9652 = icmp eq i32 %9651, 0
  %9653 = zext i1 %9652 to i32
  store i32 %9653, ptr %1130, align 4
  store i32 64, ptr %1131, align 4
  %9654 = load i32, ptr %1130, align 4
  %9655 = icmp ne i32 %9654, 0
  br i1 %9655, label %9675, label %9656

9656:                                             ; preds = %9646
  %9657 = load i32, ptr %1129, align 4
  %9658 = icmp eq i32 %9657, 1
  br i1 %9658, label %9659, label %9660

9659:                                             ; preds = %9656
  store i32 0, ptr %1131, align 4
  br label %9674

9660:                                             ; preds = %9656
  store i32 127, ptr %1131, align 4
  %9661 = load i32, ptr %1126, align 4
  %9662 = icmp ne i32 %9661, 0
  br i1 %9662, label %9663, label %9668

9663:                                             ; preds = %9660
  %9664 = load i32, ptr %1129, align 4
  %9665 = icmp eq i32 %9664, 3
  br i1 %9665, label %9666, label %9667

9666:                                             ; preds = %9663
  store i32 0, ptr %1131, align 4
  br label %9667

9667:                                             ; preds = %9666, %9663
  br label %9673

9668:                                             ; preds = %9660
  %9669 = load i32, ptr %1129, align 4
  %9670 = icmp eq i32 %9669, 2
  br i1 %9670, label %9671, label %9672

9671:                                             ; preds = %9668
  store i32 0, ptr %1131, align 4
  br label %9672

9672:                                             ; preds = %9671, %9668
  br label %9673

9673:                                             ; preds = %9672, %9667
  br label %9674

9674:                                             ; preds = %9673, %9659
  br label %9675

9675:                                             ; preds = %9674, %9646
  %9676 = load i32, ptr %1128, align 4
  %9677 = and i32 %9676, 127
  store i32 %9677, ptr %1132, align 4
  %9678 = load i32, ptr %1127, align 4
  %9679 = trunc i32 %9678 to i16
  %9680 = zext i16 %9679 to i32
  %9681 = icmp sle i32 253, %9680
  br i1 %9681, label %9682, label %9768

9682:                                             ; preds = %9675
  %9683 = load i32, ptr %1127, align 4
  %9684 = icmp slt i32 253, %9683
  br i1 %9684, label %9693, label %9685

9685:                                             ; preds = %9682
  %9686 = load i32, ptr %1127, align 4
  %9687 = icmp eq i32 %9686, 253
  br i1 %9687, label %9688, label %9709

9688:                                             ; preds = %9685
  %9689 = load i32, ptr %1128, align 4
  %9690 = load i32, ptr %1131, align 4
  %9691 = add i32 %9689, %9690
  %9692 = icmp slt i32 %9691, 0
  br i1 %9692, label %9693, label %9709

9693:                                             ; preds = %9688, %9682
  store i32 5, ptr %1113, align 4
  %9694 = load i32, ptr %1113, align 4
  %9695 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9696 = or i32 %9695, %9694
  store i32 %9696, ptr @movlite_inline_float_exception_flags, align 4
  %9697 = load i32, ptr %1126, align 4
  store i32 %9697, ptr %1114, align 4
  store i32 255, ptr %1115, align 4
  store i32 0, ptr %1116, align 4
  %9698 = load i32, ptr %1114, align 4
  %9699 = shl i32 %9698, 31
  %9700 = load i32, ptr %1115, align 4
  %9701 = shl i32 %9700, 23
  %9702 = add i32 %9699, %9701
  %9703 = load i32, ptr %1116, align 4
  %9704 = add i32 %9702, %9703
  %9705 = load i32, ptr %1131, align 4
  %9706 = icmp eq i32 %9705, 0
  %9707 = zext i1 %9706 to i32
  %9708 = sub i32 %9704, %9707
  store i32 %9708, ptr %1125, align 4
  br label %roundAndPackFloat32.exit115

9709:                                             ; preds = %9688, %9685
  %9710 = load i32, ptr %1127, align 4
  %9711 = icmp slt i32 %9710, 0
  br i1 %9711, label %9712, label %9767

9712:                                             ; preds = %9709
  %9713 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %9714 = icmp eq i32 %9713, 1
  br i1 %9714, label %9723, label %9715

9715:                                             ; preds = %9712
  %9716 = load i32, ptr %1127, align 4
  %9717 = icmp slt i32 %9716, -1
  br i1 %9717, label %9723, label %9718

9718:                                             ; preds = %9715
  %9719 = load i32, ptr %1128, align 4
  %9720 = load i32, ptr %1131, align 4
  %9721 = add i32 %9719, %9720
  %9722 = icmp ult i32 %9721, -2147483648
  br label %9723

9723:                                             ; preds = %9718, %9715, %9712
  %9724 = phi i1 [ true, %9715 ], [ true, %9712 ], [ %9722, %9718 ]
  %9725 = zext i1 %9724 to i32
  store i32 %9725, ptr %1133, align 4
  %9726 = load i32, ptr %1128, align 4
  %9727 = load i32, ptr %1127, align 4
  %9728 = sub nsw i32 0, %9727
  store i32 %9726, ptr %1117, align 4
  store i32 %9728, ptr %1118, align 4
  store ptr %1128, ptr %1119, align 8
  %9729 = load i32, ptr %1118, align 4
  %9730 = icmp eq i32 %9729, 0
  br i1 %9730, label %9731, label %9733

9731:                                             ; preds = %9723
  %9732 = load i32, ptr %1117, align 4
  store i32 %9732, ptr %1120, align 4
  br label %shift32RightJamming.exit116

9733:                                             ; preds = %9723
  %9734 = load i32, ptr %1118, align 4
  %9735 = icmp slt i32 %9734, 32
  br i1 %9735, label %9736, label %9748

9736:                                             ; preds = %9733
  %9737 = load i32, ptr %1117, align 4
  %9738 = load i32, ptr %1118, align 4
  %9739 = lshr i32 %9737, %9738
  %9740 = load i32, ptr %1117, align 4
  %9741 = load i32, ptr %1118, align 4
  %9742 = sub nsw i32 0, %9741
  %9743 = and i32 %9742, 31
  %9744 = shl i32 %9740, %9743
  %9745 = icmp ne i32 %9744, 0
  %9746 = zext i1 %9745 to i32
  %9747 = or i32 %9739, %9746
  store i32 %9747, ptr %1120, align 4
  br label %9752

9748:                                             ; preds = %9733
  %9749 = load i32, ptr %1117, align 4
  %9750 = icmp ne i32 %9749, 0
  %9751 = zext i1 %9750 to i32
  store i32 %9751, ptr %1120, align 4
  br label %9752

9752:                                             ; preds = %9748, %9736
  br label %shift32RightJamming.exit116

shift32RightJamming.exit116:                      ; preds = %9731, %9752
  %9753 = load i32, ptr %1120, align 4
  %9754 = load ptr, ptr %1119, align 8
  store i32 %9753, ptr %9754, align 4
  store i32 0, ptr %1127, align 4
  %9755 = load i32, ptr %1128, align 4
  %9756 = and i32 %9755, 127
  store i32 %9756, ptr %1132, align 4
  %9757 = load i32, ptr %1133, align 4
  %9758 = icmp ne i32 %9757, 0
  br i1 %9758, label %9759, label %9766

9759:                                             ; preds = %shift32RightJamming.exit116
  %9760 = load i32, ptr %1132, align 4
  %9761 = icmp ne i32 %9760, 0
  br i1 %9761, label %9762, label %9766

9762:                                             ; preds = %9759
  store i32 2, ptr %1121, align 4
  %9763 = load i32, ptr %1121, align 4
  %9764 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9765 = or i32 %9764, %9763
  store i32 %9765, ptr @movlite_inline_float_exception_flags, align 4
  br label %9766

9766:                                             ; preds = %9762, %9759, %shift32RightJamming.exit116
  br label %9767

9767:                                             ; preds = %9766, %9709
  br label %9768

9768:                                             ; preds = %9767, %9675
  %9769 = load i32, ptr %1132, align 4
  %9770 = icmp ne i32 %9769, 0
  br i1 %9770, label %9771, label %9774

9771:                                             ; preds = %9768
  %9772 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9773 = or i32 %9772, 1
  store i32 %9773, ptr @movlite_inline_float_exception_flags, align 4
  br label %9774

9774:                                             ; preds = %9771, %9768
  %9775 = load i32, ptr %1128, align 4
  %9776 = load i32, ptr %1131, align 4
  %9777 = add i32 %9775, %9776
  %9778 = lshr i32 %9777, 7
  store i32 %9778, ptr %1128, align 4
  %9779 = load i32, ptr %1132, align 4
  %9780 = xor i32 %9779, 64
  %9781 = icmp eq i32 %9780, 0
  %9782 = zext i1 %9781 to i32
  %9783 = load i32, ptr %1130, align 4
  %9784 = and i32 %9782, %9783
  %9785 = xor i32 %9784, -1
  %9786 = load i32, ptr %1128, align 4
  %9787 = and i32 %9786, %9785
  store i32 %9787, ptr %1128, align 4
  %9788 = load i32, ptr %1128, align 4
  %9789 = icmp eq i32 %9788, 0
  br i1 %9789, label %9790, label %9791

9790:                                             ; preds = %9774
  store i32 0, ptr %1127, align 4
  br label %9791

9791:                                             ; preds = %9790, %9774
  %9792 = load i32, ptr %1126, align 4
  %9793 = load i32, ptr %1127, align 4
  %9794 = load i32, ptr %1128, align 4
  store i32 %9792, ptr %1122, align 4
  store i32 %9793, ptr %1123, align 4
  store i32 %9794, ptr %1124, align 4
  %9795 = load i32, ptr %1122, align 4
  %9796 = shl i32 %9795, 31
  %9797 = load i32, ptr %1123, align 4
  %9798 = shl i32 %9797, 23
  %9799 = add i32 %9796, %9798
  %9800 = load i32, ptr %1124, align 4
  %9801 = add i32 %9799, %9800
  store i32 %9801, ptr %1125, align 4
  br label %roundAndPackFloat32.exit115

roundAndPackFloat32.exit115:                      ; preds = %9693, %9791
  %9802 = load i32, ptr %1125, align 4
  store i32 %9802, ptr %1134, align 4
  br label %float32_mul.exit114

float32_mul.exit114:                              ; preds = %propagateFloat32NaN.exit122, %9321, %9325, %propagateFloat32NaN.exit119, %9451, %9455, %9470, %9519, %roundAndPackFloat32.exit115
  %9803 = load i32, ptr %1134, align 4
  %9804 = bitcast i32 %9803 to float
  %9805 = load float, ptr %2025, align 4
  %9806 = bitcast float %9804 to i32
  %9807 = bitcast float %9805 to i32
  store i32 %9806, ptr %1237, align 4
  store i32 %9807, ptr %1238, align 4
  %9808 = load i32, ptr %1237, align 4
  store i32 %9808, ptr %1147, align 4
  %9809 = load i32, ptr %1147, align 4
  %9810 = and i32 %9809, 8388607
  store i32 %9810, ptr %1245, align 4
  %9811 = load i32, ptr %1237, align 4
  store i32 %9811, ptr %1148, align 4
  %9812 = load i32, ptr %1148, align 4
  %9813 = lshr i32 %9812, 23
  %9814 = and i32 %9813, 255
  store i32 %9814, ptr %1242, align 4
  %9815 = load i32, ptr %1237, align 4
  store i32 %9815, ptr %1149, align 4
  %9816 = load i32, ptr %1149, align 4
  %9817 = lshr i32 %9816, 31
  store i32 %9817, ptr %1239, align 4
  %9818 = load i32, ptr %1238, align 4
  store i32 %9818, ptr %1150, align 4
  %9819 = load i32, ptr %1150, align 4
  %9820 = and i32 %9819, 8388607
  store i32 %9820, ptr %1246, align 4
  %9821 = load i32, ptr %1238, align 4
  store i32 %9821, ptr %1151, align 4
  %9822 = load i32, ptr %1151, align 4
  %9823 = lshr i32 %9822, 23
  %9824 = and i32 %9823, 255
  store i32 %9824, ptr %1243, align 4
  %9825 = load i32, ptr %1238, align 4
  store i32 %9825, ptr %1152, align 4
  %9826 = load i32, ptr %1152, align 4
  %9827 = lshr i32 %9826, 31
  store i32 %9827, ptr %1240, align 4
  %9828 = load i32, ptr %1239, align 4
  %9829 = load i32, ptr %1240, align 4
  %9830 = xor i32 %9828, %9829
  store i32 %9830, ptr %1241, align 4
  %9831 = load i32, ptr %1242, align 4
  %9832 = icmp eq i32 %9831, 255
  br i1 %9832, label %9833, label %9966

9833:                                             ; preds = %float32_mul.exit114
  %9834 = load i32, ptr %1245, align 4
  %9835 = icmp ne i32 %9834, 0
  br i1 %9835, label %9842, label %9836

9836:                                             ; preds = %9833
  %9837 = load i32, ptr %1243, align 4
  %9838 = icmp eq i32 %9837, 255
  br i1 %9838, label %9839, label %9948

9839:                                             ; preds = %9836
  %9840 = load i32, ptr %1246, align 4
  %9841 = icmp ne i32 %9840, 0
  br i1 %9841, label %9842, label %9948

9842:                                             ; preds = %9839, %9833
  %9843 = load i32, ptr %1237, align 4
  %9844 = load i32, ptr %1238, align 4
  store i32 %9843, ptr %1159, align 4
  store i32 %9844, ptr %1160, align 4
  %9845 = load i32, ptr %1159, align 4
  store i32 %9845, ptr %1153, align 4
  %9846 = load i32, ptr %1153, align 4
  %9847 = shl i32 %9846, 1
  %9848 = icmp ult i32 -16777216, %9847
  %9849 = zext i1 %9848 to i32
  store i32 %9849, ptr %1161, align 4
  %9850 = load i32, ptr %1159, align 4
  store i32 %9850, ptr %1154, align 4
  %9851 = load i32, ptr %1154, align 4
  %9852 = lshr i32 %9851, 22
  %9853 = and i32 %9852, 511
  %9854 = icmp eq i32 %9853, 510
  br i1 %9854, label %9855, label %float32_is_signaling_nan.exit113

9855:                                             ; preds = %9842
  %9856 = load i32, ptr %1154, align 4
  %9857 = and i32 %9856, 4194303
  %9858 = icmp ne i32 %9857, 0
  br label %float32_is_signaling_nan.exit113

float32_is_signaling_nan.exit113:                 ; preds = %9842, %9855
  %9859 = phi i1 [ false, %9842 ], [ %9858, %9855 ]
  %9860 = zext i1 %9859 to i32
  store i32 %9860, ptr %1162, align 4
  %9861 = load i32, ptr %1160, align 4
  store i32 %9861, ptr %1155, align 4
  %9862 = load i32, ptr %1155, align 4
  %9863 = shl i32 %9862, 1
  %9864 = icmp ult i32 -16777216, %9863
  %9865 = zext i1 %9864 to i32
  store i32 %9865, ptr %1163, align 4
  %9866 = load i32, ptr %1160, align 4
  store i32 %9866, ptr %1156, align 4
  %9867 = load i32, ptr %1156, align 4
  %9868 = lshr i32 %9867, 22
  %9869 = and i32 %9868, 511
  %9870 = icmp eq i32 %9869, 510
  br i1 %9870, label %9871, label %float32_is_signaling_nan.exit112

9871:                                             ; preds = %float32_is_signaling_nan.exit113
  %9872 = load i32, ptr %1156, align 4
  %9873 = and i32 %9872, 4194303
  %9874 = icmp ne i32 %9873, 0
  br label %float32_is_signaling_nan.exit112

float32_is_signaling_nan.exit112:                 ; preds = %float32_is_signaling_nan.exit113, %9871
  %9875 = phi i1 [ false, %float32_is_signaling_nan.exit113 ], [ %9874, %9871 ]
  %9876 = zext i1 %9875 to i32
  store i32 %9876, ptr %1164, align 4
  %9877 = load i32, ptr %1159, align 4
  %9878 = or i32 %9877, 4194304
  store i32 %9878, ptr %1159, align 4
  %9879 = load i32, ptr %1160, align 4
  %9880 = or i32 %9879, 4194304
  store i32 %9880, ptr %1160, align 4
  %9881 = load i32, ptr %1162, align 4
  %9882 = load i32, ptr %1164, align 4
  %9883 = or i32 %9881, %9882
  %9884 = icmp ne i32 %9883, 0
  br i1 %9884, label %9885, label %9889

9885:                                             ; preds = %float32_is_signaling_nan.exit112
  store i32 16, ptr %1157, align 4
  %9886 = load i32, ptr %1157, align 4
  %9887 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9888 = or i32 %9887, %9886
  store i32 %9888, ptr @movlite_inline_float_exception_flags, align 4
  br label %9889

9889:                                             ; preds = %9885, %float32_is_signaling_nan.exit112
  %9890 = load i32, ptr %1162, align 4
  %9891 = icmp ne i32 %9890, 0
  br i1 %9891, label %9892, label %9905

9892:                                             ; preds = %9889
  %9893 = load i32, ptr %1164, align 4
  %9894 = icmp ne i32 %9893, 0
  br i1 %9894, label %9895, label %9896

9895:                                             ; preds = %9892
  br label %9919

9896:                                             ; preds = %9892
  %9897 = load i32, ptr %1163, align 4
  %9898 = icmp ne i32 %9897, 0
  br i1 %9898, label %9899, label %9901

9899:                                             ; preds = %9896
  %9900 = load i32, ptr %1160, align 4
  br label %9903

9901:                                             ; preds = %9896
  %9902 = load i32, ptr %1159, align 4
  br label %9903

9903:                                             ; preds = %9901, %9899
  %9904 = phi i32 [ %9900, %9899 ], [ %9902, %9901 ]
  store i32 %9904, ptr %1158, align 4
  br label %propagateFloat32NaN.exit111

9905:                                             ; preds = %9889
  %9906 = load i32, ptr %1161, align 4
  %9907 = icmp ne i32 %9906, 0
  br i1 %9907, label %9908, label %9945

9908:                                             ; preds = %9905
  %9909 = load i32, ptr %1164, align 4
  %9910 = load i32, ptr %1163, align 4
  %9911 = icmp ne i32 %9910, 0
  %9912 = xor i1 %9911, true
  %9913 = zext i1 %9912 to i32
  %9914 = or i32 %9909, %9913
  %9915 = icmp ne i32 %9914, 0
  br i1 %9915, label %9916, label %9918

9916:                                             ; preds = %9908
  %9917 = load i32, ptr %1159, align 4
  store i32 %9917, ptr %1158, align 4
  br label %propagateFloat32NaN.exit111

9918:                                             ; preds = %9908
  br label %9919

9919:                                             ; preds = %9918, %9895
  %9920 = load i32, ptr %1159, align 4
  %9921 = shl i32 %9920, 1
  %9922 = load i32, ptr %1160, align 4
  %9923 = shl i32 %9922, 1
  %9924 = icmp ult i32 %9921, %9923
  br i1 %9924, label %9925, label %9927

9925:                                             ; preds = %9919
  %9926 = load i32, ptr %1160, align 4
  store i32 %9926, ptr %1158, align 4
  br label %propagateFloat32NaN.exit111

9927:                                             ; preds = %9919
  %9928 = load i32, ptr %1160, align 4
  %9929 = shl i32 %9928, 1
  %9930 = load i32, ptr %1159, align 4
  %9931 = shl i32 %9930, 1
  %9932 = icmp ult i32 %9929, %9931
  br i1 %9932, label %9933, label %9935

9933:                                             ; preds = %9927
  %9934 = load i32, ptr %1159, align 4
  store i32 %9934, ptr %1158, align 4
  br label %propagateFloat32NaN.exit111

9935:                                             ; preds = %9927
  %9936 = load i32, ptr %1159, align 4
  %9937 = load i32, ptr %1160, align 4
  %9938 = icmp ult i32 %9936, %9937
  br i1 %9938, label %9939, label %9941

9939:                                             ; preds = %9935
  %9940 = load i32, ptr %1159, align 4
  br label %9943

9941:                                             ; preds = %9935
  %9942 = load i32, ptr %1160, align 4
  br label %9943

9943:                                             ; preds = %9941, %9939
  %9944 = phi i32 [ %9940, %9939 ], [ %9942, %9941 ]
  store i32 %9944, ptr %1158, align 4
  br label %propagateFloat32NaN.exit111

9945:                                             ; preds = %9905
  %9946 = load i32, ptr %1160, align 4
  store i32 %9946, ptr %1158, align 4
  br label %propagateFloat32NaN.exit111

propagateFloat32NaN.exit111:                      ; preds = %9903, %9916, %9925, %9933, %9943, %9945
  %9947 = load i32, ptr %1158, align 4
  store i32 %9947, ptr %1236, align 4
  br label %float32_mul.exit103

9948:                                             ; preds = %9839, %9836
  %9949 = load i32, ptr %1243, align 4
  %9950 = load i32, ptr %1246, align 4
  %9951 = or i32 %9949, %9950
  %9952 = icmp eq i32 %9951, 0
  br i1 %9952, label %9953, label %9957

9953:                                             ; preds = %9948
  store i32 16, ptr %1165, align 4
  %9954 = load i32, ptr %1165, align 4
  %9955 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %9956 = or i32 %9955, %9954
  store i32 %9956, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1236, align 4
  br label %float32_mul.exit103

9957:                                             ; preds = %9948
  %9958 = load i32, ptr %1241, align 4
  store i32 %9958, ptr %1166, align 4
  store i32 255, ptr %1167, align 4
  store i32 0, ptr %1168, align 4
  %9959 = load i32, ptr %1166, align 4
  %9960 = shl i32 %9959, 31
  %9961 = load i32, ptr %1167, align 4
  %9962 = shl i32 %9961, 23
  %9963 = add i32 %9960, %9962
  %9964 = load i32, ptr %1168, align 4
  %9965 = add i32 %9963, %9964
  store i32 %9965, ptr %1236, align 4
  br label %float32_mul.exit103

9966:                                             ; preds = %float32_mul.exit114
  %9967 = load i32, ptr %1243, align 4
  %9968 = icmp eq i32 %9967, 255
  br i1 %9968, label %9969, label %10096

9969:                                             ; preds = %9966
  %9970 = load i32, ptr %1246, align 4
  %9971 = icmp ne i32 %9970, 0
  br i1 %9971, label %9972, label %10078

9972:                                             ; preds = %9969
  %9973 = load i32, ptr %1237, align 4
  %9974 = load i32, ptr %1238, align 4
  store i32 %9973, ptr %1175, align 4
  store i32 %9974, ptr %1176, align 4
  %9975 = load i32, ptr %1175, align 4
  store i32 %9975, ptr %1169, align 4
  %9976 = load i32, ptr %1169, align 4
  %9977 = shl i32 %9976, 1
  %9978 = icmp ult i32 -16777216, %9977
  %9979 = zext i1 %9978 to i32
  store i32 %9979, ptr %1177, align 4
  %9980 = load i32, ptr %1175, align 4
  store i32 %9980, ptr %1170, align 4
  %9981 = load i32, ptr %1170, align 4
  %9982 = lshr i32 %9981, 22
  %9983 = and i32 %9982, 511
  %9984 = icmp eq i32 %9983, 510
  br i1 %9984, label %9985, label %float32_is_signaling_nan.exit110

9985:                                             ; preds = %9972
  %9986 = load i32, ptr %1170, align 4
  %9987 = and i32 %9986, 4194303
  %9988 = icmp ne i32 %9987, 0
  br label %float32_is_signaling_nan.exit110

float32_is_signaling_nan.exit110:                 ; preds = %9972, %9985
  %9989 = phi i1 [ false, %9972 ], [ %9988, %9985 ]
  %9990 = zext i1 %9989 to i32
  store i32 %9990, ptr %1178, align 4
  %9991 = load i32, ptr %1176, align 4
  store i32 %9991, ptr %1171, align 4
  %9992 = load i32, ptr %1171, align 4
  %9993 = shl i32 %9992, 1
  %9994 = icmp ult i32 -16777216, %9993
  %9995 = zext i1 %9994 to i32
  store i32 %9995, ptr %1179, align 4
  %9996 = load i32, ptr %1176, align 4
  store i32 %9996, ptr %1172, align 4
  %9997 = load i32, ptr %1172, align 4
  %9998 = lshr i32 %9997, 22
  %9999 = and i32 %9998, 511
  %10000 = icmp eq i32 %9999, 510
  br i1 %10000, label %10001, label %float32_is_signaling_nan.exit109

10001:                                            ; preds = %float32_is_signaling_nan.exit110
  %10002 = load i32, ptr %1172, align 4
  %10003 = and i32 %10002, 4194303
  %10004 = icmp ne i32 %10003, 0
  br label %float32_is_signaling_nan.exit109

float32_is_signaling_nan.exit109:                 ; preds = %float32_is_signaling_nan.exit110, %10001
  %10005 = phi i1 [ false, %float32_is_signaling_nan.exit110 ], [ %10004, %10001 ]
  %10006 = zext i1 %10005 to i32
  store i32 %10006, ptr %1180, align 4
  %10007 = load i32, ptr %1175, align 4
  %10008 = or i32 %10007, 4194304
  store i32 %10008, ptr %1175, align 4
  %10009 = load i32, ptr %1176, align 4
  %10010 = or i32 %10009, 4194304
  store i32 %10010, ptr %1176, align 4
  %10011 = load i32, ptr %1178, align 4
  %10012 = load i32, ptr %1180, align 4
  %10013 = or i32 %10011, %10012
  %10014 = icmp ne i32 %10013, 0
  br i1 %10014, label %10015, label %10019

10015:                                            ; preds = %float32_is_signaling_nan.exit109
  store i32 16, ptr %1173, align 4
  %10016 = load i32, ptr %1173, align 4
  %10017 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %10018 = or i32 %10017, %10016
  store i32 %10018, ptr @movlite_inline_float_exception_flags, align 4
  br label %10019

10019:                                            ; preds = %10015, %float32_is_signaling_nan.exit109
  %10020 = load i32, ptr %1178, align 4
  %10021 = icmp ne i32 %10020, 0
  br i1 %10021, label %10022, label %10035

10022:                                            ; preds = %10019
  %10023 = load i32, ptr %1180, align 4
  %10024 = icmp ne i32 %10023, 0
  br i1 %10024, label %10025, label %10026

10025:                                            ; preds = %10022
  br label %10049

10026:                                            ; preds = %10022
  %10027 = load i32, ptr %1179, align 4
  %10028 = icmp ne i32 %10027, 0
  br i1 %10028, label %10029, label %10031

10029:                                            ; preds = %10026
  %10030 = load i32, ptr %1176, align 4
  br label %10033

10031:                                            ; preds = %10026
  %10032 = load i32, ptr %1175, align 4
  br label %10033

10033:                                            ; preds = %10031, %10029
  %10034 = phi i32 [ %10030, %10029 ], [ %10032, %10031 ]
  store i32 %10034, ptr %1174, align 4
  br label %propagateFloat32NaN.exit108

10035:                                            ; preds = %10019
  %10036 = load i32, ptr %1177, align 4
  %10037 = icmp ne i32 %10036, 0
  br i1 %10037, label %10038, label %10075

10038:                                            ; preds = %10035
  %10039 = load i32, ptr %1180, align 4
  %10040 = load i32, ptr %1179, align 4
  %10041 = icmp ne i32 %10040, 0
  %10042 = xor i1 %10041, true
  %10043 = zext i1 %10042 to i32
  %10044 = or i32 %10039, %10043
  %10045 = icmp ne i32 %10044, 0
  br i1 %10045, label %10046, label %10048

10046:                                            ; preds = %10038
  %10047 = load i32, ptr %1175, align 4
  store i32 %10047, ptr %1174, align 4
  br label %propagateFloat32NaN.exit108

10048:                                            ; preds = %10038
  br label %10049

10049:                                            ; preds = %10048, %10025
  %10050 = load i32, ptr %1175, align 4
  %10051 = shl i32 %10050, 1
  %10052 = load i32, ptr %1176, align 4
  %10053 = shl i32 %10052, 1
  %10054 = icmp ult i32 %10051, %10053
  br i1 %10054, label %10055, label %10057

10055:                                            ; preds = %10049
  %10056 = load i32, ptr %1176, align 4
  store i32 %10056, ptr %1174, align 4
  br label %propagateFloat32NaN.exit108

10057:                                            ; preds = %10049
  %10058 = load i32, ptr %1176, align 4
  %10059 = shl i32 %10058, 1
  %10060 = load i32, ptr %1175, align 4
  %10061 = shl i32 %10060, 1
  %10062 = icmp ult i32 %10059, %10061
  br i1 %10062, label %10063, label %10065

10063:                                            ; preds = %10057
  %10064 = load i32, ptr %1175, align 4
  store i32 %10064, ptr %1174, align 4
  br label %propagateFloat32NaN.exit108

10065:                                            ; preds = %10057
  %10066 = load i32, ptr %1175, align 4
  %10067 = load i32, ptr %1176, align 4
  %10068 = icmp ult i32 %10066, %10067
  br i1 %10068, label %10069, label %10071

10069:                                            ; preds = %10065
  %10070 = load i32, ptr %1175, align 4
  br label %10073

10071:                                            ; preds = %10065
  %10072 = load i32, ptr %1176, align 4
  br label %10073

10073:                                            ; preds = %10071, %10069
  %10074 = phi i32 [ %10070, %10069 ], [ %10072, %10071 ]
  store i32 %10074, ptr %1174, align 4
  br label %propagateFloat32NaN.exit108

10075:                                            ; preds = %10035
  %10076 = load i32, ptr %1176, align 4
  store i32 %10076, ptr %1174, align 4
  br label %propagateFloat32NaN.exit108

propagateFloat32NaN.exit108:                      ; preds = %10033, %10046, %10055, %10063, %10073, %10075
  %10077 = load i32, ptr %1174, align 4
  store i32 %10077, ptr %1236, align 4
  br label %float32_mul.exit103

10078:                                            ; preds = %9969
  %10079 = load i32, ptr %1242, align 4
  %10080 = load i32, ptr %1245, align 4
  %10081 = or i32 %10079, %10080
  %10082 = icmp eq i32 %10081, 0
  br i1 %10082, label %10083, label %10087

10083:                                            ; preds = %10078
  store i32 16, ptr %1181, align 4
  %10084 = load i32, ptr %1181, align 4
  %10085 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %10086 = or i32 %10085, %10084
  store i32 %10086, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1236, align 4
  br label %float32_mul.exit103

10087:                                            ; preds = %10078
  %10088 = load i32, ptr %1241, align 4
  store i32 %10088, ptr %1182, align 4
  store i32 255, ptr %1183, align 4
  store i32 0, ptr %1184, align 4
  %10089 = load i32, ptr %1182, align 4
  %10090 = shl i32 %10089, 31
  %10091 = load i32, ptr %1183, align 4
  %10092 = shl i32 %10091, 23
  %10093 = add i32 %10090, %10092
  %10094 = load i32, ptr %1184, align 4
  %10095 = add i32 %10093, %10094
  store i32 %10095, ptr %1236, align 4
  br label %float32_mul.exit103

10096:                                            ; preds = %9966
  %10097 = load i32, ptr %1242, align 4
  %10098 = icmp eq i32 %10097, 0
  br i1 %10098, label %10099, label %10145

10099:                                            ; preds = %10096
  %10100 = load i32, ptr %1245, align 4
  %10101 = icmp eq i32 %10100, 0
  br i1 %10101, label %10102, label %10111

10102:                                            ; preds = %10099
  %10103 = load i32, ptr %1241, align 4
  store i32 %10103, ptr %1185, align 4
  store i32 0, ptr %1186, align 4
  store i32 0, ptr %1187, align 4
  %10104 = load i32, ptr %1185, align 4
  %10105 = shl i32 %10104, 31
  %10106 = load i32, ptr %1186, align 4
  %10107 = shl i32 %10106, 23
  %10108 = add i32 %10105, %10107
  %10109 = load i32, ptr %1187, align 4
  %10110 = add i32 %10108, %10109
  store i32 %10110, ptr %1236, align 4
  br label %float32_mul.exit103

10111:                                            ; preds = %10099
  %10112 = load i32, ptr %1245, align 4
  store i32 %10112, ptr %1190, align 4
  store ptr %1242, ptr %1191, align 8
  store ptr %1245, ptr %1192, align 8
  %10113 = load i32, ptr %1190, align 4
  store i32 %10113, ptr %1188, align 4
  store i32 0, ptr %1189, align 4
  %10114 = load i32, ptr %1188, align 4
  %10115 = icmp ult i32 %10114, 65536
  br i1 %10115, label %10116, label %10121

10116:                                            ; preds = %10111
  %10117 = load i32, ptr %1189, align 4
  %10118 = add nsw i32 %10117, 16
  store i32 %10118, ptr %1189, align 4
  %10119 = load i32, ptr %1188, align 4
  %10120 = shl i32 %10119, 16
  store i32 %10120, ptr %1188, align 4
  br label %10121

10121:                                            ; preds = %10116, %10111
  %10122 = load i32, ptr %1188, align 4
  %10123 = icmp ult i32 %10122, 16777216
  br i1 %10123, label %10124, label %countLeadingZeros32.exit107

10124:                                            ; preds = %10121
  %10125 = load i32, ptr %1189, align 4
  %10126 = add nsw i32 %10125, 8
  store i32 %10126, ptr %1189, align 4
  %10127 = load i32, ptr %1188, align 4
  %10128 = shl i32 %10127, 8
  store i32 %10128, ptr %1188, align 4
  br label %countLeadingZeros32.exit107

countLeadingZeros32.exit107:                      ; preds = %10121, %10124
  %10129 = load i32, ptr %1188, align 4
  %10130 = lshr i32 %10129, 24
  %10131 = zext i32 %10130 to i64
  %10132 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %10131
  %10133 = load i32, ptr %10132, align 4
  %10134 = load i32, ptr %1189, align 4
  %10135 = add nsw i32 %10134, %10133
  store i32 %10135, ptr %1189, align 4
  %10136 = load i32, ptr %1189, align 4
  %10137 = sub nsw i32 %10136, 8
  store i32 %10137, ptr %1193, align 4
  %10138 = load i32, ptr %1190, align 4
  %10139 = load i32, ptr %1193, align 4
  %10140 = shl i32 %10138, %10139
  %10141 = load ptr, ptr %1192, align 8
  store i32 %10140, ptr %10141, align 4
  %10142 = load i32, ptr %1193, align 4
  %10143 = sub nsw i32 1, %10142
  %10144 = load ptr, ptr %1191, align 8
  store i32 %10143, ptr %10144, align 4
  br label %10145

10145:                                            ; preds = %countLeadingZeros32.exit107, %10096
  %10146 = load i32, ptr %1243, align 4
  %10147 = icmp eq i32 %10146, 0
  br i1 %10147, label %10148, label %10194

10148:                                            ; preds = %10145
  %10149 = load i32, ptr %1246, align 4
  %10150 = icmp eq i32 %10149, 0
  br i1 %10150, label %10151, label %10160

10151:                                            ; preds = %10148
  %10152 = load i32, ptr %1241, align 4
  store i32 %10152, ptr %1194, align 4
  store i32 0, ptr %1195, align 4
  store i32 0, ptr %1196, align 4
  %10153 = load i32, ptr %1194, align 4
  %10154 = shl i32 %10153, 31
  %10155 = load i32, ptr %1195, align 4
  %10156 = shl i32 %10155, 23
  %10157 = add i32 %10154, %10156
  %10158 = load i32, ptr %1196, align 4
  %10159 = add i32 %10157, %10158
  store i32 %10159, ptr %1236, align 4
  br label %float32_mul.exit103

10160:                                            ; preds = %10148
  %10161 = load i32, ptr %1246, align 4
  store i32 %10161, ptr %1199, align 4
  store ptr %1243, ptr %1200, align 8
  store ptr %1246, ptr %1201, align 8
  %10162 = load i32, ptr %1199, align 4
  store i32 %10162, ptr %1197, align 4
  store i32 0, ptr %1198, align 4
  %10163 = load i32, ptr %1197, align 4
  %10164 = icmp ult i32 %10163, 65536
  br i1 %10164, label %10165, label %10170

10165:                                            ; preds = %10160
  %10166 = load i32, ptr %1198, align 4
  %10167 = add nsw i32 %10166, 16
  store i32 %10167, ptr %1198, align 4
  %10168 = load i32, ptr %1197, align 4
  %10169 = shl i32 %10168, 16
  store i32 %10169, ptr %1197, align 4
  br label %10170

10170:                                            ; preds = %10165, %10160
  %10171 = load i32, ptr %1197, align 4
  %10172 = icmp ult i32 %10171, 16777216
  br i1 %10172, label %10173, label %countLeadingZeros32.exit106

10173:                                            ; preds = %10170
  %10174 = load i32, ptr %1198, align 4
  %10175 = add nsw i32 %10174, 8
  store i32 %10175, ptr %1198, align 4
  %10176 = load i32, ptr %1197, align 4
  %10177 = shl i32 %10176, 8
  store i32 %10177, ptr %1197, align 4
  br label %countLeadingZeros32.exit106

countLeadingZeros32.exit106:                      ; preds = %10170, %10173
  %10178 = load i32, ptr %1197, align 4
  %10179 = lshr i32 %10178, 24
  %10180 = zext i32 %10179 to i64
  %10181 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %10180
  %10182 = load i32, ptr %10181, align 4
  %10183 = load i32, ptr %1198, align 4
  %10184 = add nsw i32 %10183, %10182
  store i32 %10184, ptr %1198, align 4
  %10185 = load i32, ptr %1198, align 4
  %10186 = sub nsw i32 %10185, 8
  store i32 %10186, ptr %1202, align 4
  %10187 = load i32, ptr %1199, align 4
  %10188 = load i32, ptr %1202, align 4
  %10189 = shl i32 %10187, %10188
  %10190 = load ptr, ptr %1201, align 8
  store i32 %10189, ptr %10190, align 4
  %10191 = load i32, ptr %1202, align 4
  %10192 = sub nsw i32 1, %10191
  %10193 = load ptr, ptr %1200, align 8
  store i32 %10192, ptr %10193, align 4
  br label %10194

10194:                                            ; preds = %countLeadingZeros32.exit106, %10145
  %10195 = load i32, ptr %1242, align 4
  %10196 = load i32, ptr %1243, align 4
  %10197 = add nsw i32 %10195, %10196
  %10198 = sub nsw i32 %10197, 127
  store i32 %10198, ptr %1244, align 4
  %10199 = load i32, ptr %1245, align 4
  %10200 = or i32 %10199, 8388608
  %10201 = shl i32 %10200, 7
  store i32 %10201, ptr %1245, align 4
  %10202 = load i32, ptr %1246, align 4
  %10203 = or i32 %10202, 8388608
  %10204 = shl i32 %10203, 8
  store i32 %10204, ptr %1246, align 4
  %10205 = load i32, ptr %1245, align 4
  %10206 = load i32, ptr %1246, align 4
  store i32 %10205, ptr %1203, align 4
  store i32 %10206, ptr %1204, align 4
  store ptr %1247, ptr %1205, align 8
  store ptr %1248, ptr %1206, align 8
  %10207 = load i32, ptr %1203, align 4
  %10208 = trunc i32 %10207 to i16
  store i16 %10208, ptr %1208, align 2
  %10209 = load i32, ptr %1203, align 4
  %10210 = lshr i32 %10209, 16
  %10211 = trunc i32 %10210 to i16
  store i16 %10211, ptr %1207, align 2
  %10212 = load i32, ptr %1204, align 4
  %10213 = trunc i32 %10212 to i16
  store i16 %10213, ptr %1210, align 2
  %10214 = load i32, ptr %1204, align 4
  %10215 = lshr i32 %10214, 16
  %10216 = trunc i32 %10215 to i16
  store i16 %10216, ptr %1209, align 2
  %10217 = load i16, ptr %1208, align 2
  %10218 = zext i16 %10217 to i32
  %10219 = load i16, ptr %1210, align 2
  %10220 = zext i16 %10219 to i32
  %10221 = mul i32 %10218, %10220
  store i32 %10221, ptr %1214, align 4
  %10222 = load i16, ptr %1208, align 2
  %10223 = zext i16 %10222 to i32
  %10224 = load i16, ptr %1209, align 2
  %10225 = zext i16 %10224 to i32
  %10226 = mul i32 %10223, %10225
  store i32 %10226, ptr %1212, align 4
  %10227 = load i16, ptr %1207, align 2
  %10228 = zext i16 %10227 to i32
  %10229 = load i16, ptr %1210, align 2
  %10230 = zext i16 %10229 to i32
  %10231 = mul i32 %10228, %10230
  store i32 %10231, ptr %1213, align 4
  %10232 = load i16, ptr %1207, align 2
  %10233 = zext i16 %10232 to i32
  %10234 = load i16, ptr %1209, align 2
  %10235 = zext i16 %10234 to i32
  %10236 = mul i32 %10233, %10235
  store i32 %10236, ptr %1211, align 4
  %10237 = load i32, ptr %1213, align 4
  %10238 = load i32, ptr %1212, align 4
  %10239 = add i32 %10238, %10237
  store i32 %10239, ptr %1212, align 4
  %10240 = load i32, ptr %1212, align 4
  %10241 = load i32, ptr %1213, align 4
  %10242 = icmp ult i32 %10240, %10241
  %10243 = zext i1 %10242 to i32
  %10244 = shl i32 %10243, 16
  %10245 = load i32, ptr %1212, align 4
  %10246 = lshr i32 %10245, 16
  %10247 = add i32 %10244, %10246
  %10248 = load i32, ptr %1211, align 4
  %10249 = add i32 %10248, %10247
  store i32 %10249, ptr %1211, align 4
  %10250 = load i32, ptr %1212, align 4
  %10251 = shl i32 %10250, 16
  store i32 %10251, ptr %1212, align 4
  %10252 = load i32, ptr %1212, align 4
  %10253 = load i32, ptr %1214, align 4
  %10254 = add i32 %10253, %10252
  store i32 %10254, ptr %1214, align 4
  %10255 = load i32, ptr %1214, align 4
  %10256 = load i32, ptr %1212, align 4
  %10257 = icmp ult i32 %10255, %10256
  %10258 = zext i1 %10257 to i32
  %10259 = load i32, ptr %1211, align 4
  %10260 = add i32 %10259, %10258
  store i32 %10260, ptr %1211, align 4
  %10261 = load i32, ptr %1214, align 4
  %10262 = load ptr, ptr %1206, align 8
  store i32 %10261, ptr %10262, align 4
  %10263 = load i32, ptr %1211, align 4
  %10264 = load ptr, ptr %1205, align 8
  store i32 %10263, ptr %10264, align 4
  %10265 = load i32, ptr %1248, align 4
  %10266 = icmp ne i32 %10265, 0
  %10267 = zext i1 %10266 to i32
  %10268 = load i32, ptr %1247, align 4
  %10269 = or i32 %10268, %10267
  store i32 %10269, ptr %1247, align 4
  %10270 = load i32, ptr %1247, align 4
  %10271 = shl i32 %10270, 1
  %10272 = icmp sle i32 0, %10271
  br i1 %10272, label %10273, label %10278

10273:                                            ; preds = %10194
  %10274 = load i32, ptr %1247, align 4
  %10275 = shl i32 %10274, 1
  store i32 %10275, ptr %1247, align 4
  %10276 = load i32, ptr %1244, align 4
  %10277 = add nsw i32 %10276, -1
  store i32 %10277, ptr %1244, align 4
  br label %10278

10278:                                            ; preds = %10273, %10194
  %10279 = load i32, ptr %1241, align 4
  %10280 = load i32, ptr %1244, align 4
  %10281 = load i32, ptr %1247, align 4
  store i32 %10279, ptr %1228, align 4
  store i32 %10280, ptr %1229, align 4
  store i32 %10281, ptr %1230, align 4
  %10282 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %10282, ptr %1231, align 4
  %10283 = load i32, ptr %1231, align 4
  %10284 = icmp eq i32 %10283, 0
  %10285 = zext i1 %10284 to i32
  store i32 %10285, ptr %1232, align 4
  store i32 64, ptr %1233, align 4
  %10286 = load i32, ptr %1232, align 4
  %10287 = icmp ne i32 %10286, 0
  br i1 %10287, label %10307, label %10288

10288:                                            ; preds = %10278
  %10289 = load i32, ptr %1231, align 4
  %10290 = icmp eq i32 %10289, 1
  br i1 %10290, label %10291, label %10292

10291:                                            ; preds = %10288
  store i32 0, ptr %1233, align 4
  br label %10306

10292:                                            ; preds = %10288
  store i32 127, ptr %1233, align 4
  %10293 = load i32, ptr %1228, align 4
  %10294 = icmp ne i32 %10293, 0
  br i1 %10294, label %10295, label %10300

10295:                                            ; preds = %10292
  %10296 = load i32, ptr %1231, align 4
  %10297 = icmp eq i32 %10296, 3
  br i1 %10297, label %10298, label %10299

10298:                                            ; preds = %10295
  store i32 0, ptr %1233, align 4
  br label %10299

10299:                                            ; preds = %10298, %10295
  br label %10305

10300:                                            ; preds = %10292
  %10301 = load i32, ptr %1231, align 4
  %10302 = icmp eq i32 %10301, 2
  br i1 %10302, label %10303, label %10304

10303:                                            ; preds = %10300
  store i32 0, ptr %1233, align 4
  br label %10304

10304:                                            ; preds = %10303, %10300
  br label %10305

10305:                                            ; preds = %10304, %10299
  br label %10306

10306:                                            ; preds = %10305, %10291
  br label %10307

10307:                                            ; preds = %10306, %10278
  %10308 = load i32, ptr %1230, align 4
  %10309 = and i32 %10308, 127
  store i32 %10309, ptr %1234, align 4
  %10310 = load i32, ptr %1229, align 4
  %10311 = trunc i32 %10310 to i16
  %10312 = zext i16 %10311 to i32
  %10313 = icmp sle i32 253, %10312
  br i1 %10313, label %10314, label %10400

10314:                                            ; preds = %10307
  %10315 = load i32, ptr %1229, align 4
  %10316 = icmp slt i32 253, %10315
  br i1 %10316, label %10325, label %10317

10317:                                            ; preds = %10314
  %10318 = load i32, ptr %1229, align 4
  %10319 = icmp eq i32 %10318, 253
  br i1 %10319, label %10320, label %10341

10320:                                            ; preds = %10317
  %10321 = load i32, ptr %1230, align 4
  %10322 = load i32, ptr %1233, align 4
  %10323 = add i32 %10321, %10322
  %10324 = icmp slt i32 %10323, 0
  br i1 %10324, label %10325, label %10341

10325:                                            ; preds = %10320, %10314
  store i32 5, ptr %1215, align 4
  %10326 = load i32, ptr %1215, align 4
  %10327 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %10328 = or i32 %10327, %10326
  store i32 %10328, ptr @movlite_inline_float_exception_flags, align 4
  %10329 = load i32, ptr %1228, align 4
  store i32 %10329, ptr %1216, align 4
  store i32 255, ptr %1217, align 4
  store i32 0, ptr %1218, align 4
  %10330 = load i32, ptr %1216, align 4
  %10331 = shl i32 %10330, 31
  %10332 = load i32, ptr %1217, align 4
  %10333 = shl i32 %10332, 23
  %10334 = add i32 %10331, %10333
  %10335 = load i32, ptr %1218, align 4
  %10336 = add i32 %10334, %10335
  %10337 = load i32, ptr %1233, align 4
  %10338 = icmp eq i32 %10337, 0
  %10339 = zext i1 %10338 to i32
  %10340 = sub i32 %10336, %10339
  store i32 %10340, ptr %1227, align 4
  br label %roundAndPackFloat32.exit104

10341:                                            ; preds = %10320, %10317
  %10342 = load i32, ptr %1229, align 4
  %10343 = icmp slt i32 %10342, 0
  br i1 %10343, label %10344, label %10399

10344:                                            ; preds = %10341
  %10345 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %10346 = icmp eq i32 %10345, 1
  br i1 %10346, label %10355, label %10347

10347:                                            ; preds = %10344
  %10348 = load i32, ptr %1229, align 4
  %10349 = icmp slt i32 %10348, -1
  br i1 %10349, label %10355, label %10350

10350:                                            ; preds = %10347
  %10351 = load i32, ptr %1230, align 4
  %10352 = load i32, ptr %1233, align 4
  %10353 = add i32 %10351, %10352
  %10354 = icmp ult i32 %10353, -2147483648
  br label %10355

10355:                                            ; preds = %10350, %10347, %10344
  %10356 = phi i1 [ true, %10347 ], [ true, %10344 ], [ %10354, %10350 ]
  %10357 = zext i1 %10356 to i32
  store i32 %10357, ptr %1235, align 4
  %10358 = load i32, ptr %1230, align 4
  %10359 = load i32, ptr %1229, align 4
  %10360 = sub nsw i32 0, %10359
  store i32 %10358, ptr %1219, align 4
  store i32 %10360, ptr %1220, align 4
  store ptr %1230, ptr %1221, align 8
  %10361 = load i32, ptr %1220, align 4
  %10362 = icmp eq i32 %10361, 0
  br i1 %10362, label %10363, label %10365

10363:                                            ; preds = %10355
  %10364 = load i32, ptr %1219, align 4
  store i32 %10364, ptr %1222, align 4
  br label %shift32RightJamming.exit105

10365:                                            ; preds = %10355
  %10366 = load i32, ptr %1220, align 4
  %10367 = icmp slt i32 %10366, 32
  br i1 %10367, label %10368, label %10380

10368:                                            ; preds = %10365
  %10369 = load i32, ptr %1219, align 4
  %10370 = load i32, ptr %1220, align 4
  %10371 = lshr i32 %10369, %10370
  %10372 = load i32, ptr %1219, align 4
  %10373 = load i32, ptr %1220, align 4
  %10374 = sub nsw i32 0, %10373
  %10375 = and i32 %10374, 31
  %10376 = shl i32 %10372, %10375
  %10377 = icmp ne i32 %10376, 0
  %10378 = zext i1 %10377 to i32
  %10379 = or i32 %10371, %10378
  store i32 %10379, ptr %1222, align 4
  br label %10384

10380:                                            ; preds = %10365
  %10381 = load i32, ptr %1219, align 4
  %10382 = icmp ne i32 %10381, 0
  %10383 = zext i1 %10382 to i32
  store i32 %10383, ptr %1222, align 4
  br label %10384

10384:                                            ; preds = %10380, %10368
  br label %shift32RightJamming.exit105

shift32RightJamming.exit105:                      ; preds = %10363, %10384
  %10385 = load i32, ptr %1222, align 4
  %10386 = load ptr, ptr %1221, align 8
  store i32 %10385, ptr %10386, align 4
  store i32 0, ptr %1229, align 4
  %10387 = load i32, ptr %1230, align 4
  %10388 = and i32 %10387, 127
  store i32 %10388, ptr %1234, align 4
  %10389 = load i32, ptr %1235, align 4
  %10390 = icmp ne i32 %10389, 0
  br i1 %10390, label %10391, label %10398

10391:                                            ; preds = %shift32RightJamming.exit105
  %10392 = load i32, ptr %1234, align 4
  %10393 = icmp ne i32 %10392, 0
  br i1 %10393, label %10394, label %10398

10394:                                            ; preds = %10391
  store i32 2, ptr %1223, align 4
  %10395 = load i32, ptr %1223, align 4
  %10396 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %10397 = or i32 %10396, %10395
  store i32 %10397, ptr @movlite_inline_float_exception_flags, align 4
  br label %10398

10398:                                            ; preds = %10394, %10391, %shift32RightJamming.exit105
  br label %10399

10399:                                            ; preds = %10398, %10341
  br label %10400

10400:                                            ; preds = %10399, %10307
  %10401 = load i32, ptr %1234, align 4
  %10402 = icmp ne i32 %10401, 0
  br i1 %10402, label %10403, label %10406

10403:                                            ; preds = %10400
  %10404 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %10405 = or i32 %10404, 1
  store i32 %10405, ptr @movlite_inline_float_exception_flags, align 4
  br label %10406

10406:                                            ; preds = %10403, %10400
  %10407 = load i32, ptr %1230, align 4
  %10408 = load i32, ptr %1233, align 4
  %10409 = add i32 %10407, %10408
  %10410 = lshr i32 %10409, 7
  store i32 %10410, ptr %1230, align 4
  %10411 = load i32, ptr %1234, align 4
  %10412 = xor i32 %10411, 64
  %10413 = icmp eq i32 %10412, 0
  %10414 = zext i1 %10413 to i32
  %10415 = load i32, ptr %1232, align 4
  %10416 = and i32 %10414, %10415
  %10417 = xor i32 %10416, -1
  %10418 = load i32, ptr %1230, align 4
  %10419 = and i32 %10418, %10417
  store i32 %10419, ptr %1230, align 4
  %10420 = load i32, ptr %1230, align 4
  %10421 = icmp eq i32 %10420, 0
  br i1 %10421, label %10422, label %10423

10422:                                            ; preds = %10406
  store i32 0, ptr %1229, align 4
  br label %10423

10423:                                            ; preds = %10422, %10406
  %10424 = load i32, ptr %1228, align 4
  %10425 = load i32, ptr %1229, align 4
  %10426 = load i32, ptr %1230, align 4
  store i32 %10424, ptr %1224, align 4
  store i32 %10425, ptr %1225, align 4
  store i32 %10426, ptr %1226, align 4
  %10427 = load i32, ptr %1224, align 4
  %10428 = shl i32 %10427, 31
  %10429 = load i32, ptr %1225, align 4
  %10430 = shl i32 %10429, 23
  %10431 = add i32 %10428, %10430
  %10432 = load i32, ptr %1226, align 4
  %10433 = add i32 %10431, %10432
  store i32 %10433, ptr %1227, align 4
  br label %roundAndPackFloat32.exit104

roundAndPackFloat32.exit104:                      ; preds = %10325, %10423
  %10434 = load i32, ptr %1227, align 4
  store i32 %10434, ptr %1236, align 4
  br label %float32_mul.exit103

float32_mul.exit103:                              ; preds = %propagateFloat32NaN.exit111, %9953, %9957, %propagateFloat32NaN.exit108, %10083, %10087, %10102, %10151, %roundAndPackFloat32.exit104
  %10435 = load i32, ptr %1236, align 4
  %10436 = bitcast i32 %10435 to float
  %10437 = load float, ptr %2017, align 4
  %10438 = bitcast float %10436 to i32
  %10439 = bitcast float %10437 to i32
  store i32 %10438, ptr %1431, align 4
  store i32 %10439, ptr %1432, align 4
  %10440 = load i32, ptr %1431, align 4
  store i32 %10440, ptr %1249, align 4
  %10441 = load i32, ptr %1249, align 4
  %10442 = lshr i32 %10441, 31
  store i32 %10442, ptr %1433, align 4
  %10443 = load i32, ptr %1432, align 4
  store i32 %10443, ptr %1250, align 4
  %10444 = load i32, ptr %1250, align 4
  %10445 = lshr i32 %10444, 31
  store i32 %10445, ptr %1434, align 4
  %10446 = load i32, ptr %1433, align 4
  %10447 = load i32, ptr %1434, align 4
  %10448 = icmp eq i32 %10446, %10447
  br i1 %10448, label %10449, label %11107

10449:                                            ; preds = %float32_mul.exit103
  %10450 = load i32, ptr %1431, align 4
  %10451 = load i32, ptr %1432, align 4
  %10452 = load i32, ptr %1433, align 4
  store i32 %10450, ptr %1327, align 4
  store i32 %10451, ptr %1328, align 4
  store i32 %10452, ptr %1329, align 4
  %10453 = load i32, ptr %1327, align 4
  store i32 %10453, ptr %1251, align 4
  %10454 = load i32, ptr %1251, align 4
  %10455 = and i32 %10454, 8388607
  store i32 %10455, ptr %1333, align 4
  %10456 = load i32, ptr %1327, align 4
  store i32 %10456, ptr %1252, align 4
  %10457 = load i32, ptr %1252, align 4
  %10458 = lshr i32 %10457, 23
  %10459 = and i32 %10458, 255
  store i32 %10459, ptr %1330, align 4
  %10460 = load i32, ptr %1328, align 4
  store i32 %10460, ptr %1253, align 4
  %10461 = load i32, ptr %1253, align 4
  %10462 = and i32 %10461, 8388607
  store i32 %10462, ptr %1334, align 4
  %10463 = load i32, ptr %1328, align 4
  store i32 %10463, ptr %1254, align 4
  %10464 = load i32, ptr %1254, align 4
  %10465 = lshr i32 %10464, 23
  %10466 = and i32 %10465, 255
  store i32 %10466, ptr %1331, align 4
  %10467 = load i32, ptr %1330, align 4
  %10468 = load i32, ptr %1331, align 4
  %10469 = sub nsw i32 %10467, %10468
  store i32 %10469, ptr %1336, align 4
  %10470 = load i32, ptr %1333, align 4
  %10471 = shl i32 %10470, 6
  store i32 %10471, ptr %1333, align 4
  %10472 = load i32, ptr %1334, align 4
  %10473 = shl i32 %10472, 6
  store i32 %10473, ptr %1334, align 4
  %10474 = load i32, ptr %1336, align 4
  %10475 = icmp slt i32 0, %10474
  br i1 %10475, label %10476, label %10629

10476:                                            ; preds = %10449
  %10477 = load i32, ptr %1330, align 4
  %10478 = icmp eq i32 %10477, 255
  br i1 %10478, label %10479, label %10590

10479:                                            ; preds = %10476
  %10480 = load i32, ptr %1333, align 4
  %10481 = icmp ne i32 %10480, 0
  br i1 %10481, label %10482, label %10588

10482:                                            ; preds = %10479
  %10483 = load i32, ptr %1327, align 4
  %10484 = load i32, ptr %1328, align 4
  store i32 %10483, ptr %1261, align 4
  store i32 %10484, ptr %1262, align 4
  %10485 = load i32, ptr %1261, align 4
  store i32 %10485, ptr %1255, align 4
  %10486 = load i32, ptr %1255, align 4
  %10487 = shl i32 %10486, 1
  %10488 = icmp ult i32 -16777216, %10487
  %10489 = zext i1 %10488 to i32
  store i32 %10489, ptr %1263, align 4
  %10490 = load i32, ptr %1261, align 4
  store i32 %10490, ptr %1256, align 4
  %10491 = load i32, ptr %1256, align 4
  %10492 = lshr i32 %10491, 22
  %10493 = and i32 %10492, 511
  %10494 = icmp eq i32 %10493, 510
  br i1 %10494, label %10495, label %float32_is_signaling_nan.exit102

10495:                                            ; preds = %10482
  %10496 = load i32, ptr %1256, align 4
  %10497 = and i32 %10496, 4194303
  %10498 = icmp ne i32 %10497, 0
  br label %float32_is_signaling_nan.exit102

float32_is_signaling_nan.exit102:                 ; preds = %10482, %10495
  %10499 = phi i1 [ false, %10482 ], [ %10498, %10495 ]
  %10500 = zext i1 %10499 to i32
  store i32 %10500, ptr %1264, align 4
  %10501 = load i32, ptr %1262, align 4
  store i32 %10501, ptr %1257, align 4
  %10502 = load i32, ptr %1257, align 4
  %10503 = shl i32 %10502, 1
  %10504 = icmp ult i32 -16777216, %10503
  %10505 = zext i1 %10504 to i32
  store i32 %10505, ptr %1265, align 4
  %10506 = load i32, ptr %1262, align 4
  store i32 %10506, ptr %1258, align 4
  %10507 = load i32, ptr %1258, align 4
  %10508 = lshr i32 %10507, 22
  %10509 = and i32 %10508, 511
  %10510 = icmp eq i32 %10509, 510
  br i1 %10510, label %10511, label %float32_is_signaling_nan.exit101

10511:                                            ; preds = %float32_is_signaling_nan.exit102
  %10512 = load i32, ptr %1258, align 4
  %10513 = and i32 %10512, 4194303
  %10514 = icmp ne i32 %10513, 0
  br label %float32_is_signaling_nan.exit101

float32_is_signaling_nan.exit101:                 ; preds = %float32_is_signaling_nan.exit102, %10511
  %10515 = phi i1 [ false, %float32_is_signaling_nan.exit102 ], [ %10514, %10511 ]
  %10516 = zext i1 %10515 to i32
  store i32 %10516, ptr %1266, align 4
  %10517 = load i32, ptr %1261, align 4
  %10518 = or i32 %10517, 4194304
  store i32 %10518, ptr %1261, align 4
  %10519 = load i32, ptr %1262, align 4
  %10520 = or i32 %10519, 4194304
  store i32 %10520, ptr %1262, align 4
  %10521 = load i32, ptr %1264, align 4
  %10522 = load i32, ptr %1266, align 4
  %10523 = or i32 %10521, %10522
  %10524 = icmp ne i32 %10523, 0
  br i1 %10524, label %10525, label %10529

10525:                                            ; preds = %float32_is_signaling_nan.exit101
  store i32 16, ptr %1259, align 4
  %10526 = load i32, ptr %1259, align 4
  %10527 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %10528 = or i32 %10527, %10526
  store i32 %10528, ptr @movlite_inline_float_exception_flags, align 4
  br label %10529

10529:                                            ; preds = %10525, %float32_is_signaling_nan.exit101
  %10530 = load i32, ptr %1264, align 4
  %10531 = icmp ne i32 %10530, 0
  br i1 %10531, label %10532, label %10545

10532:                                            ; preds = %10529
  %10533 = load i32, ptr %1266, align 4
  %10534 = icmp ne i32 %10533, 0
  br i1 %10534, label %10535, label %10536

10535:                                            ; preds = %10532
  br label %10559

10536:                                            ; preds = %10532
  %10537 = load i32, ptr %1265, align 4
  %10538 = icmp ne i32 %10537, 0
  br i1 %10538, label %10539, label %10541

10539:                                            ; preds = %10536
  %10540 = load i32, ptr %1262, align 4
  br label %10543

10541:                                            ; preds = %10536
  %10542 = load i32, ptr %1261, align 4
  br label %10543

10543:                                            ; preds = %10541, %10539
  %10544 = phi i32 [ %10540, %10539 ], [ %10542, %10541 ]
  store i32 %10544, ptr %1260, align 4
  br label %propagateFloat32NaN.exit100

10545:                                            ; preds = %10529
  %10546 = load i32, ptr %1263, align 4
  %10547 = icmp ne i32 %10546, 0
  br i1 %10547, label %10548, label %10585

10548:                                            ; preds = %10545
  %10549 = load i32, ptr %1266, align 4
  %10550 = load i32, ptr %1265, align 4
  %10551 = icmp ne i32 %10550, 0
  %10552 = xor i1 %10551, true
  %10553 = zext i1 %10552 to i32
  %10554 = or i32 %10549, %10553
  %10555 = icmp ne i32 %10554, 0
  br i1 %10555, label %10556, label %10558

10556:                                            ; preds = %10548
  %10557 = load i32, ptr %1261, align 4
  store i32 %10557, ptr %1260, align 4
  br label %propagateFloat32NaN.exit100

10558:                                            ; preds = %10548
  br label %10559

10559:                                            ; preds = %10558, %10535
  %10560 = load i32, ptr %1261, align 4
  %10561 = shl i32 %10560, 1
  %10562 = load i32, ptr %1262, align 4
  %10563 = shl i32 %10562, 1
  %10564 = icmp ult i32 %10561, %10563
  br i1 %10564, label %10565, label %10567

10565:                                            ; preds = %10559
  %10566 = load i32, ptr %1262, align 4
  store i32 %10566, ptr %1260, align 4
  br label %propagateFloat32NaN.exit100

10567:                                            ; preds = %10559
  %10568 = load i32, ptr %1262, align 4
  %10569 = shl i32 %10568, 1
  %10570 = load i32, ptr %1261, align 4
  %10571 = shl i32 %10570, 1
  %10572 = icmp ult i32 %10569, %10571
  br i1 %10572, label %10573, label %10575

10573:                                            ; preds = %10567
  %10574 = load i32, ptr %1261, align 4
  store i32 %10574, ptr %1260, align 4
  br label %propagateFloat32NaN.exit100

10575:                                            ; preds = %10567
  %10576 = load i32, ptr %1261, align 4
  %10577 = load i32, ptr %1262, align 4
  %10578 = icmp ult i32 %10576, %10577
  br i1 %10578, label %10579, label %10581

10579:                                            ; preds = %10575
  %10580 = load i32, ptr %1261, align 4
  br label %10583

10581:                                            ; preds = %10575
  %10582 = load i32, ptr %1262, align 4
  br label %10583

10583:                                            ; preds = %10581, %10579
  %10584 = phi i32 [ %10580, %10579 ], [ %10582, %10581 ]
  store i32 %10584, ptr %1260, align 4
  br label %propagateFloat32NaN.exit100

10585:                                            ; preds = %10545
  %10586 = load i32, ptr %1262, align 4
  store i32 %10586, ptr %1260, align 4
  br label %propagateFloat32NaN.exit100

propagateFloat32NaN.exit100:                      ; preds = %10543, %10556, %10565, %10573, %10583, %10585
  %10587 = load i32, ptr %1260, align 4
  store i32 %10587, ptr %1326, align 4
  br label %addFloat32Sigs.exit89

10588:                                            ; preds = %10479
  %10589 = load i32, ptr %1327, align 4
  store i32 %10589, ptr %1326, align 4
  br label %addFloat32Sigs.exit89

10590:                                            ; preds = %10476
  %10591 = load i32, ptr %1331, align 4
  %10592 = icmp eq i32 %10591, 0
  br i1 %10592, label %10593, label %10596

10593:                                            ; preds = %10590
  %10594 = load i32, ptr %1336, align 4
  %10595 = add nsw i32 %10594, -1
  store i32 %10595, ptr %1336, align 4
  br label %10599

10596:                                            ; preds = %10590
  %10597 = load i32, ptr %1334, align 4
  %10598 = or i32 %10597, 536870912
  store i32 %10598, ptr %1334, align 4
  br label %10599

10599:                                            ; preds = %10596, %10593
  %10600 = load i32, ptr %1334, align 4
  %10601 = load i32, ptr %1336, align 4
  store i32 %10600, ptr %1267, align 4
  store i32 %10601, ptr %1268, align 4
  store ptr %1334, ptr %1269, align 8
  %10602 = load i32, ptr %1268, align 4
  %10603 = icmp eq i32 %10602, 0
  br i1 %10603, label %10604, label %10606

10604:                                            ; preds = %10599
  %10605 = load i32, ptr %1267, align 4
  store i32 %10605, ptr %1270, align 4
  br label %shift32RightJamming.exit99

10606:                                            ; preds = %10599
  %10607 = load i32, ptr %1268, align 4
  %10608 = icmp slt i32 %10607, 32
  br i1 %10608, label %10609, label %10621

10609:                                            ; preds = %10606
  %10610 = load i32, ptr %1267, align 4
  %10611 = load i32, ptr %1268, align 4
  %10612 = lshr i32 %10610, %10611
  %10613 = load i32, ptr %1267, align 4
  %10614 = load i32, ptr %1268, align 4
  %10615 = sub nsw i32 0, %10614
  %10616 = and i32 %10615, 31
  %10617 = shl i32 %10613, %10616
  %10618 = icmp ne i32 %10617, 0
  %10619 = zext i1 %10618 to i32
  %10620 = or i32 %10612, %10619
  store i32 %10620, ptr %1270, align 4
  br label %10625

10621:                                            ; preds = %10606
  %10622 = load i32, ptr %1267, align 4
  %10623 = icmp ne i32 %10622, 0
  %10624 = zext i1 %10623 to i32
  store i32 %10624, ptr %1270, align 4
  br label %10625

10625:                                            ; preds = %10621, %10609
  br label %shift32RightJamming.exit99

shift32RightJamming.exit99:                       ; preds = %10604, %10625
  %10626 = load i32, ptr %1270, align 4
  %10627 = load ptr, ptr %1269, align 8
  store i32 %10626, ptr %10627, align 4
  %10628 = load i32, ptr %1330, align 4
  store i32 %10628, ptr %1332, align 4
  br label %10931

10629:                                            ; preds = %10449
  %10630 = load i32, ptr %1336, align 4
  %10631 = icmp slt i32 %10630, 0
  br i1 %10631, label %10632, label %10793

10632:                                            ; preds = %10629
  %10633 = load i32, ptr %1331, align 4
  %10634 = icmp eq i32 %10633, 255
  br i1 %10634, label %10635, label %10753

10635:                                            ; preds = %10632
  %10636 = load i32, ptr %1334, align 4
  %10637 = icmp ne i32 %10636, 0
  br i1 %10637, label %10638, label %10744

10638:                                            ; preds = %10635
  %10639 = load i32, ptr %1327, align 4
  %10640 = load i32, ptr %1328, align 4
  store i32 %10639, ptr %1277, align 4
  store i32 %10640, ptr %1278, align 4
  %10641 = load i32, ptr %1277, align 4
  store i32 %10641, ptr %1271, align 4
  %10642 = load i32, ptr %1271, align 4
  %10643 = shl i32 %10642, 1
  %10644 = icmp ult i32 -16777216, %10643
  %10645 = zext i1 %10644 to i32
  store i32 %10645, ptr %1279, align 4
  %10646 = load i32, ptr %1277, align 4
  store i32 %10646, ptr %1272, align 4
  %10647 = load i32, ptr %1272, align 4
  %10648 = lshr i32 %10647, 22
  %10649 = and i32 %10648, 511
  %10650 = icmp eq i32 %10649, 510
  br i1 %10650, label %10651, label %float32_is_signaling_nan.exit98

10651:                                            ; preds = %10638
  %10652 = load i32, ptr %1272, align 4
  %10653 = and i32 %10652, 4194303
  %10654 = icmp ne i32 %10653, 0
  br label %float32_is_signaling_nan.exit98

float32_is_signaling_nan.exit98:                  ; preds = %10638, %10651
  %10655 = phi i1 [ false, %10638 ], [ %10654, %10651 ]
  %10656 = zext i1 %10655 to i32
  store i32 %10656, ptr %1280, align 4
  %10657 = load i32, ptr %1278, align 4
  store i32 %10657, ptr %1273, align 4
  %10658 = load i32, ptr %1273, align 4
  %10659 = shl i32 %10658, 1
  %10660 = icmp ult i32 -16777216, %10659
  %10661 = zext i1 %10660 to i32
  store i32 %10661, ptr %1281, align 4
  %10662 = load i32, ptr %1278, align 4
  store i32 %10662, ptr %1274, align 4
  %10663 = load i32, ptr %1274, align 4
  %10664 = lshr i32 %10663, 22
  %10665 = and i32 %10664, 511
  %10666 = icmp eq i32 %10665, 510
  br i1 %10666, label %10667, label %float32_is_signaling_nan.exit97

10667:                                            ; preds = %float32_is_signaling_nan.exit98
  %10668 = load i32, ptr %1274, align 4
  %10669 = and i32 %10668, 4194303
  %10670 = icmp ne i32 %10669, 0
  br label %float32_is_signaling_nan.exit97

float32_is_signaling_nan.exit97:                  ; preds = %float32_is_signaling_nan.exit98, %10667
  %10671 = phi i1 [ false, %float32_is_signaling_nan.exit98 ], [ %10670, %10667 ]
  %10672 = zext i1 %10671 to i32
  store i32 %10672, ptr %1282, align 4
  %10673 = load i32, ptr %1277, align 4
  %10674 = or i32 %10673, 4194304
  store i32 %10674, ptr %1277, align 4
  %10675 = load i32, ptr %1278, align 4
  %10676 = or i32 %10675, 4194304
  store i32 %10676, ptr %1278, align 4
  %10677 = load i32, ptr %1280, align 4
  %10678 = load i32, ptr %1282, align 4
  %10679 = or i32 %10677, %10678
  %10680 = icmp ne i32 %10679, 0
  br i1 %10680, label %10681, label %10685

10681:                                            ; preds = %float32_is_signaling_nan.exit97
  store i32 16, ptr %1275, align 4
  %10682 = load i32, ptr %1275, align 4
  %10683 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %10684 = or i32 %10683, %10682
  store i32 %10684, ptr @movlite_inline_float_exception_flags, align 4
  br label %10685

10685:                                            ; preds = %10681, %float32_is_signaling_nan.exit97
  %10686 = load i32, ptr %1280, align 4
  %10687 = icmp ne i32 %10686, 0
  br i1 %10687, label %10688, label %10701

10688:                                            ; preds = %10685
  %10689 = load i32, ptr %1282, align 4
  %10690 = icmp ne i32 %10689, 0
  br i1 %10690, label %10691, label %10692

10691:                                            ; preds = %10688
  br label %10715

10692:                                            ; preds = %10688
  %10693 = load i32, ptr %1281, align 4
  %10694 = icmp ne i32 %10693, 0
  br i1 %10694, label %10695, label %10697

10695:                                            ; preds = %10692
  %10696 = load i32, ptr %1278, align 4
  br label %10699

10697:                                            ; preds = %10692
  %10698 = load i32, ptr %1277, align 4
  br label %10699

10699:                                            ; preds = %10697, %10695
  %10700 = phi i32 [ %10696, %10695 ], [ %10698, %10697 ]
  store i32 %10700, ptr %1276, align 4
  br label %propagateFloat32NaN.exit96

10701:                                            ; preds = %10685
  %10702 = load i32, ptr %1279, align 4
  %10703 = icmp ne i32 %10702, 0
  br i1 %10703, label %10704, label %10741

10704:                                            ; preds = %10701
  %10705 = load i32, ptr %1282, align 4
  %10706 = load i32, ptr %1281, align 4
  %10707 = icmp ne i32 %10706, 0
  %10708 = xor i1 %10707, true
  %10709 = zext i1 %10708 to i32
  %10710 = or i32 %10705, %10709
  %10711 = icmp ne i32 %10710, 0
  br i1 %10711, label %10712, label %10714

10712:                                            ; preds = %10704
  %10713 = load i32, ptr %1277, align 4
  store i32 %10713, ptr %1276, align 4
  br label %propagateFloat32NaN.exit96

10714:                                            ; preds = %10704
  br label %10715

10715:                                            ; preds = %10714, %10691
  %10716 = load i32, ptr %1277, align 4
  %10717 = shl i32 %10716, 1
  %10718 = load i32, ptr %1278, align 4
  %10719 = shl i32 %10718, 1
  %10720 = icmp ult i32 %10717, %10719
  br i1 %10720, label %10721, label %10723

10721:                                            ; preds = %10715
  %10722 = load i32, ptr %1278, align 4
  store i32 %10722, ptr %1276, align 4
  br label %propagateFloat32NaN.exit96

10723:                                            ; preds = %10715
  %10724 = load i32, ptr %1278, align 4
  %10725 = shl i32 %10724, 1
  %10726 = load i32, ptr %1277, align 4
  %10727 = shl i32 %10726, 1
  %10728 = icmp ult i32 %10725, %10727
  br i1 %10728, label %10729, label %10731

10729:                                            ; preds = %10723
  %10730 = load i32, ptr %1277, align 4
  store i32 %10730, ptr %1276, align 4
  br label %propagateFloat32NaN.exit96

10731:                                            ; preds = %10723
  %10732 = load i32, ptr %1277, align 4
  %10733 = load i32, ptr %1278, align 4
  %10734 = icmp ult i32 %10732, %10733
  br i1 %10734, label %10735, label %10737

10735:                                            ; preds = %10731
  %10736 = load i32, ptr %1277, align 4
  br label %10739

10737:                                            ; preds = %10731
  %10738 = load i32, ptr %1278, align 4
  br label %10739

10739:                                            ; preds = %10737, %10735
  %10740 = phi i32 [ %10736, %10735 ], [ %10738, %10737 ]
  store i32 %10740, ptr %1276, align 4
  br label %propagateFloat32NaN.exit96

10741:                                            ; preds = %10701
  %10742 = load i32, ptr %1278, align 4
  store i32 %10742, ptr %1276, align 4
  br label %propagateFloat32NaN.exit96

propagateFloat32NaN.exit96:                       ; preds = %10699, %10712, %10721, %10729, %10739, %10741
  %10743 = load i32, ptr %1276, align 4
  store i32 %10743, ptr %1326, align 4
  br label %addFloat32Sigs.exit89

10744:                                            ; preds = %10635
  %10745 = load i32, ptr %1329, align 4
  store i32 %10745, ptr %1283, align 4
  store i32 255, ptr %1284, align 4
  store i32 0, ptr %1285, align 4
  %10746 = load i32, ptr %1283, align 4
  %10747 = shl i32 %10746, 31
  %10748 = load i32, ptr %1284, align 4
  %10749 = shl i32 %10748, 23
  %10750 = add i32 %10747, %10749
  %10751 = load i32, ptr %1285, align 4
  %10752 = add i32 %10750, %10751
  store i32 %10752, ptr %1326, align 4
  br label %addFloat32Sigs.exit89

10753:                                            ; preds = %10632
  %10754 = load i32, ptr %1330, align 4
  %10755 = icmp eq i32 %10754, 0
  br i1 %10755, label %10756, label %10759

10756:                                            ; preds = %10753
  %10757 = load i32, ptr %1336, align 4
  %10758 = add nsw i32 %10757, 1
  store i32 %10758, ptr %1336, align 4
  br label %10762

10759:                                            ; preds = %10753
  %10760 = load i32, ptr %1333, align 4
  %10761 = or i32 %10760, 536870912
  store i32 %10761, ptr %1333, align 4
  br label %10762

10762:                                            ; preds = %10759, %10756
  %10763 = load i32, ptr %1333, align 4
  %10764 = load i32, ptr %1336, align 4
  %10765 = sub nsw i32 0, %10764
  store i32 %10763, ptr %1286, align 4
  store i32 %10765, ptr %1287, align 4
  store ptr %1333, ptr %1288, align 8
  %10766 = load i32, ptr %1287, align 4
  %10767 = icmp eq i32 %10766, 0
  br i1 %10767, label %10768, label %10770

10768:                                            ; preds = %10762
  %10769 = load i32, ptr %1286, align 4
  store i32 %10769, ptr %1289, align 4
  br label %shift32RightJamming.exit95

10770:                                            ; preds = %10762
  %10771 = load i32, ptr %1287, align 4
  %10772 = icmp slt i32 %10771, 32
  br i1 %10772, label %10773, label %10785

10773:                                            ; preds = %10770
  %10774 = load i32, ptr %1286, align 4
  %10775 = load i32, ptr %1287, align 4
  %10776 = lshr i32 %10774, %10775
  %10777 = load i32, ptr %1286, align 4
  %10778 = load i32, ptr %1287, align 4
  %10779 = sub nsw i32 0, %10778
  %10780 = and i32 %10779, 31
  %10781 = shl i32 %10777, %10780
  %10782 = icmp ne i32 %10781, 0
  %10783 = zext i1 %10782 to i32
  %10784 = or i32 %10776, %10783
  store i32 %10784, ptr %1289, align 4
  br label %10789

10785:                                            ; preds = %10770
  %10786 = load i32, ptr %1286, align 4
  %10787 = icmp ne i32 %10786, 0
  %10788 = zext i1 %10787 to i32
  store i32 %10788, ptr %1289, align 4
  br label %10789

10789:                                            ; preds = %10785, %10773
  br label %shift32RightJamming.exit95

shift32RightJamming.exit95:                       ; preds = %10768, %10789
  %10790 = load i32, ptr %1289, align 4
  %10791 = load ptr, ptr %1288, align 8
  store i32 %10790, ptr %10791, align 4
  %10792 = load i32, ptr %1331, align 4
  store i32 %10792, ptr %1332, align 4
  br label %10931

10793:                                            ; preds = %10629
  %10794 = load i32, ptr %1330, align 4
  %10795 = icmp eq i32 %10794, 255
  br i1 %10795, label %10796, label %10909

10796:                                            ; preds = %10793
  %10797 = load i32, ptr %1333, align 4
  %10798 = load i32, ptr %1334, align 4
  %10799 = or i32 %10797, %10798
  %10800 = icmp ne i32 %10799, 0
  br i1 %10800, label %10801, label %10907

10801:                                            ; preds = %10796
  %10802 = load i32, ptr %1327, align 4
  %10803 = load i32, ptr %1328, align 4
  store i32 %10802, ptr %1296, align 4
  store i32 %10803, ptr %1297, align 4
  %10804 = load i32, ptr %1296, align 4
  store i32 %10804, ptr %1290, align 4
  %10805 = load i32, ptr %1290, align 4
  %10806 = shl i32 %10805, 1
  %10807 = icmp ult i32 -16777216, %10806
  %10808 = zext i1 %10807 to i32
  store i32 %10808, ptr %1298, align 4
  %10809 = load i32, ptr %1296, align 4
  store i32 %10809, ptr %1291, align 4
  %10810 = load i32, ptr %1291, align 4
  %10811 = lshr i32 %10810, 22
  %10812 = and i32 %10811, 511
  %10813 = icmp eq i32 %10812, 510
  br i1 %10813, label %10814, label %float32_is_signaling_nan.exit94

10814:                                            ; preds = %10801
  %10815 = load i32, ptr %1291, align 4
  %10816 = and i32 %10815, 4194303
  %10817 = icmp ne i32 %10816, 0
  br label %float32_is_signaling_nan.exit94

float32_is_signaling_nan.exit94:                  ; preds = %10801, %10814
  %10818 = phi i1 [ false, %10801 ], [ %10817, %10814 ]
  %10819 = zext i1 %10818 to i32
  store i32 %10819, ptr %1299, align 4
  %10820 = load i32, ptr %1297, align 4
  store i32 %10820, ptr %1292, align 4
  %10821 = load i32, ptr %1292, align 4
  %10822 = shl i32 %10821, 1
  %10823 = icmp ult i32 -16777216, %10822
  %10824 = zext i1 %10823 to i32
  store i32 %10824, ptr %1300, align 4
  %10825 = load i32, ptr %1297, align 4
  store i32 %10825, ptr %1293, align 4
  %10826 = load i32, ptr %1293, align 4
  %10827 = lshr i32 %10826, 22
  %10828 = and i32 %10827, 511
  %10829 = icmp eq i32 %10828, 510
  br i1 %10829, label %10830, label %float32_is_signaling_nan.exit93

10830:                                            ; preds = %float32_is_signaling_nan.exit94
  %10831 = load i32, ptr %1293, align 4
  %10832 = and i32 %10831, 4194303
  %10833 = icmp ne i32 %10832, 0
  br label %float32_is_signaling_nan.exit93

float32_is_signaling_nan.exit93:                  ; preds = %float32_is_signaling_nan.exit94, %10830
  %10834 = phi i1 [ false, %float32_is_signaling_nan.exit94 ], [ %10833, %10830 ]
  %10835 = zext i1 %10834 to i32
  store i32 %10835, ptr %1301, align 4
  %10836 = load i32, ptr %1296, align 4
  %10837 = or i32 %10836, 4194304
  store i32 %10837, ptr %1296, align 4
  %10838 = load i32, ptr %1297, align 4
  %10839 = or i32 %10838, 4194304
  store i32 %10839, ptr %1297, align 4
  %10840 = load i32, ptr %1299, align 4
  %10841 = load i32, ptr %1301, align 4
  %10842 = or i32 %10840, %10841
  %10843 = icmp ne i32 %10842, 0
  br i1 %10843, label %10844, label %10848

10844:                                            ; preds = %float32_is_signaling_nan.exit93
  store i32 16, ptr %1294, align 4
  %10845 = load i32, ptr %1294, align 4
  %10846 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %10847 = or i32 %10846, %10845
  store i32 %10847, ptr @movlite_inline_float_exception_flags, align 4
  br label %10848

10848:                                            ; preds = %10844, %float32_is_signaling_nan.exit93
  %10849 = load i32, ptr %1299, align 4
  %10850 = icmp ne i32 %10849, 0
  br i1 %10850, label %10851, label %10864

10851:                                            ; preds = %10848
  %10852 = load i32, ptr %1301, align 4
  %10853 = icmp ne i32 %10852, 0
  br i1 %10853, label %10854, label %10855

10854:                                            ; preds = %10851
  br label %10878

10855:                                            ; preds = %10851
  %10856 = load i32, ptr %1300, align 4
  %10857 = icmp ne i32 %10856, 0
  br i1 %10857, label %10858, label %10860

10858:                                            ; preds = %10855
  %10859 = load i32, ptr %1297, align 4
  br label %10862

10860:                                            ; preds = %10855
  %10861 = load i32, ptr %1296, align 4
  br label %10862

10862:                                            ; preds = %10860, %10858
  %10863 = phi i32 [ %10859, %10858 ], [ %10861, %10860 ]
  store i32 %10863, ptr %1295, align 4
  br label %propagateFloat32NaN.exit92

10864:                                            ; preds = %10848
  %10865 = load i32, ptr %1298, align 4
  %10866 = icmp ne i32 %10865, 0
  br i1 %10866, label %10867, label %10904

10867:                                            ; preds = %10864
  %10868 = load i32, ptr %1301, align 4
  %10869 = load i32, ptr %1300, align 4
  %10870 = icmp ne i32 %10869, 0
  %10871 = xor i1 %10870, true
  %10872 = zext i1 %10871 to i32
  %10873 = or i32 %10868, %10872
  %10874 = icmp ne i32 %10873, 0
  br i1 %10874, label %10875, label %10877

10875:                                            ; preds = %10867
  %10876 = load i32, ptr %1296, align 4
  store i32 %10876, ptr %1295, align 4
  br label %propagateFloat32NaN.exit92

10877:                                            ; preds = %10867
  br label %10878

10878:                                            ; preds = %10877, %10854
  %10879 = load i32, ptr %1296, align 4
  %10880 = shl i32 %10879, 1
  %10881 = load i32, ptr %1297, align 4
  %10882 = shl i32 %10881, 1
  %10883 = icmp ult i32 %10880, %10882
  br i1 %10883, label %10884, label %10886

10884:                                            ; preds = %10878
  %10885 = load i32, ptr %1297, align 4
  store i32 %10885, ptr %1295, align 4
  br label %propagateFloat32NaN.exit92

10886:                                            ; preds = %10878
  %10887 = load i32, ptr %1297, align 4
  %10888 = shl i32 %10887, 1
  %10889 = load i32, ptr %1296, align 4
  %10890 = shl i32 %10889, 1
  %10891 = icmp ult i32 %10888, %10890
  br i1 %10891, label %10892, label %10894

10892:                                            ; preds = %10886
  %10893 = load i32, ptr %1296, align 4
  store i32 %10893, ptr %1295, align 4
  br label %propagateFloat32NaN.exit92

10894:                                            ; preds = %10886
  %10895 = load i32, ptr %1296, align 4
  %10896 = load i32, ptr %1297, align 4
  %10897 = icmp ult i32 %10895, %10896
  br i1 %10897, label %10898, label %10900

10898:                                            ; preds = %10894
  %10899 = load i32, ptr %1296, align 4
  br label %10902

10900:                                            ; preds = %10894
  %10901 = load i32, ptr %1297, align 4
  br label %10902

10902:                                            ; preds = %10900, %10898
  %10903 = phi i32 [ %10899, %10898 ], [ %10901, %10900 ]
  store i32 %10903, ptr %1295, align 4
  br label %propagateFloat32NaN.exit92

10904:                                            ; preds = %10864
  %10905 = load i32, ptr %1297, align 4
  store i32 %10905, ptr %1295, align 4
  br label %propagateFloat32NaN.exit92

propagateFloat32NaN.exit92:                       ; preds = %10862, %10875, %10884, %10892, %10902, %10904
  %10906 = load i32, ptr %1295, align 4
  store i32 %10906, ptr %1326, align 4
  br label %addFloat32Sigs.exit89

10907:                                            ; preds = %10796
  %10908 = load i32, ptr %1327, align 4
  store i32 %10908, ptr %1326, align 4
  br label %addFloat32Sigs.exit89

10909:                                            ; preds = %10793
  %10910 = load i32, ptr %1330, align 4
  %10911 = icmp eq i32 %10910, 0
  br i1 %10911, label %10912, label %10925

10912:                                            ; preds = %10909
  %10913 = load i32, ptr %1329, align 4
  %10914 = load i32, ptr %1333, align 4
  %10915 = load i32, ptr %1334, align 4
  %10916 = add i32 %10914, %10915
  %10917 = lshr i32 %10916, 6
  store i32 %10913, ptr %1302, align 4
  store i32 0, ptr %1303, align 4
  store i32 %10917, ptr %1304, align 4
  %10918 = load i32, ptr %1302, align 4
  %10919 = shl i32 %10918, 31
  %10920 = load i32, ptr %1303, align 4
  %10921 = shl i32 %10920, 23
  %10922 = add i32 %10919, %10921
  %10923 = load i32, ptr %1304, align 4
  %10924 = add i32 %10922, %10923
  store i32 %10924, ptr %1326, align 4
  br label %addFloat32Sigs.exit89

10925:                                            ; preds = %10909
  %10926 = load i32, ptr %1333, align 4
  %10927 = add i32 1073741824, %10926
  %10928 = load i32, ptr %1334, align 4
  %10929 = add i32 %10927, %10928
  store i32 %10929, ptr %1335, align 4
  %10930 = load i32, ptr %1330, align 4
  store i32 %10930, ptr %1332, align 4
  br label %10949

10931:                                            ; preds = %shift32RightJamming.exit95, %shift32RightJamming.exit99
  %10932 = load i32, ptr %1333, align 4
  %10933 = or i32 %10932, 536870912
  store i32 %10933, ptr %1333, align 4
  %10934 = load i32, ptr %1333, align 4
  %10935 = load i32, ptr %1334, align 4
  %10936 = add i32 %10934, %10935
  %10937 = shl i32 %10936, 1
  store i32 %10937, ptr %1335, align 4
  %10938 = load i32, ptr %1332, align 4
  %10939 = add nsw i32 %10938, -1
  store i32 %10939, ptr %1332, align 4
  %10940 = load i32, ptr %1335, align 4
  %10941 = icmp slt i32 %10940, 0
  br i1 %10941, label %10942, label %10948

10942:                                            ; preds = %10931
  %10943 = load i32, ptr %1333, align 4
  %10944 = load i32, ptr %1334, align 4
  %10945 = add i32 %10943, %10944
  store i32 %10945, ptr %1335, align 4
  %10946 = load i32, ptr %1332, align 4
  %10947 = add nsw i32 %10946, 1
  store i32 %10947, ptr %1332, align 4
  br label %10948

10948:                                            ; preds = %10942, %10931
  br label %10949

10949:                                            ; preds = %10948, %10925
  %10950 = load i32, ptr %1329, align 4
  %10951 = load i32, ptr %1332, align 4
  %10952 = load i32, ptr %1335, align 4
  store i32 %10950, ptr %1318, align 4
  store i32 %10951, ptr %1319, align 4
  store i32 %10952, ptr %1320, align 4
  %10953 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %10953, ptr %1321, align 4
  %10954 = load i32, ptr %1321, align 4
  %10955 = icmp eq i32 %10954, 0
  %10956 = zext i1 %10955 to i32
  store i32 %10956, ptr %1322, align 4
  store i32 64, ptr %1323, align 4
  %10957 = load i32, ptr %1322, align 4
  %10958 = icmp ne i32 %10957, 0
  br i1 %10958, label %10978, label %10959

10959:                                            ; preds = %10949
  %10960 = load i32, ptr %1321, align 4
  %10961 = icmp eq i32 %10960, 1
  br i1 %10961, label %10962, label %10963

10962:                                            ; preds = %10959
  store i32 0, ptr %1323, align 4
  br label %10977

10963:                                            ; preds = %10959
  store i32 127, ptr %1323, align 4
  %10964 = load i32, ptr %1318, align 4
  %10965 = icmp ne i32 %10964, 0
  br i1 %10965, label %10966, label %10971

10966:                                            ; preds = %10963
  %10967 = load i32, ptr %1321, align 4
  %10968 = icmp eq i32 %10967, 3
  br i1 %10968, label %10969, label %10970

10969:                                            ; preds = %10966
  store i32 0, ptr %1323, align 4
  br label %10970

10970:                                            ; preds = %10969, %10966
  br label %10976

10971:                                            ; preds = %10963
  %10972 = load i32, ptr %1321, align 4
  %10973 = icmp eq i32 %10972, 2
  br i1 %10973, label %10974, label %10975

10974:                                            ; preds = %10971
  store i32 0, ptr %1323, align 4
  br label %10975

10975:                                            ; preds = %10974, %10971
  br label %10976

10976:                                            ; preds = %10975, %10970
  br label %10977

10977:                                            ; preds = %10976, %10962
  br label %10978

10978:                                            ; preds = %10977, %10949
  %10979 = load i32, ptr %1320, align 4
  %10980 = and i32 %10979, 127
  store i32 %10980, ptr %1324, align 4
  %10981 = load i32, ptr %1319, align 4
  %10982 = trunc i32 %10981 to i16
  %10983 = zext i16 %10982 to i32
  %10984 = icmp sle i32 253, %10983
  br i1 %10984, label %10985, label %11071

10985:                                            ; preds = %10978
  %10986 = load i32, ptr %1319, align 4
  %10987 = icmp slt i32 253, %10986
  br i1 %10987, label %10996, label %10988

10988:                                            ; preds = %10985
  %10989 = load i32, ptr %1319, align 4
  %10990 = icmp eq i32 %10989, 253
  br i1 %10990, label %10991, label %11012

10991:                                            ; preds = %10988
  %10992 = load i32, ptr %1320, align 4
  %10993 = load i32, ptr %1323, align 4
  %10994 = add i32 %10992, %10993
  %10995 = icmp slt i32 %10994, 0
  br i1 %10995, label %10996, label %11012

10996:                                            ; preds = %10991, %10985
  store i32 5, ptr %1305, align 4
  %10997 = load i32, ptr %1305, align 4
  %10998 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %10999 = or i32 %10998, %10997
  store i32 %10999, ptr @movlite_inline_float_exception_flags, align 4
  %11000 = load i32, ptr %1318, align 4
  store i32 %11000, ptr %1306, align 4
  store i32 255, ptr %1307, align 4
  store i32 0, ptr %1308, align 4
  %11001 = load i32, ptr %1306, align 4
  %11002 = shl i32 %11001, 31
  %11003 = load i32, ptr %1307, align 4
  %11004 = shl i32 %11003, 23
  %11005 = add i32 %11002, %11004
  %11006 = load i32, ptr %1308, align 4
  %11007 = add i32 %11005, %11006
  %11008 = load i32, ptr %1323, align 4
  %11009 = icmp eq i32 %11008, 0
  %11010 = zext i1 %11009 to i32
  %11011 = sub i32 %11007, %11010
  store i32 %11011, ptr %1317, align 4
  br label %roundAndPackFloat32.exit90

11012:                                            ; preds = %10991, %10988
  %11013 = load i32, ptr %1319, align 4
  %11014 = icmp slt i32 %11013, 0
  br i1 %11014, label %11015, label %11070

11015:                                            ; preds = %11012
  %11016 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %11017 = icmp eq i32 %11016, 1
  br i1 %11017, label %11026, label %11018

11018:                                            ; preds = %11015
  %11019 = load i32, ptr %1319, align 4
  %11020 = icmp slt i32 %11019, -1
  br i1 %11020, label %11026, label %11021

11021:                                            ; preds = %11018
  %11022 = load i32, ptr %1320, align 4
  %11023 = load i32, ptr %1323, align 4
  %11024 = add i32 %11022, %11023
  %11025 = icmp ult i32 %11024, -2147483648
  br label %11026

11026:                                            ; preds = %11021, %11018, %11015
  %11027 = phi i1 [ true, %11018 ], [ true, %11015 ], [ %11025, %11021 ]
  %11028 = zext i1 %11027 to i32
  store i32 %11028, ptr %1325, align 4
  %11029 = load i32, ptr %1320, align 4
  %11030 = load i32, ptr %1319, align 4
  %11031 = sub nsw i32 0, %11030
  store i32 %11029, ptr %1309, align 4
  store i32 %11031, ptr %1310, align 4
  store ptr %1320, ptr %1311, align 8
  %11032 = load i32, ptr %1310, align 4
  %11033 = icmp eq i32 %11032, 0
  br i1 %11033, label %11034, label %11036

11034:                                            ; preds = %11026
  %11035 = load i32, ptr %1309, align 4
  store i32 %11035, ptr %1312, align 4
  br label %shift32RightJamming.exit91

11036:                                            ; preds = %11026
  %11037 = load i32, ptr %1310, align 4
  %11038 = icmp slt i32 %11037, 32
  br i1 %11038, label %11039, label %11051

11039:                                            ; preds = %11036
  %11040 = load i32, ptr %1309, align 4
  %11041 = load i32, ptr %1310, align 4
  %11042 = lshr i32 %11040, %11041
  %11043 = load i32, ptr %1309, align 4
  %11044 = load i32, ptr %1310, align 4
  %11045 = sub nsw i32 0, %11044
  %11046 = and i32 %11045, 31
  %11047 = shl i32 %11043, %11046
  %11048 = icmp ne i32 %11047, 0
  %11049 = zext i1 %11048 to i32
  %11050 = or i32 %11042, %11049
  store i32 %11050, ptr %1312, align 4
  br label %11055

11051:                                            ; preds = %11036
  %11052 = load i32, ptr %1309, align 4
  %11053 = icmp ne i32 %11052, 0
  %11054 = zext i1 %11053 to i32
  store i32 %11054, ptr %1312, align 4
  br label %11055

11055:                                            ; preds = %11051, %11039
  br label %shift32RightJamming.exit91

shift32RightJamming.exit91:                       ; preds = %11034, %11055
  %11056 = load i32, ptr %1312, align 4
  %11057 = load ptr, ptr %1311, align 8
  store i32 %11056, ptr %11057, align 4
  store i32 0, ptr %1319, align 4
  %11058 = load i32, ptr %1320, align 4
  %11059 = and i32 %11058, 127
  store i32 %11059, ptr %1324, align 4
  %11060 = load i32, ptr %1325, align 4
  %11061 = icmp ne i32 %11060, 0
  br i1 %11061, label %11062, label %11069

11062:                                            ; preds = %shift32RightJamming.exit91
  %11063 = load i32, ptr %1324, align 4
  %11064 = icmp ne i32 %11063, 0
  br i1 %11064, label %11065, label %11069

11065:                                            ; preds = %11062
  store i32 2, ptr %1313, align 4
  %11066 = load i32, ptr %1313, align 4
  %11067 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11068 = or i32 %11067, %11066
  store i32 %11068, ptr @movlite_inline_float_exception_flags, align 4
  br label %11069

11069:                                            ; preds = %11065, %11062, %shift32RightJamming.exit91
  br label %11070

11070:                                            ; preds = %11069, %11012
  br label %11071

11071:                                            ; preds = %11070, %10978
  %11072 = load i32, ptr %1324, align 4
  %11073 = icmp ne i32 %11072, 0
  br i1 %11073, label %11074, label %11077

11074:                                            ; preds = %11071
  %11075 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11076 = or i32 %11075, 1
  store i32 %11076, ptr @movlite_inline_float_exception_flags, align 4
  br label %11077

11077:                                            ; preds = %11074, %11071
  %11078 = load i32, ptr %1320, align 4
  %11079 = load i32, ptr %1323, align 4
  %11080 = add i32 %11078, %11079
  %11081 = lshr i32 %11080, 7
  store i32 %11081, ptr %1320, align 4
  %11082 = load i32, ptr %1324, align 4
  %11083 = xor i32 %11082, 64
  %11084 = icmp eq i32 %11083, 0
  %11085 = zext i1 %11084 to i32
  %11086 = load i32, ptr %1322, align 4
  %11087 = and i32 %11085, %11086
  %11088 = xor i32 %11087, -1
  %11089 = load i32, ptr %1320, align 4
  %11090 = and i32 %11089, %11088
  store i32 %11090, ptr %1320, align 4
  %11091 = load i32, ptr %1320, align 4
  %11092 = icmp eq i32 %11091, 0
  br i1 %11092, label %11093, label %11094

11093:                                            ; preds = %11077
  store i32 0, ptr %1319, align 4
  br label %11094

11094:                                            ; preds = %11093, %11077
  %11095 = load i32, ptr %1318, align 4
  %11096 = load i32, ptr %1319, align 4
  %11097 = load i32, ptr %1320, align 4
  store i32 %11095, ptr %1314, align 4
  store i32 %11096, ptr %1315, align 4
  store i32 %11097, ptr %1316, align 4
  %11098 = load i32, ptr %1314, align 4
  %11099 = shl i32 %11098, 31
  %11100 = load i32, ptr %1315, align 4
  %11101 = shl i32 %11100, 23
  %11102 = add i32 %11099, %11101
  %11103 = load i32, ptr %1316, align 4
  %11104 = add i32 %11102, %11103
  store i32 %11104, ptr %1317, align 4
  br label %roundAndPackFloat32.exit90

roundAndPackFloat32.exit90:                       ; preds = %10996, %11094
  %11105 = load i32, ptr %1317, align 4
  store i32 %11105, ptr %1326, align 4
  br label %addFloat32Sigs.exit89

addFloat32Sigs.exit89:                            ; preds = %propagateFloat32NaN.exit100, %10588, %propagateFloat32NaN.exit96, %10744, %propagateFloat32NaN.exit92, %10907, %10912, %roundAndPackFloat32.exit90
  %11106 = load i32, ptr %1326, align 4
  store i32 %11106, ptr %1430, align 4
  br label %float32_add.exit73

11107:                                            ; preds = %float32_mul.exit103
  %11108 = load i32, ptr %1431, align 4
  %11109 = load i32, ptr %1432, align 4
  %11110 = load i32, ptr %1433, align 4
  store i32 %11108, ptr %1420, align 4
  store i32 %11109, ptr %1421, align 4
  store i32 %11110, ptr %1422, align 4
  %11111 = load i32, ptr %1420, align 4
  store i32 %11111, ptr %1337, align 4
  %11112 = load i32, ptr %1337, align 4
  %11113 = and i32 %11112, 8388607
  store i32 %11113, ptr %1426, align 4
  %11114 = load i32, ptr %1420, align 4
  store i32 %11114, ptr %1338, align 4
  %11115 = load i32, ptr %1338, align 4
  %11116 = lshr i32 %11115, 23
  %11117 = and i32 %11116, 255
  store i32 %11117, ptr %1423, align 4
  %11118 = load i32, ptr %1421, align 4
  store i32 %11118, ptr %1339, align 4
  %11119 = load i32, ptr %1339, align 4
  %11120 = and i32 %11119, 8388607
  store i32 %11120, ptr %1427, align 4
  %11121 = load i32, ptr %1421, align 4
  store i32 %11121, ptr %1340, align 4
  %11122 = load i32, ptr %1340, align 4
  %11123 = lshr i32 %11122, 23
  %11124 = and i32 %11123, 255
  store i32 %11124, ptr %1424, align 4
  %11125 = load i32, ptr %1423, align 4
  %11126 = load i32, ptr %1424, align 4
  %11127 = sub nsw i32 %11125, %11126
  store i32 %11127, ptr %1429, align 4
  %11128 = load i32, ptr %1426, align 4
  %11129 = shl i32 %11128, 7
  store i32 %11129, ptr %1426, align 4
  %11130 = load i32, ptr %1427, align 4
  %11131 = shl i32 %11130, 7
  store i32 %11131, ptr %1427, align 4
  %11132 = load i32, ptr %1429, align 4
  %11133 = icmp slt i32 0, %11132
  br i1 %11133, label %11134, label %11137

11134:                                            ; preds = %11107
  %11135 = load i32, ptr %1423, align 4
  %11136 = icmp eq i32 %11135, 255
  br i1 %11136, label %11453, label %11564

11137:                                            ; preds = %11107
  %11138 = load i32, ptr %1429, align 4
  %11139 = icmp slt i32 %11138, 0
  br i1 %11139, label %11140, label %11143

11140:                                            ; preds = %11137
  %11141 = load i32, ptr %1424, align 4
  %11142 = icmp eq i32 %11141, 255
  br i1 %11142, label %11286, label %11405

11143:                                            ; preds = %11137
  %11144 = load i32, ptr %1423, align 4
  %11145 = icmp eq i32 %11144, 255
  br i1 %11145, label %11146, label %11261

11146:                                            ; preds = %11143
  %11147 = load i32, ptr %1426, align 4
  %11148 = load i32, ptr %1427, align 4
  %11149 = or i32 %11147, %11148
  %11150 = icmp ne i32 %11149, 0
  br i1 %11150, label %11151, label %11257

11151:                                            ; preds = %11146
  %11152 = load i32, ptr %1420, align 4
  %11153 = load i32, ptr %1421, align 4
  store i32 %11152, ptr %1347, align 4
  store i32 %11153, ptr %1348, align 4
  %11154 = load i32, ptr %1347, align 4
  store i32 %11154, ptr %1341, align 4
  %11155 = load i32, ptr %1341, align 4
  %11156 = shl i32 %11155, 1
  %11157 = icmp ult i32 -16777216, %11156
  %11158 = zext i1 %11157 to i32
  store i32 %11158, ptr %1349, align 4
  %11159 = load i32, ptr %1347, align 4
  store i32 %11159, ptr %1342, align 4
  %11160 = load i32, ptr %1342, align 4
  %11161 = lshr i32 %11160, 22
  %11162 = and i32 %11161, 511
  %11163 = icmp eq i32 %11162, 510
  br i1 %11163, label %11164, label %float32_is_signaling_nan.exit88

11164:                                            ; preds = %11151
  %11165 = load i32, ptr %1342, align 4
  %11166 = and i32 %11165, 4194303
  %11167 = icmp ne i32 %11166, 0
  br label %float32_is_signaling_nan.exit88

float32_is_signaling_nan.exit88:                  ; preds = %11151, %11164
  %11168 = phi i1 [ false, %11151 ], [ %11167, %11164 ]
  %11169 = zext i1 %11168 to i32
  store i32 %11169, ptr %1350, align 4
  %11170 = load i32, ptr %1348, align 4
  store i32 %11170, ptr %1343, align 4
  %11171 = load i32, ptr %1343, align 4
  %11172 = shl i32 %11171, 1
  %11173 = icmp ult i32 -16777216, %11172
  %11174 = zext i1 %11173 to i32
  store i32 %11174, ptr %1351, align 4
  %11175 = load i32, ptr %1348, align 4
  store i32 %11175, ptr %1344, align 4
  %11176 = load i32, ptr %1344, align 4
  %11177 = lshr i32 %11176, 22
  %11178 = and i32 %11177, 511
  %11179 = icmp eq i32 %11178, 510
  br i1 %11179, label %11180, label %float32_is_signaling_nan.exit87

11180:                                            ; preds = %float32_is_signaling_nan.exit88
  %11181 = load i32, ptr %1344, align 4
  %11182 = and i32 %11181, 4194303
  %11183 = icmp ne i32 %11182, 0
  br label %float32_is_signaling_nan.exit87

float32_is_signaling_nan.exit87:                  ; preds = %float32_is_signaling_nan.exit88, %11180
  %11184 = phi i1 [ false, %float32_is_signaling_nan.exit88 ], [ %11183, %11180 ]
  %11185 = zext i1 %11184 to i32
  store i32 %11185, ptr %1352, align 4
  %11186 = load i32, ptr %1347, align 4
  %11187 = or i32 %11186, 4194304
  store i32 %11187, ptr %1347, align 4
  %11188 = load i32, ptr %1348, align 4
  %11189 = or i32 %11188, 4194304
  store i32 %11189, ptr %1348, align 4
  %11190 = load i32, ptr %1350, align 4
  %11191 = load i32, ptr %1352, align 4
  %11192 = or i32 %11190, %11191
  %11193 = icmp ne i32 %11192, 0
  br i1 %11193, label %11194, label %11198

11194:                                            ; preds = %float32_is_signaling_nan.exit87
  store i32 16, ptr %1345, align 4
  %11195 = load i32, ptr %1345, align 4
  %11196 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11197 = or i32 %11196, %11195
  store i32 %11197, ptr @movlite_inline_float_exception_flags, align 4
  br label %11198

11198:                                            ; preds = %11194, %float32_is_signaling_nan.exit87
  %11199 = load i32, ptr %1350, align 4
  %11200 = icmp ne i32 %11199, 0
  br i1 %11200, label %11201, label %11214

11201:                                            ; preds = %11198
  %11202 = load i32, ptr %1352, align 4
  %11203 = icmp ne i32 %11202, 0
  br i1 %11203, label %11204, label %11205

11204:                                            ; preds = %11201
  br label %11228

11205:                                            ; preds = %11201
  %11206 = load i32, ptr %1351, align 4
  %11207 = icmp ne i32 %11206, 0
  br i1 %11207, label %11208, label %11210

11208:                                            ; preds = %11205
  %11209 = load i32, ptr %1348, align 4
  br label %11212

11210:                                            ; preds = %11205
  %11211 = load i32, ptr %1347, align 4
  br label %11212

11212:                                            ; preds = %11210, %11208
  %11213 = phi i32 [ %11209, %11208 ], [ %11211, %11210 ]
  store i32 %11213, ptr %1346, align 4
  br label %propagateFloat32NaN.exit86

11214:                                            ; preds = %11198
  %11215 = load i32, ptr %1349, align 4
  %11216 = icmp ne i32 %11215, 0
  br i1 %11216, label %11217, label %11254

11217:                                            ; preds = %11214
  %11218 = load i32, ptr %1352, align 4
  %11219 = load i32, ptr %1351, align 4
  %11220 = icmp ne i32 %11219, 0
  %11221 = xor i1 %11220, true
  %11222 = zext i1 %11221 to i32
  %11223 = or i32 %11218, %11222
  %11224 = icmp ne i32 %11223, 0
  br i1 %11224, label %11225, label %11227

11225:                                            ; preds = %11217
  %11226 = load i32, ptr %1347, align 4
  store i32 %11226, ptr %1346, align 4
  br label %propagateFloat32NaN.exit86

11227:                                            ; preds = %11217
  br label %11228

11228:                                            ; preds = %11227, %11204
  %11229 = load i32, ptr %1347, align 4
  %11230 = shl i32 %11229, 1
  %11231 = load i32, ptr %1348, align 4
  %11232 = shl i32 %11231, 1
  %11233 = icmp ult i32 %11230, %11232
  br i1 %11233, label %11234, label %11236

11234:                                            ; preds = %11228
  %11235 = load i32, ptr %1348, align 4
  store i32 %11235, ptr %1346, align 4
  br label %propagateFloat32NaN.exit86

11236:                                            ; preds = %11228
  %11237 = load i32, ptr %1348, align 4
  %11238 = shl i32 %11237, 1
  %11239 = load i32, ptr %1347, align 4
  %11240 = shl i32 %11239, 1
  %11241 = icmp ult i32 %11238, %11240
  br i1 %11241, label %11242, label %11244

11242:                                            ; preds = %11236
  %11243 = load i32, ptr %1347, align 4
  store i32 %11243, ptr %1346, align 4
  br label %propagateFloat32NaN.exit86

11244:                                            ; preds = %11236
  %11245 = load i32, ptr %1347, align 4
  %11246 = load i32, ptr %1348, align 4
  %11247 = icmp ult i32 %11245, %11246
  br i1 %11247, label %11248, label %11250

11248:                                            ; preds = %11244
  %11249 = load i32, ptr %1347, align 4
  br label %11252

11250:                                            ; preds = %11244
  %11251 = load i32, ptr %1348, align 4
  br label %11252

11252:                                            ; preds = %11250, %11248
  %11253 = phi i32 [ %11249, %11248 ], [ %11251, %11250 ]
  store i32 %11253, ptr %1346, align 4
  br label %propagateFloat32NaN.exit86

11254:                                            ; preds = %11214
  %11255 = load i32, ptr %1348, align 4
  store i32 %11255, ptr %1346, align 4
  br label %propagateFloat32NaN.exit86

propagateFloat32NaN.exit86:                       ; preds = %11212, %11225, %11234, %11242, %11252, %11254
  %11256 = load i32, ptr %1346, align 4
  store i32 %11256, ptr %1419, align 4
  br label %subFloat32Sigs.exit74

11257:                                            ; preds = %11146
  store i32 16, ptr %1353, align 4
  %11258 = load i32, ptr %1353, align 4
  %11259 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11260 = or i32 %11259, %11258
  store i32 %11260, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1419, align 4
  br label %subFloat32Sigs.exit74

11261:                                            ; preds = %11143
  %11262 = load i32, ptr %1423, align 4
  %11263 = icmp eq i32 %11262, 0
  br i1 %11263, label %11264, label %11265

11264:                                            ; preds = %11261
  store i32 1, ptr %1423, align 4
  store i32 1, ptr %1424, align 4
  br label %11265

11265:                                            ; preds = %11264, %11261
  %11266 = load i32, ptr %1427, align 4
  %11267 = load i32, ptr %1426, align 4
  %11268 = icmp ult i32 %11266, %11267
  br i1 %11268, label %11269, label %11270

11269:                                            ; preds = %11265
  br label %11604

11270:                                            ; preds = %11265
  %11271 = load i32, ptr %1426, align 4
  %11272 = load i32, ptr %1427, align 4
  %11273 = icmp ult i32 %11271, %11272
  br i1 %11273, label %11274, label %11275

11274:                                            ; preds = %11270
  br label %11446

11275:                                            ; preds = %11270
  %11276 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  %11277 = icmp eq i32 %11276, 2
  %11278 = zext i1 %11277 to i32
  store i32 %11278, ptr %1354, align 4
  store i32 0, ptr %1355, align 4
  store i32 0, ptr %1356, align 4
  %11279 = load i32, ptr %1354, align 4
  %11280 = shl i32 %11279, 31
  %11281 = load i32, ptr %1355, align 4
  %11282 = shl i32 %11281, 23
  %11283 = add i32 %11280, %11282
  %11284 = load i32, ptr %1356, align 4
  %11285 = add i32 %11283, %11284
  store i32 %11285, ptr %1419, align 4
  br label %subFloat32Sigs.exit74

11286:                                            ; preds = %11140
  %11287 = load i32, ptr %1427, align 4
  %11288 = icmp ne i32 %11287, 0
  br i1 %11288, label %11289, label %11395

11289:                                            ; preds = %11286
  %11290 = load i32, ptr %1420, align 4
  %11291 = load i32, ptr %1421, align 4
  store i32 %11290, ptr %1363, align 4
  store i32 %11291, ptr %1364, align 4
  %11292 = load i32, ptr %1363, align 4
  store i32 %11292, ptr %1357, align 4
  %11293 = load i32, ptr %1357, align 4
  %11294 = shl i32 %11293, 1
  %11295 = icmp ult i32 -16777216, %11294
  %11296 = zext i1 %11295 to i32
  store i32 %11296, ptr %1365, align 4
  %11297 = load i32, ptr %1363, align 4
  store i32 %11297, ptr %1358, align 4
  %11298 = load i32, ptr %1358, align 4
  %11299 = lshr i32 %11298, 22
  %11300 = and i32 %11299, 511
  %11301 = icmp eq i32 %11300, 510
  br i1 %11301, label %11302, label %float32_is_signaling_nan.exit85

11302:                                            ; preds = %11289
  %11303 = load i32, ptr %1358, align 4
  %11304 = and i32 %11303, 4194303
  %11305 = icmp ne i32 %11304, 0
  br label %float32_is_signaling_nan.exit85

float32_is_signaling_nan.exit85:                  ; preds = %11289, %11302
  %11306 = phi i1 [ false, %11289 ], [ %11305, %11302 ]
  %11307 = zext i1 %11306 to i32
  store i32 %11307, ptr %1366, align 4
  %11308 = load i32, ptr %1364, align 4
  store i32 %11308, ptr %1359, align 4
  %11309 = load i32, ptr %1359, align 4
  %11310 = shl i32 %11309, 1
  %11311 = icmp ult i32 -16777216, %11310
  %11312 = zext i1 %11311 to i32
  store i32 %11312, ptr %1367, align 4
  %11313 = load i32, ptr %1364, align 4
  store i32 %11313, ptr %1360, align 4
  %11314 = load i32, ptr %1360, align 4
  %11315 = lshr i32 %11314, 22
  %11316 = and i32 %11315, 511
  %11317 = icmp eq i32 %11316, 510
  br i1 %11317, label %11318, label %float32_is_signaling_nan.exit84

11318:                                            ; preds = %float32_is_signaling_nan.exit85
  %11319 = load i32, ptr %1360, align 4
  %11320 = and i32 %11319, 4194303
  %11321 = icmp ne i32 %11320, 0
  br label %float32_is_signaling_nan.exit84

float32_is_signaling_nan.exit84:                  ; preds = %float32_is_signaling_nan.exit85, %11318
  %11322 = phi i1 [ false, %float32_is_signaling_nan.exit85 ], [ %11321, %11318 ]
  %11323 = zext i1 %11322 to i32
  store i32 %11323, ptr %1368, align 4
  %11324 = load i32, ptr %1363, align 4
  %11325 = or i32 %11324, 4194304
  store i32 %11325, ptr %1363, align 4
  %11326 = load i32, ptr %1364, align 4
  %11327 = or i32 %11326, 4194304
  store i32 %11327, ptr %1364, align 4
  %11328 = load i32, ptr %1366, align 4
  %11329 = load i32, ptr %1368, align 4
  %11330 = or i32 %11328, %11329
  %11331 = icmp ne i32 %11330, 0
  br i1 %11331, label %11332, label %11336

11332:                                            ; preds = %float32_is_signaling_nan.exit84
  store i32 16, ptr %1361, align 4
  %11333 = load i32, ptr %1361, align 4
  %11334 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11335 = or i32 %11334, %11333
  store i32 %11335, ptr @movlite_inline_float_exception_flags, align 4
  br label %11336

11336:                                            ; preds = %11332, %float32_is_signaling_nan.exit84
  %11337 = load i32, ptr %1366, align 4
  %11338 = icmp ne i32 %11337, 0
  br i1 %11338, label %11339, label %11352

11339:                                            ; preds = %11336
  %11340 = load i32, ptr %1368, align 4
  %11341 = icmp ne i32 %11340, 0
  br i1 %11341, label %11342, label %11343

11342:                                            ; preds = %11339
  br label %11366

11343:                                            ; preds = %11339
  %11344 = load i32, ptr %1367, align 4
  %11345 = icmp ne i32 %11344, 0
  br i1 %11345, label %11346, label %11348

11346:                                            ; preds = %11343
  %11347 = load i32, ptr %1364, align 4
  br label %11350

11348:                                            ; preds = %11343
  %11349 = load i32, ptr %1363, align 4
  br label %11350

11350:                                            ; preds = %11348, %11346
  %11351 = phi i32 [ %11347, %11346 ], [ %11349, %11348 ]
  store i32 %11351, ptr %1362, align 4
  br label %propagateFloat32NaN.exit83

11352:                                            ; preds = %11336
  %11353 = load i32, ptr %1365, align 4
  %11354 = icmp ne i32 %11353, 0
  br i1 %11354, label %11355, label %11392

11355:                                            ; preds = %11352
  %11356 = load i32, ptr %1368, align 4
  %11357 = load i32, ptr %1367, align 4
  %11358 = icmp ne i32 %11357, 0
  %11359 = xor i1 %11358, true
  %11360 = zext i1 %11359 to i32
  %11361 = or i32 %11356, %11360
  %11362 = icmp ne i32 %11361, 0
  br i1 %11362, label %11363, label %11365

11363:                                            ; preds = %11355
  %11364 = load i32, ptr %1363, align 4
  store i32 %11364, ptr %1362, align 4
  br label %propagateFloat32NaN.exit83

11365:                                            ; preds = %11355
  br label %11366

11366:                                            ; preds = %11365, %11342
  %11367 = load i32, ptr %1363, align 4
  %11368 = shl i32 %11367, 1
  %11369 = load i32, ptr %1364, align 4
  %11370 = shl i32 %11369, 1
  %11371 = icmp ult i32 %11368, %11370
  br i1 %11371, label %11372, label %11374

11372:                                            ; preds = %11366
  %11373 = load i32, ptr %1364, align 4
  store i32 %11373, ptr %1362, align 4
  br label %propagateFloat32NaN.exit83

11374:                                            ; preds = %11366
  %11375 = load i32, ptr %1364, align 4
  %11376 = shl i32 %11375, 1
  %11377 = load i32, ptr %1363, align 4
  %11378 = shl i32 %11377, 1
  %11379 = icmp ult i32 %11376, %11378
  br i1 %11379, label %11380, label %11382

11380:                                            ; preds = %11374
  %11381 = load i32, ptr %1363, align 4
  store i32 %11381, ptr %1362, align 4
  br label %propagateFloat32NaN.exit83

11382:                                            ; preds = %11374
  %11383 = load i32, ptr %1363, align 4
  %11384 = load i32, ptr %1364, align 4
  %11385 = icmp ult i32 %11383, %11384
  br i1 %11385, label %11386, label %11388

11386:                                            ; preds = %11382
  %11387 = load i32, ptr %1363, align 4
  br label %11390

11388:                                            ; preds = %11382
  %11389 = load i32, ptr %1364, align 4
  br label %11390

11390:                                            ; preds = %11388, %11386
  %11391 = phi i32 [ %11387, %11386 ], [ %11389, %11388 ]
  store i32 %11391, ptr %1362, align 4
  br label %propagateFloat32NaN.exit83

11392:                                            ; preds = %11352
  %11393 = load i32, ptr %1364, align 4
  store i32 %11393, ptr %1362, align 4
  br label %propagateFloat32NaN.exit83

propagateFloat32NaN.exit83:                       ; preds = %11350, %11363, %11372, %11380, %11390, %11392
  %11394 = load i32, ptr %1362, align 4
  store i32 %11394, ptr %1419, align 4
  br label %subFloat32Sigs.exit74

11395:                                            ; preds = %11286
  %11396 = load i32, ptr %1422, align 4
  %11397 = xor i32 %11396, 1
  store i32 %11397, ptr %1369, align 4
  store i32 255, ptr %1370, align 4
  store i32 0, ptr %1371, align 4
  %11398 = load i32, ptr %1369, align 4
  %11399 = shl i32 %11398, 31
  %11400 = load i32, ptr %1370, align 4
  %11401 = shl i32 %11400, 23
  %11402 = add i32 %11399, %11401
  %11403 = load i32, ptr %1371, align 4
  %11404 = add i32 %11402, %11403
  store i32 %11404, ptr %1419, align 4
  br label %subFloat32Sigs.exit74

11405:                                            ; preds = %11140
  %11406 = load i32, ptr %1423, align 4
  %11407 = icmp eq i32 %11406, 0
  br i1 %11407, label %11408, label %11411

11408:                                            ; preds = %11405
  %11409 = load i32, ptr %1429, align 4
  %11410 = add nsw i32 %11409, 1
  store i32 %11410, ptr %1429, align 4
  br label %11414

11411:                                            ; preds = %11405
  %11412 = load i32, ptr %1426, align 4
  %11413 = or i32 %11412, 1073741824
  store i32 %11413, ptr %1426, align 4
  br label %11414

11414:                                            ; preds = %11411, %11408
  %11415 = load i32, ptr %1426, align 4
  %11416 = load i32, ptr %1429, align 4
  %11417 = sub nsw i32 0, %11416
  store i32 %11415, ptr %1372, align 4
  store i32 %11417, ptr %1373, align 4
  store ptr %1426, ptr %1374, align 8
  %11418 = load i32, ptr %1373, align 4
  %11419 = icmp eq i32 %11418, 0
  br i1 %11419, label %11420, label %11422

11420:                                            ; preds = %11414
  %11421 = load i32, ptr %1372, align 4
  store i32 %11421, ptr %1375, align 4
  br label %shift32RightJamming.exit82

11422:                                            ; preds = %11414
  %11423 = load i32, ptr %1373, align 4
  %11424 = icmp slt i32 %11423, 32
  br i1 %11424, label %11425, label %11437

11425:                                            ; preds = %11422
  %11426 = load i32, ptr %1372, align 4
  %11427 = load i32, ptr %1373, align 4
  %11428 = lshr i32 %11426, %11427
  %11429 = load i32, ptr %1372, align 4
  %11430 = load i32, ptr %1373, align 4
  %11431 = sub nsw i32 0, %11430
  %11432 = and i32 %11431, 31
  %11433 = shl i32 %11429, %11432
  %11434 = icmp ne i32 %11433, 0
  %11435 = zext i1 %11434 to i32
  %11436 = or i32 %11428, %11435
  store i32 %11436, ptr %1375, align 4
  br label %11441

11437:                                            ; preds = %11422
  %11438 = load i32, ptr %1372, align 4
  %11439 = icmp ne i32 %11438, 0
  %11440 = zext i1 %11439 to i32
  store i32 %11440, ptr %1375, align 4
  br label %11441

11441:                                            ; preds = %11437, %11425
  br label %shift32RightJamming.exit82

shift32RightJamming.exit82:                       ; preds = %11420, %11441
  %11442 = load i32, ptr %1375, align 4
  %11443 = load ptr, ptr %1374, align 8
  store i32 %11442, ptr %11443, align 4
  %11444 = load i32, ptr %1427, align 4
  %11445 = or i32 %11444, 1073741824
  store i32 %11445, ptr %1427, align 4
  br label %11446

11446:                                            ; preds = %shift32RightJamming.exit82, %11274
  %11447 = load i32, ptr %1427, align 4
  %11448 = load i32, ptr %1426, align 4
  %11449 = sub i32 %11447, %11448
  store i32 %11449, ptr %1428, align 4
  %11450 = load i32, ptr %1424, align 4
  store i32 %11450, ptr %1425, align 4
  %11451 = load i32, ptr %1422, align 4
  %11452 = xor i32 %11451, 1
  store i32 %11452, ptr %1422, align 4
  br label %11609

11453:                                            ; preds = %11134
  %11454 = load i32, ptr %1426, align 4
  %11455 = icmp ne i32 %11454, 0
  br i1 %11455, label %11456, label %11562

11456:                                            ; preds = %11453
  %11457 = load i32, ptr %1420, align 4
  %11458 = load i32, ptr %1421, align 4
  store i32 %11457, ptr %1382, align 4
  store i32 %11458, ptr %1383, align 4
  %11459 = load i32, ptr %1382, align 4
  store i32 %11459, ptr %1376, align 4
  %11460 = load i32, ptr %1376, align 4
  %11461 = shl i32 %11460, 1
  %11462 = icmp ult i32 -16777216, %11461
  %11463 = zext i1 %11462 to i32
  store i32 %11463, ptr %1384, align 4
  %11464 = load i32, ptr %1382, align 4
  store i32 %11464, ptr %1377, align 4
  %11465 = load i32, ptr %1377, align 4
  %11466 = lshr i32 %11465, 22
  %11467 = and i32 %11466, 511
  %11468 = icmp eq i32 %11467, 510
  br i1 %11468, label %11469, label %float32_is_signaling_nan.exit81

11469:                                            ; preds = %11456
  %11470 = load i32, ptr %1377, align 4
  %11471 = and i32 %11470, 4194303
  %11472 = icmp ne i32 %11471, 0
  br label %float32_is_signaling_nan.exit81

float32_is_signaling_nan.exit81:                  ; preds = %11456, %11469
  %11473 = phi i1 [ false, %11456 ], [ %11472, %11469 ]
  %11474 = zext i1 %11473 to i32
  store i32 %11474, ptr %1385, align 4
  %11475 = load i32, ptr %1383, align 4
  store i32 %11475, ptr %1378, align 4
  %11476 = load i32, ptr %1378, align 4
  %11477 = shl i32 %11476, 1
  %11478 = icmp ult i32 -16777216, %11477
  %11479 = zext i1 %11478 to i32
  store i32 %11479, ptr %1386, align 4
  %11480 = load i32, ptr %1383, align 4
  store i32 %11480, ptr %1379, align 4
  %11481 = load i32, ptr %1379, align 4
  %11482 = lshr i32 %11481, 22
  %11483 = and i32 %11482, 511
  %11484 = icmp eq i32 %11483, 510
  br i1 %11484, label %11485, label %float32_is_signaling_nan.exit80

11485:                                            ; preds = %float32_is_signaling_nan.exit81
  %11486 = load i32, ptr %1379, align 4
  %11487 = and i32 %11486, 4194303
  %11488 = icmp ne i32 %11487, 0
  br label %float32_is_signaling_nan.exit80

float32_is_signaling_nan.exit80:                  ; preds = %float32_is_signaling_nan.exit81, %11485
  %11489 = phi i1 [ false, %float32_is_signaling_nan.exit81 ], [ %11488, %11485 ]
  %11490 = zext i1 %11489 to i32
  store i32 %11490, ptr %1387, align 4
  %11491 = load i32, ptr %1382, align 4
  %11492 = or i32 %11491, 4194304
  store i32 %11492, ptr %1382, align 4
  %11493 = load i32, ptr %1383, align 4
  %11494 = or i32 %11493, 4194304
  store i32 %11494, ptr %1383, align 4
  %11495 = load i32, ptr %1385, align 4
  %11496 = load i32, ptr %1387, align 4
  %11497 = or i32 %11495, %11496
  %11498 = icmp ne i32 %11497, 0
  br i1 %11498, label %11499, label %11503

11499:                                            ; preds = %float32_is_signaling_nan.exit80
  store i32 16, ptr %1380, align 4
  %11500 = load i32, ptr %1380, align 4
  %11501 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11502 = or i32 %11501, %11500
  store i32 %11502, ptr @movlite_inline_float_exception_flags, align 4
  br label %11503

11503:                                            ; preds = %11499, %float32_is_signaling_nan.exit80
  %11504 = load i32, ptr %1385, align 4
  %11505 = icmp ne i32 %11504, 0
  br i1 %11505, label %11506, label %11519

11506:                                            ; preds = %11503
  %11507 = load i32, ptr %1387, align 4
  %11508 = icmp ne i32 %11507, 0
  br i1 %11508, label %11509, label %11510

11509:                                            ; preds = %11506
  br label %11533

11510:                                            ; preds = %11506
  %11511 = load i32, ptr %1386, align 4
  %11512 = icmp ne i32 %11511, 0
  br i1 %11512, label %11513, label %11515

11513:                                            ; preds = %11510
  %11514 = load i32, ptr %1383, align 4
  br label %11517

11515:                                            ; preds = %11510
  %11516 = load i32, ptr %1382, align 4
  br label %11517

11517:                                            ; preds = %11515, %11513
  %11518 = phi i32 [ %11514, %11513 ], [ %11516, %11515 ]
  store i32 %11518, ptr %1381, align 4
  br label %propagateFloat32NaN.exit79

11519:                                            ; preds = %11503
  %11520 = load i32, ptr %1384, align 4
  %11521 = icmp ne i32 %11520, 0
  br i1 %11521, label %11522, label %11559

11522:                                            ; preds = %11519
  %11523 = load i32, ptr %1387, align 4
  %11524 = load i32, ptr %1386, align 4
  %11525 = icmp ne i32 %11524, 0
  %11526 = xor i1 %11525, true
  %11527 = zext i1 %11526 to i32
  %11528 = or i32 %11523, %11527
  %11529 = icmp ne i32 %11528, 0
  br i1 %11529, label %11530, label %11532

11530:                                            ; preds = %11522
  %11531 = load i32, ptr %1382, align 4
  store i32 %11531, ptr %1381, align 4
  br label %propagateFloat32NaN.exit79

11532:                                            ; preds = %11522
  br label %11533

11533:                                            ; preds = %11532, %11509
  %11534 = load i32, ptr %1382, align 4
  %11535 = shl i32 %11534, 1
  %11536 = load i32, ptr %1383, align 4
  %11537 = shl i32 %11536, 1
  %11538 = icmp ult i32 %11535, %11537
  br i1 %11538, label %11539, label %11541

11539:                                            ; preds = %11533
  %11540 = load i32, ptr %1383, align 4
  store i32 %11540, ptr %1381, align 4
  br label %propagateFloat32NaN.exit79

11541:                                            ; preds = %11533
  %11542 = load i32, ptr %1383, align 4
  %11543 = shl i32 %11542, 1
  %11544 = load i32, ptr %1382, align 4
  %11545 = shl i32 %11544, 1
  %11546 = icmp ult i32 %11543, %11545
  br i1 %11546, label %11547, label %11549

11547:                                            ; preds = %11541
  %11548 = load i32, ptr %1382, align 4
  store i32 %11548, ptr %1381, align 4
  br label %propagateFloat32NaN.exit79

11549:                                            ; preds = %11541
  %11550 = load i32, ptr %1382, align 4
  %11551 = load i32, ptr %1383, align 4
  %11552 = icmp ult i32 %11550, %11551
  br i1 %11552, label %11553, label %11555

11553:                                            ; preds = %11549
  %11554 = load i32, ptr %1382, align 4
  br label %11557

11555:                                            ; preds = %11549
  %11556 = load i32, ptr %1383, align 4
  br label %11557

11557:                                            ; preds = %11555, %11553
  %11558 = phi i32 [ %11554, %11553 ], [ %11556, %11555 ]
  store i32 %11558, ptr %1381, align 4
  br label %propagateFloat32NaN.exit79

11559:                                            ; preds = %11519
  %11560 = load i32, ptr %1383, align 4
  store i32 %11560, ptr %1381, align 4
  br label %propagateFloat32NaN.exit79

propagateFloat32NaN.exit79:                       ; preds = %11517, %11530, %11539, %11547, %11557, %11559
  %11561 = load i32, ptr %1381, align 4
  store i32 %11561, ptr %1419, align 4
  br label %subFloat32Sigs.exit74

11562:                                            ; preds = %11453
  %11563 = load i32, ptr %1420, align 4
  store i32 %11563, ptr %1419, align 4
  br label %subFloat32Sigs.exit74

11564:                                            ; preds = %11134
  %11565 = load i32, ptr %1424, align 4
  %11566 = icmp eq i32 %11565, 0
  br i1 %11566, label %11567, label %11570

11567:                                            ; preds = %11564
  %11568 = load i32, ptr %1429, align 4
  %11569 = add nsw i32 %11568, -1
  store i32 %11569, ptr %1429, align 4
  br label %11573

11570:                                            ; preds = %11564
  %11571 = load i32, ptr %1427, align 4
  %11572 = or i32 %11571, 1073741824
  store i32 %11572, ptr %1427, align 4
  br label %11573

11573:                                            ; preds = %11570, %11567
  %11574 = load i32, ptr %1427, align 4
  %11575 = load i32, ptr %1429, align 4
  store i32 %11574, ptr %1388, align 4
  store i32 %11575, ptr %1389, align 4
  store ptr %1427, ptr %1390, align 8
  %11576 = load i32, ptr %1389, align 4
  %11577 = icmp eq i32 %11576, 0
  br i1 %11577, label %11578, label %11580

11578:                                            ; preds = %11573
  %11579 = load i32, ptr %1388, align 4
  store i32 %11579, ptr %1391, align 4
  br label %shift32RightJamming.exit78

11580:                                            ; preds = %11573
  %11581 = load i32, ptr %1389, align 4
  %11582 = icmp slt i32 %11581, 32
  br i1 %11582, label %11583, label %11595

11583:                                            ; preds = %11580
  %11584 = load i32, ptr %1388, align 4
  %11585 = load i32, ptr %1389, align 4
  %11586 = lshr i32 %11584, %11585
  %11587 = load i32, ptr %1388, align 4
  %11588 = load i32, ptr %1389, align 4
  %11589 = sub nsw i32 0, %11588
  %11590 = and i32 %11589, 31
  %11591 = shl i32 %11587, %11590
  %11592 = icmp ne i32 %11591, 0
  %11593 = zext i1 %11592 to i32
  %11594 = or i32 %11586, %11593
  store i32 %11594, ptr %1391, align 4
  br label %11599

11595:                                            ; preds = %11580
  %11596 = load i32, ptr %1388, align 4
  %11597 = icmp ne i32 %11596, 0
  %11598 = zext i1 %11597 to i32
  store i32 %11598, ptr %1391, align 4
  br label %11599

11599:                                            ; preds = %11595, %11583
  br label %shift32RightJamming.exit78

shift32RightJamming.exit78:                       ; preds = %11578, %11599
  %11600 = load i32, ptr %1391, align 4
  %11601 = load ptr, ptr %1390, align 8
  store i32 %11600, ptr %11601, align 4
  %11602 = load i32, ptr %1426, align 4
  %11603 = or i32 %11602, 1073741824
  store i32 %11603, ptr %1426, align 4
  br label %11604

11604:                                            ; preds = %shift32RightJamming.exit78, %11269
  %11605 = load i32, ptr %1426, align 4
  %11606 = load i32, ptr %1427, align 4
  %11607 = sub i32 %11605, %11606
  store i32 %11607, ptr %1428, align 4
  %11608 = load i32, ptr %1423, align 4
  store i32 %11608, ptr %1425, align 4
  br label %11609

11609:                                            ; preds = %11604, %11446
  %11610 = load i32, ptr %1425, align 4
  %11611 = add nsw i32 %11610, -1
  store i32 %11611, ptr %1425, align 4
  %11612 = load i32, ptr %1422, align 4
  %11613 = load i32, ptr %1425, align 4
  %11614 = load i32, ptr %1428, align 4
  store i32 %11612, ptr %1415, align 4
  store i32 %11613, ptr %1416, align 4
  store i32 %11614, ptr %1417, align 4
  %11615 = load i32, ptr %1417, align 4
  store i32 %11615, ptr %1392, align 4
  store i32 0, ptr %1393, align 4
  %11616 = load i32, ptr %1392, align 4
  %11617 = icmp ult i32 %11616, 65536
  br i1 %11617, label %11618, label %11623

11618:                                            ; preds = %11609
  %11619 = load i32, ptr %1393, align 4
  %11620 = add nsw i32 %11619, 16
  store i32 %11620, ptr %1393, align 4
  %11621 = load i32, ptr %1392, align 4
  %11622 = shl i32 %11621, 16
  store i32 %11622, ptr %1392, align 4
  br label %11623

11623:                                            ; preds = %11618, %11609
  %11624 = load i32, ptr %1392, align 4
  %11625 = icmp ult i32 %11624, 16777216
  br i1 %11625, label %11626, label %countLeadingZeros32.exit77

11626:                                            ; preds = %11623
  %11627 = load i32, ptr %1393, align 4
  %11628 = add nsw i32 %11627, 8
  store i32 %11628, ptr %1393, align 4
  %11629 = load i32, ptr %1392, align 4
  %11630 = shl i32 %11629, 8
  store i32 %11630, ptr %1392, align 4
  br label %countLeadingZeros32.exit77

countLeadingZeros32.exit77:                       ; preds = %11623, %11626
  %11631 = load i32, ptr %1392, align 4
  %11632 = lshr i32 %11631, 24
  %11633 = zext i32 %11632 to i64
  %11634 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %11633
  %11635 = load i32, ptr %11634, align 4
  %11636 = load i32, ptr %1393, align 4
  %11637 = add nsw i32 %11636, %11635
  store i32 %11637, ptr %1393, align 4
  %11638 = load i32, ptr %1393, align 4
  %11639 = sub nsw i32 %11638, 1
  store i32 %11639, ptr %1418, align 4
  %11640 = load i32, ptr %1415, align 4
  %11641 = load i32, ptr %1416, align 4
  %11642 = load i32, ptr %1418, align 4
  %11643 = sub nsw i32 %11641, %11642
  %11644 = load i32, ptr %1417, align 4
  %11645 = load i32, ptr %1418, align 4
  %11646 = shl i32 %11644, %11645
  store i32 %11640, ptr %1407, align 4
  store i32 %11643, ptr %1408, align 4
  store i32 %11646, ptr %1409, align 4
  %11647 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %11647, ptr %1410, align 4
  %11648 = load i32, ptr %1410, align 4
  %11649 = icmp eq i32 %11648, 0
  %11650 = zext i1 %11649 to i32
  store i32 %11650, ptr %1411, align 4
  store i32 64, ptr %1412, align 4
  %11651 = load i32, ptr %1411, align 4
  %11652 = icmp ne i32 %11651, 0
  br i1 %11652, label %11672, label %11653

11653:                                            ; preds = %countLeadingZeros32.exit77
  %11654 = load i32, ptr %1410, align 4
  %11655 = icmp eq i32 %11654, 1
  br i1 %11655, label %11656, label %11657

11656:                                            ; preds = %11653
  store i32 0, ptr %1412, align 4
  br label %11671

11657:                                            ; preds = %11653
  store i32 127, ptr %1412, align 4
  %11658 = load i32, ptr %1407, align 4
  %11659 = icmp ne i32 %11658, 0
  br i1 %11659, label %11660, label %11665

11660:                                            ; preds = %11657
  %11661 = load i32, ptr %1410, align 4
  %11662 = icmp eq i32 %11661, 3
  br i1 %11662, label %11663, label %11664

11663:                                            ; preds = %11660
  store i32 0, ptr %1412, align 4
  br label %11664

11664:                                            ; preds = %11663, %11660
  br label %11670

11665:                                            ; preds = %11657
  %11666 = load i32, ptr %1410, align 4
  %11667 = icmp eq i32 %11666, 2
  br i1 %11667, label %11668, label %11669

11668:                                            ; preds = %11665
  store i32 0, ptr %1412, align 4
  br label %11669

11669:                                            ; preds = %11668, %11665
  br label %11670

11670:                                            ; preds = %11669, %11664
  br label %11671

11671:                                            ; preds = %11670, %11656
  br label %11672

11672:                                            ; preds = %11671, %countLeadingZeros32.exit77
  %11673 = load i32, ptr %1409, align 4
  %11674 = and i32 %11673, 127
  store i32 %11674, ptr %1413, align 4
  %11675 = load i32, ptr %1408, align 4
  %11676 = trunc i32 %11675 to i16
  %11677 = zext i16 %11676 to i32
  %11678 = icmp sle i32 253, %11677
  br i1 %11678, label %11679, label %11765

11679:                                            ; preds = %11672
  %11680 = load i32, ptr %1408, align 4
  %11681 = icmp slt i32 253, %11680
  br i1 %11681, label %11690, label %11682

11682:                                            ; preds = %11679
  %11683 = load i32, ptr %1408, align 4
  %11684 = icmp eq i32 %11683, 253
  br i1 %11684, label %11685, label %11706

11685:                                            ; preds = %11682
  %11686 = load i32, ptr %1409, align 4
  %11687 = load i32, ptr %1412, align 4
  %11688 = add i32 %11686, %11687
  %11689 = icmp slt i32 %11688, 0
  br i1 %11689, label %11690, label %11706

11690:                                            ; preds = %11685, %11679
  store i32 5, ptr %1394, align 4
  %11691 = load i32, ptr %1394, align 4
  %11692 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11693 = or i32 %11692, %11691
  store i32 %11693, ptr @movlite_inline_float_exception_flags, align 4
  %11694 = load i32, ptr %1407, align 4
  store i32 %11694, ptr %1395, align 4
  store i32 255, ptr %1396, align 4
  store i32 0, ptr %1397, align 4
  %11695 = load i32, ptr %1395, align 4
  %11696 = shl i32 %11695, 31
  %11697 = load i32, ptr %1396, align 4
  %11698 = shl i32 %11697, 23
  %11699 = add i32 %11696, %11698
  %11700 = load i32, ptr %1397, align 4
  %11701 = add i32 %11699, %11700
  %11702 = load i32, ptr %1412, align 4
  %11703 = icmp eq i32 %11702, 0
  %11704 = zext i1 %11703 to i32
  %11705 = sub i32 %11701, %11704
  store i32 %11705, ptr %1406, align 4
  br label %roundAndPackFloat32.exit75

11706:                                            ; preds = %11685, %11682
  %11707 = load i32, ptr %1408, align 4
  %11708 = icmp slt i32 %11707, 0
  br i1 %11708, label %11709, label %11764

11709:                                            ; preds = %11706
  %11710 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %11711 = icmp eq i32 %11710, 1
  br i1 %11711, label %11720, label %11712

11712:                                            ; preds = %11709
  %11713 = load i32, ptr %1408, align 4
  %11714 = icmp slt i32 %11713, -1
  br i1 %11714, label %11720, label %11715

11715:                                            ; preds = %11712
  %11716 = load i32, ptr %1409, align 4
  %11717 = load i32, ptr %1412, align 4
  %11718 = add i32 %11716, %11717
  %11719 = icmp ult i32 %11718, -2147483648
  br label %11720

11720:                                            ; preds = %11715, %11712, %11709
  %11721 = phi i1 [ true, %11712 ], [ true, %11709 ], [ %11719, %11715 ]
  %11722 = zext i1 %11721 to i32
  store i32 %11722, ptr %1414, align 4
  %11723 = load i32, ptr %1409, align 4
  %11724 = load i32, ptr %1408, align 4
  %11725 = sub nsw i32 0, %11724
  store i32 %11723, ptr %1398, align 4
  store i32 %11725, ptr %1399, align 4
  store ptr %1409, ptr %1400, align 8
  %11726 = load i32, ptr %1399, align 4
  %11727 = icmp eq i32 %11726, 0
  br i1 %11727, label %11728, label %11730

11728:                                            ; preds = %11720
  %11729 = load i32, ptr %1398, align 4
  store i32 %11729, ptr %1401, align 4
  br label %shift32RightJamming.exit76

11730:                                            ; preds = %11720
  %11731 = load i32, ptr %1399, align 4
  %11732 = icmp slt i32 %11731, 32
  br i1 %11732, label %11733, label %11745

11733:                                            ; preds = %11730
  %11734 = load i32, ptr %1398, align 4
  %11735 = load i32, ptr %1399, align 4
  %11736 = lshr i32 %11734, %11735
  %11737 = load i32, ptr %1398, align 4
  %11738 = load i32, ptr %1399, align 4
  %11739 = sub nsw i32 0, %11738
  %11740 = and i32 %11739, 31
  %11741 = shl i32 %11737, %11740
  %11742 = icmp ne i32 %11741, 0
  %11743 = zext i1 %11742 to i32
  %11744 = or i32 %11736, %11743
  store i32 %11744, ptr %1401, align 4
  br label %11749

11745:                                            ; preds = %11730
  %11746 = load i32, ptr %1398, align 4
  %11747 = icmp ne i32 %11746, 0
  %11748 = zext i1 %11747 to i32
  store i32 %11748, ptr %1401, align 4
  br label %11749

11749:                                            ; preds = %11745, %11733
  br label %shift32RightJamming.exit76

shift32RightJamming.exit76:                       ; preds = %11728, %11749
  %11750 = load i32, ptr %1401, align 4
  %11751 = load ptr, ptr %1400, align 8
  store i32 %11750, ptr %11751, align 4
  store i32 0, ptr %1408, align 4
  %11752 = load i32, ptr %1409, align 4
  %11753 = and i32 %11752, 127
  store i32 %11753, ptr %1413, align 4
  %11754 = load i32, ptr %1414, align 4
  %11755 = icmp ne i32 %11754, 0
  br i1 %11755, label %11756, label %11763

11756:                                            ; preds = %shift32RightJamming.exit76
  %11757 = load i32, ptr %1413, align 4
  %11758 = icmp ne i32 %11757, 0
  br i1 %11758, label %11759, label %11763

11759:                                            ; preds = %11756
  store i32 2, ptr %1402, align 4
  %11760 = load i32, ptr %1402, align 4
  %11761 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11762 = or i32 %11761, %11760
  store i32 %11762, ptr @movlite_inline_float_exception_flags, align 4
  br label %11763

11763:                                            ; preds = %11759, %11756, %shift32RightJamming.exit76
  br label %11764

11764:                                            ; preds = %11763, %11706
  br label %11765

11765:                                            ; preds = %11764, %11672
  %11766 = load i32, ptr %1413, align 4
  %11767 = icmp ne i32 %11766, 0
  br i1 %11767, label %11768, label %11771

11768:                                            ; preds = %11765
  %11769 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11770 = or i32 %11769, 1
  store i32 %11770, ptr @movlite_inline_float_exception_flags, align 4
  br label %11771

11771:                                            ; preds = %11768, %11765
  %11772 = load i32, ptr %1409, align 4
  %11773 = load i32, ptr %1412, align 4
  %11774 = add i32 %11772, %11773
  %11775 = lshr i32 %11774, 7
  store i32 %11775, ptr %1409, align 4
  %11776 = load i32, ptr %1413, align 4
  %11777 = xor i32 %11776, 64
  %11778 = icmp eq i32 %11777, 0
  %11779 = zext i1 %11778 to i32
  %11780 = load i32, ptr %1411, align 4
  %11781 = and i32 %11779, %11780
  %11782 = xor i32 %11781, -1
  %11783 = load i32, ptr %1409, align 4
  %11784 = and i32 %11783, %11782
  store i32 %11784, ptr %1409, align 4
  %11785 = load i32, ptr %1409, align 4
  %11786 = icmp eq i32 %11785, 0
  br i1 %11786, label %11787, label %11788

11787:                                            ; preds = %11771
  store i32 0, ptr %1408, align 4
  br label %11788

11788:                                            ; preds = %11787, %11771
  %11789 = load i32, ptr %1407, align 4
  %11790 = load i32, ptr %1408, align 4
  %11791 = load i32, ptr %1409, align 4
  store i32 %11789, ptr %1403, align 4
  store i32 %11790, ptr %1404, align 4
  store i32 %11791, ptr %1405, align 4
  %11792 = load i32, ptr %1403, align 4
  %11793 = shl i32 %11792, 31
  %11794 = load i32, ptr %1404, align 4
  %11795 = shl i32 %11794, 23
  %11796 = add i32 %11793, %11795
  %11797 = load i32, ptr %1405, align 4
  %11798 = add i32 %11796, %11797
  store i32 %11798, ptr %1406, align 4
  br label %roundAndPackFloat32.exit75

roundAndPackFloat32.exit75:                       ; preds = %11690, %11788
  %11799 = load i32, ptr %1406, align 4
  store i32 %11799, ptr %1419, align 4
  br label %subFloat32Sigs.exit74

subFloat32Sigs.exit74:                            ; preds = %propagateFloat32NaN.exit86, %11257, %11275, %propagateFloat32NaN.exit83, %11395, %propagateFloat32NaN.exit79, %11562, %roundAndPackFloat32.exit75
  %11800 = load i32, ptr %1419, align 4
  store i32 %11800, ptr %1430, align 4
  br label %float32_add.exit73

float32_add.exit73:                               ; preds = %addFloat32Sigs.exit89, %subFloat32Sigs.exit74
  %11801 = load i32, ptr %1430, align 4
  %11802 = bitcast i32 %11801 to float
  store float %11802, ptr %2025, align 4
  %11803 = load float, ptr %2026, align 4
  %11804 = load float, ptr %2027, align 4
  %11805 = bitcast float %11803 to i32
  %11806 = bitcast float %11804 to i32
  store i32 %11805, ptr %1617, align 4
  store i32 %11806, ptr %1618, align 4
  %11807 = load i32, ptr %1617, align 4
  store i32 %11807, ptr %1435, align 4
  %11808 = load i32, ptr %1435, align 4
  %11809 = lshr i32 %11808, 31
  store i32 %11809, ptr %1619, align 4
  %11810 = load i32, ptr %1618, align 4
  store i32 %11810, ptr %1436, align 4
  %11811 = load i32, ptr %1436, align 4
  %11812 = lshr i32 %11811, 31
  store i32 %11812, ptr %1620, align 4
  %11813 = load i32, ptr %1619, align 4
  %11814 = load i32, ptr %1620, align 4
  %11815 = icmp eq i32 %11813, %11814
  br i1 %11815, label %11816, label %12510

11816:                                            ; preds = %float32_add.exit73
  %11817 = load i32, ptr %1617, align 4
  %11818 = load i32, ptr %1618, align 4
  %11819 = load i32, ptr %1619, align 4
  store i32 %11817, ptr %1520, align 4
  store i32 %11818, ptr %1521, align 4
  store i32 %11819, ptr %1522, align 4
  %11820 = load i32, ptr %1520, align 4
  store i32 %11820, ptr %1437, align 4
  %11821 = load i32, ptr %1437, align 4
  %11822 = and i32 %11821, 8388607
  store i32 %11822, ptr %1526, align 4
  %11823 = load i32, ptr %1520, align 4
  store i32 %11823, ptr %1438, align 4
  %11824 = load i32, ptr %1438, align 4
  %11825 = lshr i32 %11824, 23
  %11826 = and i32 %11825, 255
  store i32 %11826, ptr %1523, align 4
  %11827 = load i32, ptr %1521, align 4
  store i32 %11827, ptr %1439, align 4
  %11828 = load i32, ptr %1439, align 4
  %11829 = and i32 %11828, 8388607
  store i32 %11829, ptr %1527, align 4
  %11830 = load i32, ptr %1521, align 4
  store i32 %11830, ptr %1440, align 4
  %11831 = load i32, ptr %1440, align 4
  %11832 = lshr i32 %11831, 23
  %11833 = and i32 %11832, 255
  store i32 %11833, ptr %1524, align 4
  %11834 = load i32, ptr %1523, align 4
  %11835 = load i32, ptr %1524, align 4
  %11836 = sub nsw i32 %11834, %11835
  store i32 %11836, ptr %1529, align 4
  %11837 = load i32, ptr %1526, align 4
  %11838 = shl i32 %11837, 7
  store i32 %11838, ptr %1526, align 4
  %11839 = load i32, ptr %1527, align 4
  %11840 = shl i32 %11839, 7
  store i32 %11840, ptr %1527, align 4
  %11841 = load i32, ptr %1529, align 4
  %11842 = icmp slt i32 0, %11841
  br i1 %11842, label %11843, label %11846

11843:                                            ; preds = %11816
  %11844 = load i32, ptr %1523, align 4
  %11845 = icmp eq i32 %11844, 255
  br i1 %11845, label %12162, label %12273

11846:                                            ; preds = %11816
  %11847 = load i32, ptr %1529, align 4
  %11848 = icmp slt i32 %11847, 0
  br i1 %11848, label %11849, label %11852

11849:                                            ; preds = %11846
  %11850 = load i32, ptr %1524, align 4
  %11851 = icmp eq i32 %11850, 255
  br i1 %11851, label %11995, label %12114

11852:                                            ; preds = %11846
  %11853 = load i32, ptr %1523, align 4
  %11854 = icmp eq i32 %11853, 255
  br i1 %11854, label %11855, label %11970

11855:                                            ; preds = %11852
  %11856 = load i32, ptr %1526, align 4
  %11857 = load i32, ptr %1527, align 4
  %11858 = or i32 %11856, %11857
  %11859 = icmp ne i32 %11858, 0
  br i1 %11859, label %11860, label %11966

11860:                                            ; preds = %11855
  %11861 = load i32, ptr %1520, align 4
  %11862 = load i32, ptr %1521, align 4
  store i32 %11861, ptr %1447, align 4
  store i32 %11862, ptr %1448, align 4
  %11863 = load i32, ptr %1447, align 4
  store i32 %11863, ptr %1441, align 4
  %11864 = load i32, ptr %1441, align 4
  %11865 = shl i32 %11864, 1
  %11866 = icmp ult i32 -16777216, %11865
  %11867 = zext i1 %11866 to i32
  store i32 %11867, ptr %1449, align 4
  %11868 = load i32, ptr %1447, align 4
  store i32 %11868, ptr %1442, align 4
  %11869 = load i32, ptr %1442, align 4
  %11870 = lshr i32 %11869, 22
  %11871 = and i32 %11870, 511
  %11872 = icmp eq i32 %11871, 510
  br i1 %11872, label %11873, label %float32_is_signaling_nan.exit72

11873:                                            ; preds = %11860
  %11874 = load i32, ptr %1442, align 4
  %11875 = and i32 %11874, 4194303
  %11876 = icmp ne i32 %11875, 0
  br label %float32_is_signaling_nan.exit72

float32_is_signaling_nan.exit72:                  ; preds = %11860, %11873
  %11877 = phi i1 [ false, %11860 ], [ %11876, %11873 ]
  %11878 = zext i1 %11877 to i32
  store i32 %11878, ptr %1450, align 4
  %11879 = load i32, ptr %1448, align 4
  store i32 %11879, ptr %1443, align 4
  %11880 = load i32, ptr %1443, align 4
  %11881 = shl i32 %11880, 1
  %11882 = icmp ult i32 -16777216, %11881
  %11883 = zext i1 %11882 to i32
  store i32 %11883, ptr %1451, align 4
  %11884 = load i32, ptr %1448, align 4
  store i32 %11884, ptr %1444, align 4
  %11885 = load i32, ptr %1444, align 4
  %11886 = lshr i32 %11885, 22
  %11887 = and i32 %11886, 511
  %11888 = icmp eq i32 %11887, 510
  br i1 %11888, label %11889, label %float32_is_signaling_nan.exit71

11889:                                            ; preds = %float32_is_signaling_nan.exit72
  %11890 = load i32, ptr %1444, align 4
  %11891 = and i32 %11890, 4194303
  %11892 = icmp ne i32 %11891, 0
  br label %float32_is_signaling_nan.exit71

float32_is_signaling_nan.exit71:                  ; preds = %float32_is_signaling_nan.exit72, %11889
  %11893 = phi i1 [ false, %float32_is_signaling_nan.exit72 ], [ %11892, %11889 ]
  %11894 = zext i1 %11893 to i32
  store i32 %11894, ptr %1452, align 4
  %11895 = load i32, ptr %1447, align 4
  %11896 = or i32 %11895, 4194304
  store i32 %11896, ptr %1447, align 4
  %11897 = load i32, ptr %1448, align 4
  %11898 = or i32 %11897, 4194304
  store i32 %11898, ptr %1448, align 4
  %11899 = load i32, ptr %1450, align 4
  %11900 = load i32, ptr %1452, align 4
  %11901 = or i32 %11899, %11900
  %11902 = icmp ne i32 %11901, 0
  br i1 %11902, label %11903, label %11907

11903:                                            ; preds = %float32_is_signaling_nan.exit71
  store i32 16, ptr %1445, align 4
  %11904 = load i32, ptr %1445, align 4
  %11905 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11906 = or i32 %11905, %11904
  store i32 %11906, ptr @movlite_inline_float_exception_flags, align 4
  br label %11907

11907:                                            ; preds = %11903, %float32_is_signaling_nan.exit71
  %11908 = load i32, ptr %1450, align 4
  %11909 = icmp ne i32 %11908, 0
  br i1 %11909, label %11910, label %11923

11910:                                            ; preds = %11907
  %11911 = load i32, ptr %1452, align 4
  %11912 = icmp ne i32 %11911, 0
  br i1 %11912, label %11913, label %11914

11913:                                            ; preds = %11910
  br label %11937

11914:                                            ; preds = %11910
  %11915 = load i32, ptr %1451, align 4
  %11916 = icmp ne i32 %11915, 0
  br i1 %11916, label %11917, label %11919

11917:                                            ; preds = %11914
  %11918 = load i32, ptr %1448, align 4
  br label %11921

11919:                                            ; preds = %11914
  %11920 = load i32, ptr %1447, align 4
  br label %11921

11921:                                            ; preds = %11919, %11917
  %11922 = phi i32 [ %11918, %11917 ], [ %11920, %11919 ]
  store i32 %11922, ptr %1446, align 4
  br label %propagateFloat32NaN.exit70

11923:                                            ; preds = %11907
  %11924 = load i32, ptr %1449, align 4
  %11925 = icmp ne i32 %11924, 0
  br i1 %11925, label %11926, label %11963

11926:                                            ; preds = %11923
  %11927 = load i32, ptr %1452, align 4
  %11928 = load i32, ptr %1451, align 4
  %11929 = icmp ne i32 %11928, 0
  %11930 = xor i1 %11929, true
  %11931 = zext i1 %11930 to i32
  %11932 = or i32 %11927, %11931
  %11933 = icmp ne i32 %11932, 0
  br i1 %11933, label %11934, label %11936

11934:                                            ; preds = %11926
  %11935 = load i32, ptr %1447, align 4
  store i32 %11935, ptr %1446, align 4
  br label %propagateFloat32NaN.exit70

11936:                                            ; preds = %11926
  br label %11937

11937:                                            ; preds = %11936, %11913
  %11938 = load i32, ptr %1447, align 4
  %11939 = shl i32 %11938, 1
  %11940 = load i32, ptr %1448, align 4
  %11941 = shl i32 %11940, 1
  %11942 = icmp ult i32 %11939, %11941
  br i1 %11942, label %11943, label %11945

11943:                                            ; preds = %11937
  %11944 = load i32, ptr %1448, align 4
  store i32 %11944, ptr %1446, align 4
  br label %propagateFloat32NaN.exit70

11945:                                            ; preds = %11937
  %11946 = load i32, ptr %1448, align 4
  %11947 = shl i32 %11946, 1
  %11948 = load i32, ptr %1447, align 4
  %11949 = shl i32 %11948, 1
  %11950 = icmp ult i32 %11947, %11949
  br i1 %11950, label %11951, label %11953

11951:                                            ; preds = %11945
  %11952 = load i32, ptr %1447, align 4
  store i32 %11952, ptr %1446, align 4
  br label %propagateFloat32NaN.exit70

11953:                                            ; preds = %11945
  %11954 = load i32, ptr %1447, align 4
  %11955 = load i32, ptr %1448, align 4
  %11956 = icmp ult i32 %11954, %11955
  br i1 %11956, label %11957, label %11959

11957:                                            ; preds = %11953
  %11958 = load i32, ptr %1447, align 4
  br label %11961

11959:                                            ; preds = %11953
  %11960 = load i32, ptr %1448, align 4
  br label %11961

11961:                                            ; preds = %11959, %11957
  %11962 = phi i32 [ %11958, %11957 ], [ %11960, %11959 ]
  store i32 %11962, ptr %1446, align 4
  br label %propagateFloat32NaN.exit70

11963:                                            ; preds = %11923
  %11964 = load i32, ptr %1448, align 4
  store i32 %11964, ptr %1446, align 4
  br label %propagateFloat32NaN.exit70

propagateFloat32NaN.exit70:                       ; preds = %11921, %11934, %11943, %11951, %11961, %11963
  %11965 = load i32, ptr %1446, align 4
  store i32 %11965, ptr %1519, align 4
  br label %subFloat32Sigs.exit58

11966:                                            ; preds = %11855
  store i32 16, ptr %1453, align 4
  %11967 = load i32, ptr %1453, align 4
  %11968 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %11969 = or i32 %11968, %11967
  store i32 %11969, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1519, align 4
  br label %subFloat32Sigs.exit58

11970:                                            ; preds = %11852
  %11971 = load i32, ptr %1523, align 4
  %11972 = icmp eq i32 %11971, 0
  br i1 %11972, label %11973, label %11974

11973:                                            ; preds = %11970
  store i32 1, ptr %1523, align 4
  store i32 1, ptr %1524, align 4
  br label %11974

11974:                                            ; preds = %11973, %11970
  %11975 = load i32, ptr %1527, align 4
  %11976 = load i32, ptr %1526, align 4
  %11977 = icmp ult i32 %11975, %11976
  br i1 %11977, label %11978, label %11979

11978:                                            ; preds = %11974
  br label %12313

11979:                                            ; preds = %11974
  %11980 = load i32, ptr %1526, align 4
  %11981 = load i32, ptr %1527, align 4
  %11982 = icmp ult i32 %11980, %11981
  br i1 %11982, label %11983, label %11984

11983:                                            ; preds = %11979
  br label %12155

11984:                                            ; preds = %11979
  %11985 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  %11986 = icmp eq i32 %11985, 2
  %11987 = zext i1 %11986 to i32
  store i32 %11987, ptr %1454, align 4
  store i32 0, ptr %1455, align 4
  store i32 0, ptr %1456, align 4
  %11988 = load i32, ptr %1454, align 4
  %11989 = shl i32 %11988, 31
  %11990 = load i32, ptr %1455, align 4
  %11991 = shl i32 %11990, 23
  %11992 = add i32 %11989, %11991
  %11993 = load i32, ptr %1456, align 4
  %11994 = add i32 %11992, %11993
  store i32 %11994, ptr %1519, align 4
  br label %subFloat32Sigs.exit58

11995:                                            ; preds = %11849
  %11996 = load i32, ptr %1527, align 4
  %11997 = icmp ne i32 %11996, 0
  br i1 %11997, label %11998, label %12104

11998:                                            ; preds = %11995
  %11999 = load i32, ptr %1520, align 4
  %12000 = load i32, ptr %1521, align 4
  store i32 %11999, ptr %1463, align 4
  store i32 %12000, ptr %1464, align 4
  %12001 = load i32, ptr %1463, align 4
  store i32 %12001, ptr %1457, align 4
  %12002 = load i32, ptr %1457, align 4
  %12003 = shl i32 %12002, 1
  %12004 = icmp ult i32 -16777216, %12003
  %12005 = zext i1 %12004 to i32
  store i32 %12005, ptr %1465, align 4
  %12006 = load i32, ptr %1463, align 4
  store i32 %12006, ptr %1458, align 4
  %12007 = load i32, ptr %1458, align 4
  %12008 = lshr i32 %12007, 22
  %12009 = and i32 %12008, 511
  %12010 = icmp eq i32 %12009, 510
  br i1 %12010, label %12011, label %float32_is_signaling_nan.exit69

12011:                                            ; preds = %11998
  %12012 = load i32, ptr %1458, align 4
  %12013 = and i32 %12012, 4194303
  %12014 = icmp ne i32 %12013, 0
  br label %float32_is_signaling_nan.exit69

float32_is_signaling_nan.exit69:                  ; preds = %11998, %12011
  %12015 = phi i1 [ false, %11998 ], [ %12014, %12011 ]
  %12016 = zext i1 %12015 to i32
  store i32 %12016, ptr %1466, align 4
  %12017 = load i32, ptr %1464, align 4
  store i32 %12017, ptr %1459, align 4
  %12018 = load i32, ptr %1459, align 4
  %12019 = shl i32 %12018, 1
  %12020 = icmp ult i32 -16777216, %12019
  %12021 = zext i1 %12020 to i32
  store i32 %12021, ptr %1467, align 4
  %12022 = load i32, ptr %1464, align 4
  store i32 %12022, ptr %1460, align 4
  %12023 = load i32, ptr %1460, align 4
  %12024 = lshr i32 %12023, 22
  %12025 = and i32 %12024, 511
  %12026 = icmp eq i32 %12025, 510
  br i1 %12026, label %12027, label %float32_is_signaling_nan.exit68

12027:                                            ; preds = %float32_is_signaling_nan.exit69
  %12028 = load i32, ptr %1460, align 4
  %12029 = and i32 %12028, 4194303
  %12030 = icmp ne i32 %12029, 0
  br label %float32_is_signaling_nan.exit68

float32_is_signaling_nan.exit68:                  ; preds = %float32_is_signaling_nan.exit69, %12027
  %12031 = phi i1 [ false, %float32_is_signaling_nan.exit69 ], [ %12030, %12027 ]
  %12032 = zext i1 %12031 to i32
  store i32 %12032, ptr %1468, align 4
  %12033 = load i32, ptr %1463, align 4
  %12034 = or i32 %12033, 4194304
  store i32 %12034, ptr %1463, align 4
  %12035 = load i32, ptr %1464, align 4
  %12036 = or i32 %12035, 4194304
  store i32 %12036, ptr %1464, align 4
  %12037 = load i32, ptr %1466, align 4
  %12038 = load i32, ptr %1468, align 4
  %12039 = or i32 %12037, %12038
  %12040 = icmp ne i32 %12039, 0
  br i1 %12040, label %12041, label %12045

12041:                                            ; preds = %float32_is_signaling_nan.exit68
  store i32 16, ptr %1461, align 4
  %12042 = load i32, ptr %1461, align 4
  %12043 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %12044 = or i32 %12043, %12042
  store i32 %12044, ptr @movlite_inline_float_exception_flags, align 4
  br label %12045

12045:                                            ; preds = %12041, %float32_is_signaling_nan.exit68
  %12046 = load i32, ptr %1466, align 4
  %12047 = icmp ne i32 %12046, 0
  br i1 %12047, label %12048, label %12061

12048:                                            ; preds = %12045
  %12049 = load i32, ptr %1468, align 4
  %12050 = icmp ne i32 %12049, 0
  br i1 %12050, label %12051, label %12052

12051:                                            ; preds = %12048
  br label %12075

12052:                                            ; preds = %12048
  %12053 = load i32, ptr %1467, align 4
  %12054 = icmp ne i32 %12053, 0
  br i1 %12054, label %12055, label %12057

12055:                                            ; preds = %12052
  %12056 = load i32, ptr %1464, align 4
  br label %12059

12057:                                            ; preds = %12052
  %12058 = load i32, ptr %1463, align 4
  br label %12059

12059:                                            ; preds = %12057, %12055
  %12060 = phi i32 [ %12056, %12055 ], [ %12058, %12057 ]
  store i32 %12060, ptr %1462, align 4
  br label %propagateFloat32NaN.exit67

12061:                                            ; preds = %12045
  %12062 = load i32, ptr %1465, align 4
  %12063 = icmp ne i32 %12062, 0
  br i1 %12063, label %12064, label %12101

12064:                                            ; preds = %12061
  %12065 = load i32, ptr %1468, align 4
  %12066 = load i32, ptr %1467, align 4
  %12067 = icmp ne i32 %12066, 0
  %12068 = xor i1 %12067, true
  %12069 = zext i1 %12068 to i32
  %12070 = or i32 %12065, %12069
  %12071 = icmp ne i32 %12070, 0
  br i1 %12071, label %12072, label %12074

12072:                                            ; preds = %12064
  %12073 = load i32, ptr %1463, align 4
  store i32 %12073, ptr %1462, align 4
  br label %propagateFloat32NaN.exit67

12074:                                            ; preds = %12064
  br label %12075

12075:                                            ; preds = %12074, %12051
  %12076 = load i32, ptr %1463, align 4
  %12077 = shl i32 %12076, 1
  %12078 = load i32, ptr %1464, align 4
  %12079 = shl i32 %12078, 1
  %12080 = icmp ult i32 %12077, %12079
  br i1 %12080, label %12081, label %12083

12081:                                            ; preds = %12075
  %12082 = load i32, ptr %1464, align 4
  store i32 %12082, ptr %1462, align 4
  br label %propagateFloat32NaN.exit67

12083:                                            ; preds = %12075
  %12084 = load i32, ptr %1464, align 4
  %12085 = shl i32 %12084, 1
  %12086 = load i32, ptr %1463, align 4
  %12087 = shl i32 %12086, 1
  %12088 = icmp ult i32 %12085, %12087
  br i1 %12088, label %12089, label %12091

12089:                                            ; preds = %12083
  %12090 = load i32, ptr %1463, align 4
  store i32 %12090, ptr %1462, align 4
  br label %propagateFloat32NaN.exit67

12091:                                            ; preds = %12083
  %12092 = load i32, ptr %1463, align 4
  %12093 = load i32, ptr %1464, align 4
  %12094 = icmp ult i32 %12092, %12093
  br i1 %12094, label %12095, label %12097

12095:                                            ; preds = %12091
  %12096 = load i32, ptr %1463, align 4
  br label %12099

12097:                                            ; preds = %12091
  %12098 = load i32, ptr %1464, align 4
  br label %12099

12099:                                            ; preds = %12097, %12095
  %12100 = phi i32 [ %12096, %12095 ], [ %12098, %12097 ]
  store i32 %12100, ptr %1462, align 4
  br label %propagateFloat32NaN.exit67

12101:                                            ; preds = %12061
  %12102 = load i32, ptr %1464, align 4
  store i32 %12102, ptr %1462, align 4
  br label %propagateFloat32NaN.exit67

propagateFloat32NaN.exit67:                       ; preds = %12059, %12072, %12081, %12089, %12099, %12101
  %12103 = load i32, ptr %1462, align 4
  store i32 %12103, ptr %1519, align 4
  br label %subFloat32Sigs.exit58

12104:                                            ; preds = %11995
  %12105 = load i32, ptr %1522, align 4
  %12106 = xor i32 %12105, 1
  store i32 %12106, ptr %1469, align 4
  store i32 255, ptr %1470, align 4
  store i32 0, ptr %1471, align 4
  %12107 = load i32, ptr %1469, align 4
  %12108 = shl i32 %12107, 31
  %12109 = load i32, ptr %1470, align 4
  %12110 = shl i32 %12109, 23
  %12111 = add i32 %12108, %12110
  %12112 = load i32, ptr %1471, align 4
  %12113 = add i32 %12111, %12112
  store i32 %12113, ptr %1519, align 4
  br label %subFloat32Sigs.exit58

12114:                                            ; preds = %11849
  %12115 = load i32, ptr %1523, align 4
  %12116 = icmp eq i32 %12115, 0
  br i1 %12116, label %12117, label %12120

12117:                                            ; preds = %12114
  %12118 = load i32, ptr %1529, align 4
  %12119 = add nsw i32 %12118, 1
  store i32 %12119, ptr %1529, align 4
  br label %12123

12120:                                            ; preds = %12114
  %12121 = load i32, ptr %1526, align 4
  %12122 = or i32 %12121, 1073741824
  store i32 %12122, ptr %1526, align 4
  br label %12123

12123:                                            ; preds = %12120, %12117
  %12124 = load i32, ptr %1526, align 4
  %12125 = load i32, ptr %1529, align 4
  %12126 = sub nsw i32 0, %12125
  store i32 %12124, ptr %1472, align 4
  store i32 %12126, ptr %1473, align 4
  store ptr %1526, ptr %1474, align 8
  %12127 = load i32, ptr %1473, align 4
  %12128 = icmp eq i32 %12127, 0
  br i1 %12128, label %12129, label %12131

12129:                                            ; preds = %12123
  %12130 = load i32, ptr %1472, align 4
  store i32 %12130, ptr %1475, align 4
  br label %shift32RightJamming.exit66

12131:                                            ; preds = %12123
  %12132 = load i32, ptr %1473, align 4
  %12133 = icmp slt i32 %12132, 32
  br i1 %12133, label %12134, label %12146

12134:                                            ; preds = %12131
  %12135 = load i32, ptr %1472, align 4
  %12136 = load i32, ptr %1473, align 4
  %12137 = lshr i32 %12135, %12136
  %12138 = load i32, ptr %1472, align 4
  %12139 = load i32, ptr %1473, align 4
  %12140 = sub nsw i32 0, %12139
  %12141 = and i32 %12140, 31
  %12142 = shl i32 %12138, %12141
  %12143 = icmp ne i32 %12142, 0
  %12144 = zext i1 %12143 to i32
  %12145 = or i32 %12137, %12144
  store i32 %12145, ptr %1475, align 4
  br label %12150

12146:                                            ; preds = %12131
  %12147 = load i32, ptr %1472, align 4
  %12148 = icmp ne i32 %12147, 0
  %12149 = zext i1 %12148 to i32
  store i32 %12149, ptr %1475, align 4
  br label %12150

12150:                                            ; preds = %12146, %12134
  br label %shift32RightJamming.exit66

shift32RightJamming.exit66:                       ; preds = %12129, %12150
  %12151 = load i32, ptr %1475, align 4
  %12152 = load ptr, ptr %1474, align 8
  store i32 %12151, ptr %12152, align 4
  %12153 = load i32, ptr %1527, align 4
  %12154 = or i32 %12153, 1073741824
  store i32 %12154, ptr %1527, align 4
  br label %12155

12155:                                            ; preds = %shift32RightJamming.exit66, %11983
  %12156 = load i32, ptr %1527, align 4
  %12157 = load i32, ptr %1526, align 4
  %12158 = sub i32 %12156, %12157
  store i32 %12158, ptr %1528, align 4
  %12159 = load i32, ptr %1524, align 4
  store i32 %12159, ptr %1525, align 4
  %12160 = load i32, ptr %1522, align 4
  %12161 = xor i32 %12160, 1
  store i32 %12161, ptr %1522, align 4
  br label %12318

12162:                                            ; preds = %11843
  %12163 = load i32, ptr %1526, align 4
  %12164 = icmp ne i32 %12163, 0
  br i1 %12164, label %12165, label %12271

12165:                                            ; preds = %12162
  %12166 = load i32, ptr %1520, align 4
  %12167 = load i32, ptr %1521, align 4
  store i32 %12166, ptr %1482, align 4
  store i32 %12167, ptr %1483, align 4
  %12168 = load i32, ptr %1482, align 4
  store i32 %12168, ptr %1476, align 4
  %12169 = load i32, ptr %1476, align 4
  %12170 = shl i32 %12169, 1
  %12171 = icmp ult i32 -16777216, %12170
  %12172 = zext i1 %12171 to i32
  store i32 %12172, ptr %1484, align 4
  %12173 = load i32, ptr %1482, align 4
  store i32 %12173, ptr %1477, align 4
  %12174 = load i32, ptr %1477, align 4
  %12175 = lshr i32 %12174, 22
  %12176 = and i32 %12175, 511
  %12177 = icmp eq i32 %12176, 510
  br i1 %12177, label %12178, label %float32_is_signaling_nan.exit65

12178:                                            ; preds = %12165
  %12179 = load i32, ptr %1477, align 4
  %12180 = and i32 %12179, 4194303
  %12181 = icmp ne i32 %12180, 0
  br label %float32_is_signaling_nan.exit65

float32_is_signaling_nan.exit65:                  ; preds = %12165, %12178
  %12182 = phi i1 [ false, %12165 ], [ %12181, %12178 ]
  %12183 = zext i1 %12182 to i32
  store i32 %12183, ptr %1485, align 4
  %12184 = load i32, ptr %1483, align 4
  store i32 %12184, ptr %1478, align 4
  %12185 = load i32, ptr %1478, align 4
  %12186 = shl i32 %12185, 1
  %12187 = icmp ult i32 -16777216, %12186
  %12188 = zext i1 %12187 to i32
  store i32 %12188, ptr %1486, align 4
  %12189 = load i32, ptr %1483, align 4
  store i32 %12189, ptr %1479, align 4
  %12190 = load i32, ptr %1479, align 4
  %12191 = lshr i32 %12190, 22
  %12192 = and i32 %12191, 511
  %12193 = icmp eq i32 %12192, 510
  br i1 %12193, label %12194, label %float32_is_signaling_nan.exit64

12194:                                            ; preds = %float32_is_signaling_nan.exit65
  %12195 = load i32, ptr %1479, align 4
  %12196 = and i32 %12195, 4194303
  %12197 = icmp ne i32 %12196, 0
  br label %float32_is_signaling_nan.exit64

float32_is_signaling_nan.exit64:                  ; preds = %float32_is_signaling_nan.exit65, %12194
  %12198 = phi i1 [ false, %float32_is_signaling_nan.exit65 ], [ %12197, %12194 ]
  %12199 = zext i1 %12198 to i32
  store i32 %12199, ptr %1487, align 4
  %12200 = load i32, ptr %1482, align 4
  %12201 = or i32 %12200, 4194304
  store i32 %12201, ptr %1482, align 4
  %12202 = load i32, ptr %1483, align 4
  %12203 = or i32 %12202, 4194304
  store i32 %12203, ptr %1483, align 4
  %12204 = load i32, ptr %1485, align 4
  %12205 = load i32, ptr %1487, align 4
  %12206 = or i32 %12204, %12205
  %12207 = icmp ne i32 %12206, 0
  br i1 %12207, label %12208, label %12212

12208:                                            ; preds = %float32_is_signaling_nan.exit64
  store i32 16, ptr %1480, align 4
  %12209 = load i32, ptr %1480, align 4
  %12210 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %12211 = or i32 %12210, %12209
  store i32 %12211, ptr @movlite_inline_float_exception_flags, align 4
  br label %12212

12212:                                            ; preds = %12208, %float32_is_signaling_nan.exit64
  %12213 = load i32, ptr %1485, align 4
  %12214 = icmp ne i32 %12213, 0
  br i1 %12214, label %12215, label %12228

12215:                                            ; preds = %12212
  %12216 = load i32, ptr %1487, align 4
  %12217 = icmp ne i32 %12216, 0
  br i1 %12217, label %12218, label %12219

12218:                                            ; preds = %12215
  br label %12242

12219:                                            ; preds = %12215
  %12220 = load i32, ptr %1486, align 4
  %12221 = icmp ne i32 %12220, 0
  br i1 %12221, label %12222, label %12224

12222:                                            ; preds = %12219
  %12223 = load i32, ptr %1483, align 4
  br label %12226

12224:                                            ; preds = %12219
  %12225 = load i32, ptr %1482, align 4
  br label %12226

12226:                                            ; preds = %12224, %12222
  %12227 = phi i32 [ %12223, %12222 ], [ %12225, %12224 ]
  store i32 %12227, ptr %1481, align 4
  br label %propagateFloat32NaN.exit63

12228:                                            ; preds = %12212
  %12229 = load i32, ptr %1484, align 4
  %12230 = icmp ne i32 %12229, 0
  br i1 %12230, label %12231, label %12268

12231:                                            ; preds = %12228
  %12232 = load i32, ptr %1487, align 4
  %12233 = load i32, ptr %1486, align 4
  %12234 = icmp ne i32 %12233, 0
  %12235 = xor i1 %12234, true
  %12236 = zext i1 %12235 to i32
  %12237 = or i32 %12232, %12236
  %12238 = icmp ne i32 %12237, 0
  br i1 %12238, label %12239, label %12241

12239:                                            ; preds = %12231
  %12240 = load i32, ptr %1482, align 4
  store i32 %12240, ptr %1481, align 4
  br label %propagateFloat32NaN.exit63

12241:                                            ; preds = %12231
  br label %12242

12242:                                            ; preds = %12241, %12218
  %12243 = load i32, ptr %1482, align 4
  %12244 = shl i32 %12243, 1
  %12245 = load i32, ptr %1483, align 4
  %12246 = shl i32 %12245, 1
  %12247 = icmp ult i32 %12244, %12246
  br i1 %12247, label %12248, label %12250

12248:                                            ; preds = %12242
  %12249 = load i32, ptr %1483, align 4
  store i32 %12249, ptr %1481, align 4
  br label %propagateFloat32NaN.exit63

12250:                                            ; preds = %12242
  %12251 = load i32, ptr %1483, align 4
  %12252 = shl i32 %12251, 1
  %12253 = load i32, ptr %1482, align 4
  %12254 = shl i32 %12253, 1
  %12255 = icmp ult i32 %12252, %12254
  br i1 %12255, label %12256, label %12258

12256:                                            ; preds = %12250
  %12257 = load i32, ptr %1482, align 4
  store i32 %12257, ptr %1481, align 4
  br label %propagateFloat32NaN.exit63

12258:                                            ; preds = %12250
  %12259 = load i32, ptr %1482, align 4
  %12260 = load i32, ptr %1483, align 4
  %12261 = icmp ult i32 %12259, %12260
  br i1 %12261, label %12262, label %12264

12262:                                            ; preds = %12258
  %12263 = load i32, ptr %1482, align 4
  br label %12266

12264:                                            ; preds = %12258
  %12265 = load i32, ptr %1483, align 4
  br label %12266

12266:                                            ; preds = %12264, %12262
  %12267 = phi i32 [ %12263, %12262 ], [ %12265, %12264 ]
  store i32 %12267, ptr %1481, align 4
  br label %propagateFloat32NaN.exit63

12268:                                            ; preds = %12228
  %12269 = load i32, ptr %1483, align 4
  store i32 %12269, ptr %1481, align 4
  br label %propagateFloat32NaN.exit63

propagateFloat32NaN.exit63:                       ; preds = %12226, %12239, %12248, %12256, %12266, %12268
  %12270 = load i32, ptr %1481, align 4
  store i32 %12270, ptr %1519, align 4
  br label %subFloat32Sigs.exit58

12271:                                            ; preds = %12162
  %12272 = load i32, ptr %1520, align 4
  store i32 %12272, ptr %1519, align 4
  br label %subFloat32Sigs.exit58

12273:                                            ; preds = %11843
  %12274 = load i32, ptr %1524, align 4
  %12275 = icmp eq i32 %12274, 0
  br i1 %12275, label %12276, label %12279

12276:                                            ; preds = %12273
  %12277 = load i32, ptr %1529, align 4
  %12278 = add nsw i32 %12277, -1
  store i32 %12278, ptr %1529, align 4
  br label %12282

12279:                                            ; preds = %12273
  %12280 = load i32, ptr %1527, align 4
  %12281 = or i32 %12280, 1073741824
  store i32 %12281, ptr %1527, align 4
  br label %12282

12282:                                            ; preds = %12279, %12276
  %12283 = load i32, ptr %1527, align 4
  %12284 = load i32, ptr %1529, align 4
  store i32 %12283, ptr %1488, align 4
  store i32 %12284, ptr %1489, align 4
  store ptr %1527, ptr %1490, align 8
  %12285 = load i32, ptr %1489, align 4
  %12286 = icmp eq i32 %12285, 0
  br i1 %12286, label %12287, label %12289

12287:                                            ; preds = %12282
  %12288 = load i32, ptr %1488, align 4
  store i32 %12288, ptr %1491, align 4
  br label %shift32RightJamming.exit62

12289:                                            ; preds = %12282
  %12290 = load i32, ptr %1489, align 4
  %12291 = icmp slt i32 %12290, 32
  br i1 %12291, label %12292, label %12304

12292:                                            ; preds = %12289
  %12293 = load i32, ptr %1488, align 4
  %12294 = load i32, ptr %1489, align 4
  %12295 = lshr i32 %12293, %12294
  %12296 = load i32, ptr %1488, align 4
  %12297 = load i32, ptr %1489, align 4
  %12298 = sub nsw i32 0, %12297
  %12299 = and i32 %12298, 31
  %12300 = shl i32 %12296, %12299
  %12301 = icmp ne i32 %12300, 0
  %12302 = zext i1 %12301 to i32
  %12303 = or i32 %12295, %12302
  store i32 %12303, ptr %1491, align 4
  br label %12308

12304:                                            ; preds = %12289
  %12305 = load i32, ptr %1488, align 4
  %12306 = icmp ne i32 %12305, 0
  %12307 = zext i1 %12306 to i32
  store i32 %12307, ptr %1491, align 4
  br label %12308

12308:                                            ; preds = %12304, %12292
  br label %shift32RightJamming.exit62

shift32RightJamming.exit62:                       ; preds = %12287, %12308
  %12309 = load i32, ptr %1491, align 4
  %12310 = load ptr, ptr %1490, align 8
  store i32 %12309, ptr %12310, align 4
  %12311 = load i32, ptr %1526, align 4
  %12312 = or i32 %12311, 1073741824
  store i32 %12312, ptr %1526, align 4
  br label %12313

12313:                                            ; preds = %shift32RightJamming.exit62, %11978
  %12314 = load i32, ptr %1526, align 4
  %12315 = load i32, ptr %1527, align 4
  %12316 = sub i32 %12314, %12315
  store i32 %12316, ptr %1528, align 4
  %12317 = load i32, ptr %1523, align 4
  store i32 %12317, ptr %1525, align 4
  br label %12318

12318:                                            ; preds = %12313, %12155
  %12319 = load i32, ptr %1525, align 4
  %12320 = add nsw i32 %12319, -1
  store i32 %12320, ptr %1525, align 4
  %12321 = load i32, ptr %1522, align 4
  %12322 = load i32, ptr %1525, align 4
  %12323 = load i32, ptr %1528, align 4
  store i32 %12321, ptr %1515, align 4
  store i32 %12322, ptr %1516, align 4
  store i32 %12323, ptr %1517, align 4
  %12324 = load i32, ptr %1517, align 4
  store i32 %12324, ptr %1492, align 4
  store i32 0, ptr %1493, align 4
  %12325 = load i32, ptr %1492, align 4
  %12326 = icmp ult i32 %12325, 65536
  br i1 %12326, label %12327, label %12332

12327:                                            ; preds = %12318
  %12328 = load i32, ptr %1493, align 4
  %12329 = add nsw i32 %12328, 16
  store i32 %12329, ptr %1493, align 4
  %12330 = load i32, ptr %1492, align 4
  %12331 = shl i32 %12330, 16
  store i32 %12331, ptr %1492, align 4
  br label %12332

12332:                                            ; preds = %12327, %12318
  %12333 = load i32, ptr %1492, align 4
  %12334 = icmp ult i32 %12333, 16777216
  br i1 %12334, label %12335, label %countLeadingZeros32.exit61

12335:                                            ; preds = %12332
  %12336 = load i32, ptr %1493, align 4
  %12337 = add nsw i32 %12336, 8
  store i32 %12337, ptr %1493, align 4
  %12338 = load i32, ptr %1492, align 4
  %12339 = shl i32 %12338, 8
  store i32 %12339, ptr %1492, align 4
  br label %countLeadingZeros32.exit61

countLeadingZeros32.exit61:                       ; preds = %12332, %12335
  %12340 = load i32, ptr %1492, align 4
  %12341 = lshr i32 %12340, 24
  %12342 = zext i32 %12341 to i64
  %12343 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %12342
  %12344 = load i32, ptr %12343, align 4
  %12345 = load i32, ptr %1493, align 4
  %12346 = add nsw i32 %12345, %12344
  store i32 %12346, ptr %1493, align 4
  %12347 = load i32, ptr %1493, align 4
  %12348 = sub nsw i32 %12347, 1
  store i32 %12348, ptr %1518, align 4
  %12349 = load i32, ptr %1515, align 4
  %12350 = load i32, ptr %1516, align 4
  %12351 = load i32, ptr %1518, align 4
  %12352 = sub nsw i32 %12350, %12351
  %12353 = load i32, ptr %1517, align 4
  %12354 = load i32, ptr %1518, align 4
  %12355 = shl i32 %12353, %12354
  store i32 %12349, ptr %1507, align 4
  store i32 %12352, ptr %1508, align 4
  store i32 %12355, ptr %1509, align 4
  %12356 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %12356, ptr %1510, align 4
  %12357 = load i32, ptr %1510, align 4
  %12358 = icmp eq i32 %12357, 0
  %12359 = zext i1 %12358 to i32
  store i32 %12359, ptr %1511, align 4
  store i32 64, ptr %1512, align 4
  %12360 = load i32, ptr %1511, align 4
  %12361 = icmp ne i32 %12360, 0
  br i1 %12361, label %12381, label %12362

12362:                                            ; preds = %countLeadingZeros32.exit61
  %12363 = load i32, ptr %1510, align 4
  %12364 = icmp eq i32 %12363, 1
  br i1 %12364, label %12365, label %12366

12365:                                            ; preds = %12362
  store i32 0, ptr %1512, align 4
  br label %12380

12366:                                            ; preds = %12362
  store i32 127, ptr %1512, align 4
  %12367 = load i32, ptr %1507, align 4
  %12368 = icmp ne i32 %12367, 0
  br i1 %12368, label %12369, label %12374

12369:                                            ; preds = %12366
  %12370 = load i32, ptr %1510, align 4
  %12371 = icmp eq i32 %12370, 3
  br i1 %12371, label %12372, label %12373

12372:                                            ; preds = %12369
  store i32 0, ptr %1512, align 4
  br label %12373

12373:                                            ; preds = %12372, %12369
  br label %12379

12374:                                            ; preds = %12366
  %12375 = load i32, ptr %1510, align 4
  %12376 = icmp eq i32 %12375, 2
  br i1 %12376, label %12377, label %12378

12377:                                            ; preds = %12374
  store i32 0, ptr %1512, align 4
  br label %12378

12378:                                            ; preds = %12377, %12374
  br label %12379

12379:                                            ; preds = %12378, %12373
  br label %12380

12380:                                            ; preds = %12379, %12365
  br label %12381

12381:                                            ; preds = %12380, %countLeadingZeros32.exit61
  %12382 = load i32, ptr %1509, align 4
  %12383 = and i32 %12382, 127
  store i32 %12383, ptr %1513, align 4
  %12384 = load i32, ptr %1508, align 4
  %12385 = trunc i32 %12384 to i16
  %12386 = zext i16 %12385 to i32
  %12387 = icmp sle i32 253, %12386
  br i1 %12387, label %12388, label %12474

12388:                                            ; preds = %12381
  %12389 = load i32, ptr %1508, align 4
  %12390 = icmp slt i32 253, %12389
  br i1 %12390, label %12399, label %12391

12391:                                            ; preds = %12388
  %12392 = load i32, ptr %1508, align 4
  %12393 = icmp eq i32 %12392, 253
  br i1 %12393, label %12394, label %12415

12394:                                            ; preds = %12391
  %12395 = load i32, ptr %1509, align 4
  %12396 = load i32, ptr %1512, align 4
  %12397 = add i32 %12395, %12396
  %12398 = icmp slt i32 %12397, 0
  br i1 %12398, label %12399, label %12415

12399:                                            ; preds = %12394, %12388
  store i32 5, ptr %1494, align 4
  %12400 = load i32, ptr %1494, align 4
  %12401 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %12402 = or i32 %12401, %12400
  store i32 %12402, ptr @movlite_inline_float_exception_flags, align 4
  %12403 = load i32, ptr %1507, align 4
  store i32 %12403, ptr %1495, align 4
  store i32 255, ptr %1496, align 4
  store i32 0, ptr %1497, align 4
  %12404 = load i32, ptr %1495, align 4
  %12405 = shl i32 %12404, 31
  %12406 = load i32, ptr %1496, align 4
  %12407 = shl i32 %12406, 23
  %12408 = add i32 %12405, %12407
  %12409 = load i32, ptr %1497, align 4
  %12410 = add i32 %12408, %12409
  %12411 = load i32, ptr %1512, align 4
  %12412 = icmp eq i32 %12411, 0
  %12413 = zext i1 %12412 to i32
  %12414 = sub i32 %12410, %12413
  store i32 %12414, ptr %1506, align 4
  br label %roundAndPackFloat32.exit59

12415:                                            ; preds = %12394, %12391
  %12416 = load i32, ptr %1508, align 4
  %12417 = icmp slt i32 %12416, 0
  br i1 %12417, label %12418, label %12473

12418:                                            ; preds = %12415
  %12419 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %12420 = icmp eq i32 %12419, 1
  br i1 %12420, label %12429, label %12421

12421:                                            ; preds = %12418
  %12422 = load i32, ptr %1508, align 4
  %12423 = icmp slt i32 %12422, -1
  br i1 %12423, label %12429, label %12424

12424:                                            ; preds = %12421
  %12425 = load i32, ptr %1509, align 4
  %12426 = load i32, ptr %1512, align 4
  %12427 = add i32 %12425, %12426
  %12428 = icmp ult i32 %12427, -2147483648
  br label %12429

12429:                                            ; preds = %12424, %12421, %12418
  %12430 = phi i1 [ true, %12421 ], [ true, %12418 ], [ %12428, %12424 ]
  %12431 = zext i1 %12430 to i32
  store i32 %12431, ptr %1514, align 4
  %12432 = load i32, ptr %1509, align 4
  %12433 = load i32, ptr %1508, align 4
  %12434 = sub nsw i32 0, %12433
  store i32 %12432, ptr %1498, align 4
  store i32 %12434, ptr %1499, align 4
  store ptr %1509, ptr %1500, align 8
  %12435 = load i32, ptr %1499, align 4
  %12436 = icmp eq i32 %12435, 0
  br i1 %12436, label %12437, label %12439

12437:                                            ; preds = %12429
  %12438 = load i32, ptr %1498, align 4
  store i32 %12438, ptr %1501, align 4
  br label %shift32RightJamming.exit60

12439:                                            ; preds = %12429
  %12440 = load i32, ptr %1499, align 4
  %12441 = icmp slt i32 %12440, 32
  br i1 %12441, label %12442, label %12454

12442:                                            ; preds = %12439
  %12443 = load i32, ptr %1498, align 4
  %12444 = load i32, ptr %1499, align 4
  %12445 = lshr i32 %12443, %12444
  %12446 = load i32, ptr %1498, align 4
  %12447 = load i32, ptr %1499, align 4
  %12448 = sub nsw i32 0, %12447
  %12449 = and i32 %12448, 31
  %12450 = shl i32 %12446, %12449
  %12451 = icmp ne i32 %12450, 0
  %12452 = zext i1 %12451 to i32
  %12453 = or i32 %12445, %12452
  store i32 %12453, ptr %1501, align 4
  br label %12458

12454:                                            ; preds = %12439
  %12455 = load i32, ptr %1498, align 4
  %12456 = icmp ne i32 %12455, 0
  %12457 = zext i1 %12456 to i32
  store i32 %12457, ptr %1501, align 4
  br label %12458

12458:                                            ; preds = %12454, %12442
  br label %shift32RightJamming.exit60

shift32RightJamming.exit60:                       ; preds = %12437, %12458
  %12459 = load i32, ptr %1501, align 4
  %12460 = load ptr, ptr %1500, align 8
  store i32 %12459, ptr %12460, align 4
  store i32 0, ptr %1508, align 4
  %12461 = load i32, ptr %1509, align 4
  %12462 = and i32 %12461, 127
  store i32 %12462, ptr %1513, align 4
  %12463 = load i32, ptr %1514, align 4
  %12464 = icmp ne i32 %12463, 0
  br i1 %12464, label %12465, label %12472

12465:                                            ; preds = %shift32RightJamming.exit60
  %12466 = load i32, ptr %1513, align 4
  %12467 = icmp ne i32 %12466, 0
  br i1 %12467, label %12468, label %12472

12468:                                            ; preds = %12465
  store i32 2, ptr %1502, align 4
  %12469 = load i32, ptr %1502, align 4
  %12470 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %12471 = or i32 %12470, %12469
  store i32 %12471, ptr @movlite_inline_float_exception_flags, align 4
  br label %12472

12472:                                            ; preds = %12468, %12465, %shift32RightJamming.exit60
  br label %12473

12473:                                            ; preds = %12472, %12415
  br label %12474

12474:                                            ; preds = %12473, %12381
  %12475 = load i32, ptr %1513, align 4
  %12476 = icmp ne i32 %12475, 0
  br i1 %12476, label %12477, label %12480

12477:                                            ; preds = %12474
  %12478 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %12479 = or i32 %12478, 1
  store i32 %12479, ptr @movlite_inline_float_exception_flags, align 4
  br label %12480

12480:                                            ; preds = %12477, %12474
  %12481 = load i32, ptr %1509, align 4
  %12482 = load i32, ptr %1512, align 4
  %12483 = add i32 %12481, %12482
  %12484 = lshr i32 %12483, 7
  store i32 %12484, ptr %1509, align 4
  %12485 = load i32, ptr %1513, align 4
  %12486 = xor i32 %12485, 64
  %12487 = icmp eq i32 %12486, 0
  %12488 = zext i1 %12487 to i32
  %12489 = load i32, ptr %1511, align 4
  %12490 = and i32 %12488, %12489
  %12491 = xor i32 %12490, -1
  %12492 = load i32, ptr %1509, align 4
  %12493 = and i32 %12492, %12491
  store i32 %12493, ptr %1509, align 4
  %12494 = load i32, ptr %1509, align 4
  %12495 = icmp eq i32 %12494, 0
  br i1 %12495, label %12496, label %12497

12496:                                            ; preds = %12480
  store i32 0, ptr %1508, align 4
  br label %12497

12497:                                            ; preds = %12496, %12480
  %12498 = load i32, ptr %1507, align 4
  %12499 = load i32, ptr %1508, align 4
  %12500 = load i32, ptr %1509, align 4
  store i32 %12498, ptr %1503, align 4
  store i32 %12499, ptr %1504, align 4
  store i32 %12500, ptr %1505, align 4
  %12501 = load i32, ptr %1503, align 4
  %12502 = shl i32 %12501, 31
  %12503 = load i32, ptr %1504, align 4
  %12504 = shl i32 %12503, 23
  %12505 = add i32 %12502, %12504
  %12506 = load i32, ptr %1505, align 4
  %12507 = add i32 %12505, %12506
  store i32 %12507, ptr %1506, align 4
  br label %roundAndPackFloat32.exit59

roundAndPackFloat32.exit59:                       ; preds = %12399, %12497
  %12508 = load i32, ptr %1506, align 4
  store i32 %12508, ptr %1519, align 4
  br label %subFloat32Sigs.exit58

subFloat32Sigs.exit58:                            ; preds = %propagateFloat32NaN.exit70, %11966, %11984, %propagateFloat32NaN.exit67, %12104, %propagateFloat32NaN.exit63, %12271, %roundAndPackFloat32.exit59
  %12509 = load i32, ptr %1519, align 4
  store i32 %12509, ptr %1616, align 4
  br label %float32_sub.exit

12510:                                            ; preds = %float32_add.exit73
  %12511 = load i32, ptr %1617, align 4
  %12512 = load i32, ptr %1618, align 4
  %12513 = load i32, ptr %1619, align 4
  store i32 %12511, ptr %1606, align 4
  store i32 %12512, ptr %1607, align 4
  store i32 %12513, ptr %1608, align 4
  %12514 = load i32, ptr %1606, align 4
  store i32 %12514, ptr %1530, align 4
  %12515 = load i32, ptr %1530, align 4
  %12516 = and i32 %12515, 8388607
  store i32 %12516, ptr %1612, align 4
  %12517 = load i32, ptr %1606, align 4
  store i32 %12517, ptr %1531, align 4
  %12518 = load i32, ptr %1531, align 4
  %12519 = lshr i32 %12518, 23
  %12520 = and i32 %12519, 255
  store i32 %12520, ptr %1609, align 4
  %12521 = load i32, ptr %1607, align 4
  store i32 %12521, ptr %1532, align 4
  %12522 = load i32, ptr %1532, align 4
  %12523 = and i32 %12522, 8388607
  store i32 %12523, ptr %1613, align 4
  %12524 = load i32, ptr %1607, align 4
  store i32 %12524, ptr %1533, align 4
  %12525 = load i32, ptr %1533, align 4
  %12526 = lshr i32 %12525, 23
  %12527 = and i32 %12526, 255
  store i32 %12527, ptr %1610, align 4
  %12528 = load i32, ptr %1609, align 4
  %12529 = load i32, ptr %1610, align 4
  %12530 = sub nsw i32 %12528, %12529
  store i32 %12530, ptr %1615, align 4
  %12531 = load i32, ptr %1612, align 4
  %12532 = shl i32 %12531, 6
  store i32 %12532, ptr %1612, align 4
  %12533 = load i32, ptr %1613, align 4
  %12534 = shl i32 %12533, 6
  store i32 %12534, ptr %1613, align 4
  %12535 = load i32, ptr %1615, align 4
  %12536 = icmp slt i32 0, %12535
  br i1 %12536, label %12537, label %12690

12537:                                            ; preds = %12510
  %12538 = load i32, ptr %1609, align 4
  %12539 = icmp eq i32 %12538, 255
  br i1 %12539, label %12540, label %12651

12540:                                            ; preds = %12537
  %12541 = load i32, ptr %1612, align 4
  %12542 = icmp ne i32 %12541, 0
  br i1 %12542, label %12543, label %12649

12543:                                            ; preds = %12540
  %12544 = load i32, ptr %1606, align 4
  %12545 = load i32, ptr %1607, align 4
  store i32 %12544, ptr %1540, align 4
  store i32 %12545, ptr %1541, align 4
  %12546 = load i32, ptr %1540, align 4
  store i32 %12546, ptr %1534, align 4
  %12547 = load i32, ptr %1534, align 4
  %12548 = shl i32 %12547, 1
  %12549 = icmp ult i32 -16777216, %12548
  %12550 = zext i1 %12549 to i32
  store i32 %12550, ptr %1542, align 4
  %12551 = load i32, ptr %1540, align 4
  store i32 %12551, ptr %1535, align 4
  %12552 = load i32, ptr %1535, align 4
  %12553 = lshr i32 %12552, 22
  %12554 = and i32 %12553, 511
  %12555 = icmp eq i32 %12554, 510
  br i1 %12555, label %12556, label %float32_is_signaling_nan.exit57

12556:                                            ; preds = %12543
  %12557 = load i32, ptr %1535, align 4
  %12558 = and i32 %12557, 4194303
  %12559 = icmp ne i32 %12558, 0
  br label %float32_is_signaling_nan.exit57

float32_is_signaling_nan.exit57:                  ; preds = %12543, %12556
  %12560 = phi i1 [ false, %12543 ], [ %12559, %12556 ]
  %12561 = zext i1 %12560 to i32
  store i32 %12561, ptr %1543, align 4
  %12562 = load i32, ptr %1541, align 4
  store i32 %12562, ptr %1536, align 4
  %12563 = load i32, ptr %1536, align 4
  %12564 = shl i32 %12563, 1
  %12565 = icmp ult i32 -16777216, %12564
  %12566 = zext i1 %12565 to i32
  store i32 %12566, ptr %1544, align 4
  %12567 = load i32, ptr %1541, align 4
  store i32 %12567, ptr %1537, align 4
  %12568 = load i32, ptr %1537, align 4
  %12569 = lshr i32 %12568, 22
  %12570 = and i32 %12569, 511
  %12571 = icmp eq i32 %12570, 510
  br i1 %12571, label %12572, label %float32_is_signaling_nan.exit56

12572:                                            ; preds = %float32_is_signaling_nan.exit57
  %12573 = load i32, ptr %1537, align 4
  %12574 = and i32 %12573, 4194303
  %12575 = icmp ne i32 %12574, 0
  br label %float32_is_signaling_nan.exit56

float32_is_signaling_nan.exit56:                  ; preds = %float32_is_signaling_nan.exit57, %12572
  %12576 = phi i1 [ false, %float32_is_signaling_nan.exit57 ], [ %12575, %12572 ]
  %12577 = zext i1 %12576 to i32
  store i32 %12577, ptr %1545, align 4
  %12578 = load i32, ptr %1540, align 4
  %12579 = or i32 %12578, 4194304
  store i32 %12579, ptr %1540, align 4
  %12580 = load i32, ptr %1541, align 4
  %12581 = or i32 %12580, 4194304
  store i32 %12581, ptr %1541, align 4
  %12582 = load i32, ptr %1543, align 4
  %12583 = load i32, ptr %1545, align 4
  %12584 = or i32 %12582, %12583
  %12585 = icmp ne i32 %12584, 0
  br i1 %12585, label %12586, label %12590

12586:                                            ; preds = %float32_is_signaling_nan.exit56
  store i32 16, ptr %1538, align 4
  %12587 = load i32, ptr %1538, align 4
  %12588 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %12589 = or i32 %12588, %12587
  store i32 %12589, ptr @movlite_inline_float_exception_flags, align 4
  br label %12590

12590:                                            ; preds = %12586, %float32_is_signaling_nan.exit56
  %12591 = load i32, ptr %1543, align 4
  %12592 = icmp ne i32 %12591, 0
  br i1 %12592, label %12593, label %12606

12593:                                            ; preds = %12590
  %12594 = load i32, ptr %1545, align 4
  %12595 = icmp ne i32 %12594, 0
  br i1 %12595, label %12596, label %12597

12596:                                            ; preds = %12593
  br label %12620

12597:                                            ; preds = %12593
  %12598 = load i32, ptr %1544, align 4
  %12599 = icmp ne i32 %12598, 0
  br i1 %12599, label %12600, label %12602

12600:                                            ; preds = %12597
  %12601 = load i32, ptr %1541, align 4
  br label %12604

12602:                                            ; preds = %12597
  %12603 = load i32, ptr %1540, align 4
  br label %12604

12604:                                            ; preds = %12602, %12600
  %12605 = phi i32 [ %12601, %12600 ], [ %12603, %12602 ]
  store i32 %12605, ptr %1539, align 4
  br label %propagateFloat32NaN.exit55

12606:                                            ; preds = %12590
  %12607 = load i32, ptr %1542, align 4
  %12608 = icmp ne i32 %12607, 0
  br i1 %12608, label %12609, label %12646

12609:                                            ; preds = %12606
  %12610 = load i32, ptr %1545, align 4
  %12611 = load i32, ptr %1544, align 4
  %12612 = icmp ne i32 %12611, 0
  %12613 = xor i1 %12612, true
  %12614 = zext i1 %12613 to i32
  %12615 = or i32 %12610, %12614
  %12616 = icmp ne i32 %12615, 0
  br i1 %12616, label %12617, label %12619

12617:                                            ; preds = %12609
  %12618 = load i32, ptr %1540, align 4
  store i32 %12618, ptr %1539, align 4
  br label %propagateFloat32NaN.exit55

12619:                                            ; preds = %12609
  br label %12620

12620:                                            ; preds = %12619, %12596
  %12621 = load i32, ptr %1540, align 4
  %12622 = shl i32 %12621, 1
  %12623 = load i32, ptr %1541, align 4
  %12624 = shl i32 %12623, 1
  %12625 = icmp ult i32 %12622, %12624
  br i1 %12625, label %12626, label %12628

12626:                                            ; preds = %12620
  %12627 = load i32, ptr %1541, align 4
  store i32 %12627, ptr %1539, align 4
  br label %propagateFloat32NaN.exit55

12628:                                            ; preds = %12620
  %12629 = load i32, ptr %1541, align 4
  %12630 = shl i32 %12629, 1
  %12631 = load i32, ptr %1540, align 4
  %12632 = shl i32 %12631, 1
  %12633 = icmp ult i32 %12630, %12632
  br i1 %12633, label %12634, label %12636

12634:                                            ; preds = %12628
  %12635 = load i32, ptr %1540, align 4
  store i32 %12635, ptr %1539, align 4
  br label %propagateFloat32NaN.exit55

12636:                                            ; preds = %12628
  %12637 = load i32, ptr %1540, align 4
  %12638 = load i32, ptr %1541, align 4
  %12639 = icmp ult i32 %12637, %12638
  br i1 %12639, label %12640, label %12642

12640:                                            ; preds = %12636
  %12641 = load i32, ptr %1540, align 4
  br label %12644

12642:                                            ; preds = %12636
  %12643 = load i32, ptr %1541, align 4
  br label %12644

12644:                                            ; preds = %12642, %12640
  %12645 = phi i32 [ %12641, %12640 ], [ %12643, %12642 ]
  store i32 %12645, ptr %1539, align 4
  br label %propagateFloat32NaN.exit55

12646:                                            ; preds = %12606
  %12647 = load i32, ptr %1541, align 4
  store i32 %12647, ptr %1539, align 4
  br label %propagateFloat32NaN.exit55

propagateFloat32NaN.exit55:                       ; preds = %12604, %12617, %12626, %12634, %12644, %12646
  %12648 = load i32, ptr %1539, align 4
  store i32 %12648, ptr %1605, align 4
  br label %addFloat32Sigs.exit44

12649:                                            ; preds = %12540
  %12650 = load i32, ptr %1606, align 4
  store i32 %12650, ptr %1605, align 4
  br label %addFloat32Sigs.exit44

12651:                                            ; preds = %12537
  %12652 = load i32, ptr %1610, align 4
  %12653 = icmp eq i32 %12652, 0
  br i1 %12653, label %12654, label %12657

12654:                                            ; preds = %12651
  %12655 = load i32, ptr %1615, align 4
  %12656 = add nsw i32 %12655, -1
  store i32 %12656, ptr %1615, align 4
  br label %12660

12657:                                            ; preds = %12651
  %12658 = load i32, ptr %1613, align 4
  %12659 = or i32 %12658, 536870912
  store i32 %12659, ptr %1613, align 4
  br label %12660

12660:                                            ; preds = %12657, %12654
  %12661 = load i32, ptr %1613, align 4
  %12662 = load i32, ptr %1615, align 4
  store i32 %12661, ptr %1546, align 4
  store i32 %12662, ptr %1547, align 4
  store ptr %1613, ptr %1548, align 8
  %12663 = load i32, ptr %1547, align 4
  %12664 = icmp eq i32 %12663, 0
  br i1 %12664, label %12665, label %12667

12665:                                            ; preds = %12660
  %12666 = load i32, ptr %1546, align 4
  store i32 %12666, ptr %1549, align 4
  br label %shift32RightJamming.exit54

12667:                                            ; preds = %12660
  %12668 = load i32, ptr %1547, align 4
  %12669 = icmp slt i32 %12668, 32
  br i1 %12669, label %12670, label %12682

12670:                                            ; preds = %12667
  %12671 = load i32, ptr %1546, align 4
  %12672 = load i32, ptr %1547, align 4
  %12673 = lshr i32 %12671, %12672
  %12674 = load i32, ptr %1546, align 4
  %12675 = load i32, ptr %1547, align 4
  %12676 = sub nsw i32 0, %12675
  %12677 = and i32 %12676, 31
  %12678 = shl i32 %12674, %12677
  %12679 = icmp ne i32 %12678, 0
  %12680 = zext i1 %12679 to i32
  %12681 = or i32 %12673, %12680
  store i32 %12681, ptr %1549, align 4
  br label %12686

12682:                                            ; preds = %12667
  %12683 = load i32, ptr %1546, align 4
  %12684 = icmp ne i32 %12683, 0
  %12685 = zext i1 %12684 to i32
  store i32 %12685, ptr %1549, align 4
  br label %12686

12686:                                            ; preds = %12682, %12670
  br label %shift32RightJamming.exit54

shift32RightJamming.exit54:                       ; preds = %12665, %12686
  %12687 = load i32, ptr %1549, align 4
  %12688 = load ptr, ptr %1548, align 8
  store i32 %12687, ptr %12688, align 4
  %12689 = load i32, ptr %1609, align 4
  store i32 %12689, ptr %1611, align 4
  br label %12992

12690:                                            ; preds = %12510
  %12691 = load i32, ptr %1615, align 4
  %12692 = icmp slt i32 %12691, 0
  br i1 %12692, label %12693, label %12854

12693:                                            ; preds = %12690
  %12694 = load i32, ptr %1610, align 4
  %12695 = icmp eq i32 %12694, 255
  br i1 %12695, label %12696, label %12814

12696:                                            ; preds = %12693
  %12697 = load i32, ptr %1613, align 4
  %12698 = icmp ne i32 %12697, 0
  br i1 %12698, label %12699, label %12805

12699:                                            ; preds = %12696
  %12700 = load i32, ptr %1606, align 4
  %12701 = load i32, ptr %1607, align 4
  store i32 %12700, ptr %1556, align 4
  store i32 %12701, ptr %1557, align 4
  %12702 = load i32, ptr %1556, align 4
  store i32 %12702, ptr %1550, align 4
  %12703 = load i32, ptr %1550, align 4
  %12704 = shl i32 %12703, 1
  %12705 = icmp ult i32 -16777216, %12704
  %12706 = zext i1 %12705 to i32
  store i32 %12706, ptr %1558, align 4
  %12707 = load i32, ptr %1556, align 4
  store i32 %12707, ptr %1551, align 4
  %12708 = load i32, ptr %1551, align 4
  %12709 = lshr i32 %12708, 22
  %12710 = and i32 %12709, 511
  %12711 = icmp eq i32 %12710, 510
  br i1 %12711, label %12712, label %float32_is_signaling_nan.exit53

12712:                                            ; preds = %12699
  %12713 = load i32, ptr %1551, align 4
  %12714 = and i32 %12713, 4194303
  %12715 = icmp ne i32 %12714, 0
  br label %float32_is_signaling_nan.exit53

float32_is_signaling_nan.exit53:                  ; preds = %12699, %12712
  %12716 = phi i1 [ false, %12699 ], [ %12715, %12712 ]
  %12717 = zext i1 %12716 to i32
  store i32 %12717, ptr %1559, align 4
  %12718 = load i32, ptr %1557, align 4
  store i32 %12718, ptr %1552, align 4
  %12719 = load i32, ptr %1552, align 4
  %12720 = shl i32 %12719, 1
  %12721 = icmp ult i32 -16777216, %12720
  %12722 = zext i1 %12721 to i32
  store i32 %12722, ptr %1560, align 4
  %12723 = load i32, ptr %1557, align 4
  store i32 %12723, ptr %1553, align 4
  %12724 = load i32, ptr %1553, align 4
  %12725 = lshr i32 %12724, 22
  %12726 = and i32 %12725, 511
  %12727 = icmp eq i32 %12726, 510
  br i1 %12727, label %12728, label %float32_is_signaling_nan.exit52

12728:                                            ; preds = %float32_is_signaling_nan.exit53
  %12729 = load i32, ptr %1553, align 4
  %12730 = and i32 %12729, 4194303
  %12731 = icmp ne i32 %12730, 0
  br label %float32_is_signaling_nan.exit52

float32_is_signaling_nan.exit52:                  ; preds = %float32_is_signaling_nan.exit53, %12728
  %12732 = phi i1 [ false, %float32_is_signaling_nan.exit53 ], [ %12731, %12728 ]
  %12733 = zext i1 %12732 to i32
  store i32 %12733, ptr %1561, align 4
  %12734 = load i32, ptr %1556, align 4
  %12735 = or i32 %12734, 4194304
  store i32 %12735, ptr %1556, align 4
  %12736 = load i32, ptr %1557, align 4
  %12737 = or i32 %12736, 4194304
  store i32 %12737, ptr %1557, align 4
  %12738 = load i32, ptr %1559, align 4
  %12739 = load i32, ptr %1561, align 4
  %12740 = or i32 %12738, %12739
  %12741 = icmp ne i32 %12740, 0
  br i1 %12741, label %12742, label %12746

12742:                                            ; preds = %float32_is_signaling_nan.exit52
  store i32 16, ptr %1554, align 4
  %12743 = load i32, ptr %1554, align 4
  %12744 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %12745 = or i32 %12744, %12743
  store i32 %12745, ptr @movlite_inline_float_exception_flags, align 4
  br label %12746

12746:                                            ; preds = %12742, %float32_is_signaling_nan.exit52
  %12747 = load i32, ptr %1559, align 4
  %12748 = icmp ne i32 %12747, 0
  br i1 %12748, label %12749, label %12762

12749:                                            ; preds = %12746
  %12750 = load i32, ptr %1561, align 4
  %12751 = icmp ne i32 %12750, 0
  br i1 %12751, label %12752, label %12753

12752:                                            ; preds = %12749
  br label %12776

12753:                                            ; preds = %12749
  %12754 = load i32, ptr %1560, align 4
  %12755 = icmp ne i32 %12754, 0
  br i1 %12755, label %12756, label %12758

12756:                                            ; preds = %12753
  %12757 = load i32, ptr %1557, align 4
  br label %12760

12758:                                            ; preds = %12753
  %12759 = load i32, ptr %1556, align 4
  br label %12760

12760:                                            ; preds = %12758, %12756
  %12761 = phi i32 [ %12757, %12756 ], [ %12759, %12758 ]
  store i32 %12761, ptr %1555, align 4
  br label %propagateFloat32NaN.exit51

12762:                                            ; preds = %12746
  %12763 = load i32, ptr %1558, align 4
  %12764 = icmp ne i32 %12763, 0
  br i1 %12764, label %12765, label %12802

12765:                                            ; preds = %12762
  %12766 = load i32, ptr %1561, align 4
  %12767 = load i32, ptr %1560, align 4
  %12768 = icmp ne i32 %12767, 0
  %12769 = xor i1 %12768, true
  %12770 = zext i1 %12769 to i32
  %12771 = or i32 %12766, %12770
  %12772 = icmp ne i32 %12771, 0
  br i1 %12772, label %12773, label %12775

12773:                                            ; preds = %12765
  %12774 = load i32, ptr %1556, align 4
  store i32 %12774, ptr %1555, align 4
  br label %propagateFloat32NaN.exit51

12775:                                            ; preds = %12765
  br label %12776

12776:                                            ; preds = %12775, %12752
  %12777 = load i32, ptr %1556, align 4
  %12778 = shl i32 %12777, 1
  %12779 = load i32, ptr %1557, align 4
  %12780 = shl i32 %12779, 1
  %12781 = icmp ult i32 %12778, %12780
  br i1 %12781, label %12782, label %12784

12782:                                            ; preds = %12776
  %12783 = load i32, ptr %1557, align 4
  store i32 %12783, ptr %1555, align 4
  br label %propagateFloat32NaN.exit51

12784:                                            ; preds = %12776
  %12785 = load i32, ptr %1557, align 4
  %12786 = shl i32 %12785, 1
  %12787 = load i32, ptr %1556, align 4
  %12788 = shl i32 %12787, 1
  %12789 = icmp ult i32 %12786, %12788
  br i1 %12789, label %12790, label %12792

12790:                                            ; preds = %12784
  %12791 = load i32, ptr %1556, align 4
  store i32 %12791, ptr %1555, align 4
  br label %propagateFloat32NaN.exit51

12792:                                            ; preds = %12784
  %12793 = load i32, ptr %1556, align 4
  %12794 = load i32, ptr %1557, align 4
  %12795 = icmp ult i32 %12793, %12794
  br i1 %12795, label %12796, label %12798

12796:                                            ; preds = %12792
  %12797 = load i32, ptr %1556, align 4
  br label %12800

12798:                                            ; preds = %12792
  %12799 = load i32, ptr %1557, align 4
  br label %12800

12800:                                            ; preds = %12798, %12796
  %12801 = phi i32 [ %12797, %12796 ], [ %12799, %12798 ]
  store i32 %12801, ptr %1555, align 4
  br label %propagateFloat32NaN.exit51

12802:                                            ; preds = %12762
  %12803 = load i32, ptr %1557, align 4
  store i32 %12803, ptr %1555, align 4
  br label %propagateFloat32NaN.exit51

propagateFloat32NaN.exit51:                       ; preds = %12760, %12773, %12782, %12790, %12800, %12802
  %12804 = load i32, ptr %1555, align 4
  store i32 %12804, ptr %1605, align 4
  br label %addFloat32Sigs.exit44

12805:                                            ; preds = %12696
  %12806 = load i32, ptr %1608, align 4
  store i32 %12806, ptr %1562, align 4
  store i32 255, ptr %1563, align 4
  store i32 0, ptr %1564, align 4
  %12807 = load i32, ptr %1562, align 4
  %12808 = shl i32 %12807, 31
  %12809 = load i32, ptr %1563, align 4
  %12810 = shl i32 %12809, 23
  %12811 = add i32 %12808, %12810
  %12812 = load i32, ptr %1564, align 4
  %12813 = add i32 %12811, %12812
  store i32 %12813, ptr %1605, align 4
  br label %addFloat32Sigs.exit44

12814:                                            ; preds = %12693
  %12815 = load i32, ptr %1609, align 4
  %12816 = icmp eq i32 %12815, 0
  br i1 %12816, label %12817, label %12820

12817:                                            ; preds = %12814
  %12818 = load i32, ptr %1615, align 4
  %12819 = add nsw i32 %12818, 1
  store i32 %12819, ptr %1615, align 4
  br label %12823

12820:                                            ; preds = %12814
  %12821 = load i32, ptr %1612, align 4
  %12822 = or i32 %12821, 536870912
  store i32 %12822, ptr %1612, align 4
  br label %12823

12823:                                            ; preds = %12820, %12817
  %12824 = load i32, ptr %1612, align 4
  %12825 = load i32, ptr %1615, align 4
  %12826 = sub nsw i32 0, %12825
  store i32 %12824, ptr %1565, align 4
  store i32 %12826, ptr %1566, align 4
  store ptr %1612, ptr %1567, align 8
  %12827 = load i32, ptr %1566, align 4
  %12828 = icmp eq i32 %12827, 0
  br i1 %12828, label %12829, label %12831

12829:                                            ; preds = %12823
  %12830 = load i32, ptr %1565, align 4
  store i32 %12830, ptr %1568, align 4
  br label %shift32RightJamming.exit50

12831:                                            ; preds = %12823
  %12832 = load i32, ptr %1566, align 4
  %12833 = icmp slt i32 %12832, 32
  br i1 %12833, label %12834, label %12846

12834:                                            ; preds = %12831
  %12835 = load i32, ptr %1565, align 4
  %12836 = load i32, ptr %1566, align 4
  %12837 = lshr i32 %12835, %12836
  %12838 = load i32, ptr %1565, align 4
  %12839 = load i32, ptr %1566, align 4
  %12840 = sub nsw i32 0, %12839
  %12841 = and i32 %12840, 31
  %12842 = shl i32 %12838, %12841
  %12843 = icmp ne i32 %12842, 0
  %12844 = zext i1 %12843 to i32
  %12845 = or i32 %12837, %12844
  store i32 %12845, ptr %1568, align 4
  br label %12850

12846:                                            ; preds = %12831
  %12847 = load i32, ptr %1565, align 4
  %12848 = icmp ne i32 %12847, 0
  %12849 = zext i1 %12848 to i32
  store i32 %12849, ptr %1568, align 4
  br label %12850

12850:                                            ; preds = %12846, %12834
  br label %shift32RightJamming.exit50

shift32RightJamming.exit50:                       ; preds = %12829, %12850
  %12851 = load i32, ptr %1568, align 4
  %12852 = load ptr, ptr %1567, align 8
  store i32 %12851, ptr %12852, align 4
  %12853 = load i32, ptr %1610, align 4
  store i32 %12853, ptr %1611, align 4
  br label %12992

12854:                                            ; preds = %12690
  %12855 = load i32, ptr %1609, align 4
  %12856 = icmp eq i32 %12855, 255
  br i1 %12856, label %12857, label %12970

12857:                                            ; preds = %12854
  %12858 = load i32, ptr %1612, align 4
  %12859 = load i32, ptr %1613, align 4
  %12860 = or i32 %12858, %12859
  %12861 = icmp ne i32 %12860, 0
  br i1 %12861, label %12862, label %12968

12862:                                            ; preds = %12857
  %12863 = load i32, ptr %1606, align 4
  %12864 = load i32, ptr %1607, align 4
  store i32 %12863, ptr %1575, align 4
  store i32 %12864, ptr %1576, align 4
  %12865 = load i32, ptr %1575, align 4
  store i32 %12865, ptr %1569, align 4
  %12866 = load i32, ptr %1569, align 4
  %12867 = shl i32 %12866, 1
  %12868 = icmp ult i32 -16777216, %12867
  %12869 = zext i1 %12868 to i32
  store i32 %12869, ptr %1577, align 4
  %12870 = load i32, ptr %1575, align 4
  store i32 %12870, ptr %1570, align 4
  %12871 = load i32, ptr %1570, align 4
  %12872 = lshr i32 %12871, 22
  %12873 = and i32 %12872, 511
  %12874 = icmp eq i32 %12873, 510
  br i1 %12874, label %12875, label %float32_is_signaling_nan.exit49

12875:                                            ; preds = %12862
  %12876 = load i32, ptr %1570, align 4
  %12877 = and i32 %12876, 4194303
  %12878 = icmp ne i32 %12877, 0
  br label %float32_is_signaling_nan.exit49

float32_is_signaling_nan.exit49:                  ; preds = %12862, %12875
  %12879 = phi i1 [ false, %12862 ], [ %12878, %12875 ]
  %12880 = zext i1 %12879 to i32
  store i32 %12880, ptr %1578, align 4
  %12881 = load i32, ptr %1576, align 4
  store i32 %12881, ptr %1571, align 4
  %12882 = load i32, ptr %1571, align 4
  %12883 = shl i32 %12882, 1
  %12884 = icmp ult i32 -16777216, %12883
  %12885 = zext i1 %12884 to i32
  store i32 %12885, ptr %1579, align 4
  %12886 = load i32, ptr %1576, align 4
  store i32 %12886, ptr %1572, align 4
  %12887 = load i32, ptr %1572, align 4
  %12888 = lshr i32 %12887, 22
  %12889 = and i32 %12888, 511
  %12890 = icmp eq i32 %12889, 510
  br i1 %12890, label %12891, label %float32_is_signaling_nan.exit48

12891:                                            ; preds = %float32_is_signaling_nan.exit49
  %12892 = load i32, ptr %1572, align 4
  %12893 = and i32 %12892, 4194303
  %12894 = icmp ne i32 %12893, 0
  br label %float32_is_signaling_nan.exit48

float32_is_signaling_nan.exit48:                  ; preds = %float32_is_signaling_nan.exit49, %12891
  %12895 = phi i1 [ false, %float32_is_signaling_nan.exit49 ], [ %12894, %12891 ]
  %12896 = zext i1 %12895 to i32
  store i32 %12896, ptr %1580, align 4
  %12897 = load i32, ptr %1575, align 4
  %12898 = or i32 %12897, 4194304
  store i32 %12898, ptr %1575, align 4
  %12899 = load i32, ptr %1576, align 4
  %12900 = or i32 %12899, 4194304
  store i32 %12900, ptr %1576, align 4
  %12901 = load i32, ptr %1578, align 4
  %12902 = load i32, ptr %1580, align 4
  %12903 = or i32 %12901, %12902
  %12904 = icmp ne i32 %12903, 0
  br i1 %12904, label %12905, label %12909

12905:                                            ; preds = %float32_is_signaling_nan.exit48
  store i32 16, ptr %1573, align 4
  %12906 = load i32, ptr %1573, align 4
  %12907 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %12908 = or i32 %12907, %12906
  store i32 %12908, ptr @movlite_inline_float_exception_flags, align 4
  br label %12909

12909:                                            ; preds = %12905, %float32_is_signaling_nan.exit48
  %12910 = load i32, ptr %1578, align 4
  %12911 = icmp ne i32 %12910, 0
  br i1 %12911, label %12912, label %12925

12912:                                            ; preds = %12909
  %12913 = load i32, ptr %1580, align 4
  %12914 = icmp ne i32 %12913, 0
  br i1 %12914, label %12915, label %12916

12915:                                            ; preds = %12912
  br label %12939

12916:                                            ; preds = %12912
  %12917 = load i32, ptr %1579, align 4
  %12918 = icmp ne i32 %12917, 0
  br i1 %12918, label %12919, label %12921

12919:                                            ; preds = %12916
  %12920 = load i32, ptr %1576, align 4
  br label %12923

12921:                                            ; preds = %12916
  %12922 = load i32, ptr %1575, align 4
  br label %12923

12923:                                            ; preds = %12921, %12919
  %12924 = phi i32 [ %12920, %12919 ], [ %12922, %12921 ]
  store i32 %12924, ptr %1574, align 4
  br label %propagateFloat32NaN.exit47

12925:                                            ; preds = %12909
  %12926 = load i32, ptr %1577, align 4
  %12927 = icmp ne i32 %12926, 0
  br i1 %12927, label %12928, label %12965

12928:                                            ; preds = %12925
  %12929 = load i32, ptr %1580, align 4
  %12930 = load i32, ptr %1579, align 4
  %12931 = icmp ne i32 %12930, 0
  %12932 = xor i1 %12931, true
  %12933 = zext i1 %12932 to i32
  %12934 = or i32 %12929, %12933
  %12935 = icmp ne i32 %12934, 0
  br i1 %12935, label %12936, label %12938

12936:                                            ; preds = %12928
  %12937 = load i32, ptr %1575, align 4
  store i32 %12937, ptr %1574, align 4
  br label %propagateFloat32NaN.exit47

12938:                                            ; preds = %12928
  br label %12939

12939:                                            ; preds = %12938, %12915
  %12940 = load i32, ptr %1575, align 4
  %12941 = shl i32 %12940, 1
  %12942 = load i32, ptr %1576, align 4
  %12943 = shl i32 %12942, 1
  %12944 = icmp ult i32 %12941, %12943
  br i1 %12944, label %12945, label %12947

12945:                                            ; preds = %12939
  %12946 = load i32, ptr %1576, align 4
  store i32 %12946, ptr %1574, align 4
  br label %propagateFloat32NaN.exit47

12947:                                            ; preds = %12939
  %12948 = load i32, ptr %1576, align 4
  %12949 = shl i32 %12948, 1
  %12950 = load i32, ptr %1575, align 4
  %12951 = shl i32 %12950, 1
  %12952 = icmp ult i32 %12949, %12951
  br i1 %12952, label %12953, label %12955

12953:                                            ; preds = %12947
  %12954 = load i32, ptr %1575, align 4
  store i32 %12954, ptr %1574, align 4
  br label %propagateFloat32NaN.exit47

12955:                                            ; preds = %12947
  %12956 = load i32, ptr %1575, align 4
  %12957 = load i32, ptr %1576, align 4
  %12958 = icmp ult i32 %12956, %12957
  br i1 %12958, label %12959, label %12961

12959:                                            ; preds = %12955
  %12960 = load i32, ptr %1575, align 4
  br label %12963

12961:                                            ; preds = %12955
  %12962 = load i32, ptr %1576, align 4
  br label %12963

12963:                                            ; preds = %12961, %12959
  %12964 = phi i32 [ %12960, %12959 ], [ %12962, %12961 ]
  store i32 %12964, ptr %1574, align 4
  br label %propagateFloat32NaN.exit47

12965:                                            ; preds = %12925
  %12966 = load i32, ptr %1576, align 4
  store i32 %12966, ptr %1574, align 4
  br label %propagateFloat32NaN.exit47

propagateFloat32NaN.exit47:                       ; preds = %12923, %12936, %12945, %12953, %12963, %12965
  %12967 = load i32, ptr %1574, align 4
  store i32 %12967, ptr %1605, align 4
  br label %addFloat32Sigs.exit44

12968:                                            ; preds = %12857
  %12969 = load i32, ptr %1606, align 4
  store i32 %12969, ptr %1605, align 4
  br label %addFloat32Sigs.exit44

12970:                                            ; preds = %12854
  %12971 = load i32, ptr %1609, align 4
  %12972 = icmp eq i32 %12971, 0
  br i1 %12972, label %12973, label %12986

12973:                                            ; preds = %12970
  %12974 = load i32, ptr %1608, align 4
  %12975 = load i32, ptr %1612, align 4
  %12976 = load i32, ptr %1613, align 4
  %12977 = add i32 %12975, %12976
  %12978 = lshr i32 %12977, 6
  store i32 %12974, ptr %1581, align 4
  store i32 0, ptr %1582, align 4
  store i32 %12978, ptr %1583, align 4
  %12979 = load i32, ptr %1581, align 4
  %12980 = shl i32 %12979, 31
  %12981 = load i32, ptr %1582, align 4
  %12982 = shl i32 %12981, 23
  %12983 = add i32 %12980, %12982
  %12984 = load i32, ptr %1583, align 4
  %12985 = add i32 %12983, %12984
  store i32 %12985, ptr %1605, align 4
  br label %addFloat32Sigs.exit44

12986:                                            ; preds = %12970
  %12987 = load i32, ptr %1612, align 4
  %12988 = add i32 1073741824, %12987
  %12989 = load i32, ptr %1613, align 4
  %12990 = add i32 %12988, %12989
  store i32 %12990, ptr %1614, align 4
  %12991 = load i32, ptr %1609, align 4
  store i32 %12991, ptr %1611, align 4
  br label %13010

12992:                                            ; preds = %shift32RightJamming.exit50, %shift32RightJamming.exit54
  %12993 = load i32, ptr %1612, align 4
  %12994 = or i32 %12993, 536870912
  store i32 %12994, ptr %1612, align 4
  %12995 = load i32, ptr %1612, align 4
  %12996 = load i32, ptr %1613, align 4
  %12997 = add i32 %12995, %12996
  %12998 = shl i32 %12997, 1
  store i32 %12998, ptr %1614, align 4
  %12999 = load i32, ptr %1611, align 4
  %13000 = add nsw i32 %12999, -1
  store i32 %13000, ptr %1611, align 4
  %13001 = load i32, ptr %1614, align 4
  %13002 = icmp slt i32 %13001, 0
  br i1 %13002, label %13003, label %13009

13003:                                            ; preds = %12992
  %13004 = load i32, ptr %1612, align 4
  %13005 = load i32, ptr %1613, align 4
  %13006 = add i32 %13004, %13005
  store i32 %13006, ptr %1614, align 4
  %13007 = load i32, ptr %1611, align 4
  %13008 = add nsw i32 %13007, 1
  store i32 %13008, ptr %1611, align 4
  br label %13009

13009:                                            ; preds = %13003, %12992
  br label %13010

13010:                                            ; preds = %13009, %12986
  %13011 = load i32, ptr %1608, align 4
  %13012 = load i32, ptr %1611, align 4
  %13013 = load i32, ptr %1614, align 4
  store i32 %13011, ptr %1597, align 4
  store i32 %13012, ptr %1598, align 4
  store i32 %13013, ptr %1599, align 4
  %13014 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %13014, ptr %1600, align 4
  %13015 = load i32, ptr %1600, align 4
  %13016 = icmp eq i32 %13015, 0
  %13017 = zext i1 %13016 to i32
  store i32 %13017, ptr %1601, align 4
  store i32 64, ptr %1602, align 4
  %13018 = load i32, ptr %1601, align 4
  %13019 = icmp ne i32 %13018, 0
  br i1 %13019, label %13039, label %13020

13020:                                            ; preds = %13010
  %13021 = load i32, ptr %1600, align 4
  %13022 = icmp eq i32 %13021, 1
  br i1 %13022, label %13023, label %13024

13023:                                            ; preds = %13020
  store i32 0, ptr %1602, align 4
  br label %13038

13024:                                            ; preds = %13020
  store i32 127, ptr %1602, align 4
  %13025 = load i32, ptr %1597, align 4
  %13026 = icmp ne i32 %13025, 0
  br i1 %13026, label %13027, label %13032

13027:                                            ; preds = %13024
  %13028 = load i32, ptr %1600, align 4
  %13029 = icmp eq i32 %13028, 3
  br i1 %13029, label %13030, label %13031

13030:                                            ; preds = %13027
  store i32 0, ptr %1602, align 4
  br label %13031

13031:                                            ; preds = %13030, %13027
  br label %13037

13032:                                            ; preds = %13024
  %13033 = load i32, ptr %1600, align 4
  %13034 = icmp eq i32 %13033, 2
  br i1 %13034, label %13035, label %13036

13035:                                            ; preds = %13032
  store i32 0, ptr %1602, align 4
  br label %13036

13036:                                            ; preds = %13035, %13032
  br label %13037

13037:                                            ; preds = %13036, %13031
  br label %13038

13038:                                            ; preds = %13037, %13023
  br label %13039

13039:                                            ; preds = %13038, %13010
  %13040 = load i32, ptr %1599, align 4
  %13041 = and i32 %13040, 127
  store i32 %13041, ptr %1603, align 4
  %13042 = load i32, ptr %1598, align 4
  %13043 = trunc i32 %13042 to i16
  %13044 = zext i16 %13043 to i32
  %13045 = icmp sle i32 253, %13044
  br i1 %13045, label %13046, label %13132

13046:                                            ; preds = %13039
  %13047 = load i32, ptr %1598, align 4
  %13048 = icmp slt i32 253, %13047
  br i1 %13048, label %13057, label %13049

13049:                                            ; preds = %13046
  %13050 = load i32, ptr %1598, align 4
  %13051 = icmp eq i32 %13050, 253
  br i1 %13051, label %13052, label %13073

13052:                                            ; preds = %13049
  %13053 = load i32, ptr %1599, align 4
  %13054 = load i32, ptr %1602, align 4
  %13055 = add i32 %13053, %13054
  %13056 = icmp slt i32 %13055, 0
  br i1 %13056, label %13057, label %13073

13057:                                            ; preds = %13052, %13046
  store i32 5, ptr %1584, align 4
  %13058 = load i32, ptr %1584, align 4
  %13059 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13060 = or i32 %13059, %13058
  store i32 %13060, ptr @movlite_inline_float_exception_flags, align 4
  %13061 = load i32, ptr %1597, align 4
  store i32 %13061, ptr %1585, align 4
  store i32 255, ptr %1586, align 4
  store i32 0, ptr %1587, align 4
  %13062 = load i32, ptr %1585, align 4
  %13063 = shl i32 %13062, 31
  %13064 = load i32, ptr %1586, align 4
  %13065 = shl i32 %13064, 23
  %13066 = add i32 %13063, %13065
  %13067 = load i32, ptr %1587, align 4
  %13068 = add i32 %13066, %13067
  %13069 = load i32, ptr %1602, align 4
  %13070 = icmp eq i32 %13069, 0
  %13071 = zext i1 %13070 to i32
  %13072 = sub i32 %13068, %13071
  store i32 %13072, ptr %1596, align 4
  br label %roundAndPackFloat32.exit45

13073:                                            ; preds = %13052, %13049
  %13074 = load i32, ptr %1598, align 4
  %13075 = icmp slt i32 %13074, 0
  br i1 %13075, label %13076, label %13131

13076:                                            ; preds = %13073
  %13077 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %13078 = icmp eq i32 %13077, 1
  br i1 %13078, label %13087, label %13079

13079:                                            ; preds = %13076
  %13080 = load i32, ptr %1598, align 4
  %13081 = icmp slt i32 %13080, -1
  br i1 %13081, label %13087, label %13082

13082:                                            ; preds = %13079
  %13083 = load i32, ptr %1599, align 4
  %13084 = load i32, ptr %1602, align 4
  %13085 = add i32 %13083, %13084
  %13086 = icmp ult i32 %13085, -2147483648
  br label %13087

13087:                                            ; preds = %13082, %13079, %13076
  %13088 = phi i1 [ true, %13079 ], [ true, %13076 ], [ %13086, %13082 ]
  %13089 = zext i1 %13088 to i32
  store i32 %13089, ptr %1604, align 4
  %13090 = load i32, ptr %1599, align 4
  %13091 = load i32, ptr %1598, align 4
  %13092 = sub nsw i32 0, %13091
  store i32 %13090, ptr %1588, align 4
  store i32 %13092, ptr %1589, align 4
  store ptr %1599, ptr %1590, align 8
  %13093 = load i32, ptr %1589, align 4
  %13094 = icmp eq i32 %13093, 0
  br i1 %13094, label %13095, label %13097

13095:                                            ; preds = %13087
  %13096 = load i32, ptr %1588, align 4
  store i32 %13096, ptr %1591, align 4
  br label %shift32RightJamming.exit46

13097:                                            ; preds = %13087
  %13098 = load i32, ptr %1589, align 4
  %13099 = icmp slt i32 %13098, 32
  br i1 %13099, label %13100, label %13112

13100:                                            ; preds = %13097
  %13101 = load i32, ptr %1588, align 4
  %13102 = load i32, ptr %1589, align 4
  %13103 = lshr i32 %13101, %13102
  %13104 = load i32, ptr %1588, align 4
  %13105 = load i32, ptr %1589, align 4
  %13106 = sub nsw i32 0, %13105
  %13107 = and i32 %13106, 31
  %13108 = shl i32 %13104, %13107
  %13109 = icmp ne i32 %13108, 0
  %13110 = zext i1 %13109 to i32
  %13111 = or i32 %13103, %13110
  store i32 %13111, ptr %1591, align 4
  br label %13116

13112:                                            ; preds = %13097
  %13113 = load i32, ptr %1588, align 4
  %13114 = icmp ne i32 %13113, 0
  %13115 = zext i1 %13114 to i32
  store i32 %13115, ptr %1591, align 4
  br label %13116

13116:                                            ; preds = %13112, %13100
  br label %shift32RightJamming.exit46

shift32RightJamming.exit46:                       ; preds = %13095, %13116
  %13117 = load i32, ptr %1591, align 4
  %13118 = load ptr, ptr %1590, align 8
  store i32 %13117, ptr %13118, align 4
  store i32 0, ptr %1598, align 4
  %13119 = load i32, ptr %1599, align 4
  %13120 = and i32 %13119, 127
  store i32 %13120, ptr %1603, align 4
  %13121 = load i32, ptr %1604, align 4
  %13122 = icmp ne i32 %13121, 0
  br i1 %13122, label %13123, label %13130

13123:                                            ; preds = %shift32RightJamming.exit46
  %13124 = load i32, ptr %1603, align 4
  %13125 = icmp ne i32 %13124, 0
  br i1 %13125, label %13126, label %13130

13126:                                            ; preds = %13123
  store i32 2, ptr %1592, align 4
  %13127 = load i32, ptr %1592, align 4
  %13128 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13129 = or i32 %13128, %13127
  store i32 %13129, ptr @movlite_inline_float_exception_flags, align 4
  br label %13130

13130:                                            ; preds = %13126, %13123, %shift32RightJamming.exit46
  br label %13131

13131:                                            ; preds = %13130, %13073
  br label %13132

13132:                                            ; preds = %13131, %13039
  %13133 = load i32, ptr %1603, align 4
  %13134 = icmp ne i32 %13133, 0
  br i1 %13134, label %13135, label %13138

13135:                                            ; preds = %13132
  %13136 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13137 = or i32 %13136, 1
  store i32 %13137, ptr @movlite_inline_float_exception_flags, align 4
  br label %13138

13138:                                            ; preds = %13135, %13132
  %13139 = load i32, ptr %1599, align 4
  %13140 = load i32, ptr %1602, align 4
  %13141 = add i32 %13139, %13140
  %13142 = lshr i32 %13141, 7
  store i32 %13142, ptr %1599, align 4
  %13143 = load i32, ptr %1603, align 4
  %13144 = xor i32 %13143, 64
  %13145 = icmp eq i32 %13144, 0
  %13146 = zext i1 %13145 to i32
  %13147 = load i32, ptr %1601, align 4
  %13148 = and i32 %13146, %13147
  %13149 = xor i32 %13148, -1
  %13150 = load i32, ptr %1599, align 4
  %13151 = and i32 %13150, %13149
  store i32 %13151, ptr %1599, align 4
  %13152 = load i32, ptr %1599, align 4
  %13153 = icmp eq i32 %13152, 0
  br i1 %13153, label %13154, label %13155

13154:                                            ; preds = %13138
  store i32 0, ptr %1598, align 4
  br label %13155

13155:                                            ; preds = %13154, %13138
  %13156 = load i32, ptr %1597, align 4
  %13157 = load i32, ptr %1598, align 4
  %13158 = load i32, ptr %1599, align 4
  store i32 %13156, ptr %1593, align 4
  store i32 %13157, ptr %1594, align 4
  store i32 %13158, ptr %1595, align 4
  %13159 = load i32, ptr %1593, align 4
  %13160 = shl i32 %13159, 31
  %13161 = load i32, ptr %1594, align 4
  %13162 = shl i32 %13161, 23
  %13163 = add i32 %13160, %13162
  %13164 = load i32, ptr %1595, align 4
  %13165 = add i32 %13163, %13164
  store i32 %13165, ptr %1596, align 4
  br label %roundAndPackFloat32.exit45

roundAndPackFloat32.exit45:                       ; preds = %13057, %13155
  %13166 = load i32, ptr %1596, align 4
  store i32 %13166, ptr %1605, align 4
  br label %addFloat32Sigs.exit44

addFloat32Sigs.exit44:                            ; preds = %propagateFloat32NaN.exit55, %12649, %propagateFloat32NaN.exit51, %12805, %propagateFloat32NaN.exit47, %12968, %12973, %roundAndPackFloat32.exit45
  %13167 = load i32, ptr %1605, align 4
  store i32 %13167, ptr %1616, align 4
  br label %float32_sub.exit

float32_sub.exit:                                 ; preds = %subFloat32Sigs.exit58, %addFloat32Sigs.exit44
  %13168 = load i32, ptr %1616, align 4
  %13169 = bitcast i32 %13168 to float
  %13170 = load float, ptr %2016, align 4
  %13171 = bitcast float %13169 to i32
  %13172 = bitcast float %13170 to i32
  store i32 %13171, ptr %1803, align 4
  store i32 %13172, ptr %1804, align 4
  %13173 = load i32, ptr %1803, align 4
  store i32 %13173, ptr %1621, align 4
  %13174 = load i32, ptr %1621, align 4
  %13175 = lshr i32 %13174, 31
  store i32 %13175, ptr %1805, align 4
  %13176 = load i32, ptr %1804, align 4
  store i32 %13176, ptr %1622, align 4
  %13177 = load i32, ptr %1622, align 4
  %13178 = lshr i32 %13177, 31
  store i32 %13178, ptr %1806, align 4
  %13179 = load i32, ptr %1805, align 4
  %13180 = load i32, ptr %1806, align 4
  %13181 = icmp eq i32 %13179, %13180
  br i1 %13181, label %13182, label %13840

13182:                                            ; preds = %float32_sub.exit
  %13183 = load i32, ptr %1803, align 4
  %13184 = load i32, ptr %1804, align 4
  %13185 = load i32, ptr %1805, align 4
  store i32 %13183, ptr %1699, align 4
  store i32 %13184, ptr %1700, align 4
  store i32 %13185, ptr %1701, align 4
  %13186 = load i32, ptr %1699, align 4
  store i32 %13186, ptr %1623, align 4
  %13187 = load i32, ptr %1623, align 4
  %13188 = and i32 %13187, 8388607
  store i32 %13188, ptr %1705, align 4
  %13189 = load i32, ptr %1699, align 4
  store i32 %13189, ptr %1624, align 4
  %13190 = load i32, ptr %1624, align 4
  %13191 = lshr i32 %13190, 23
  %13192 = and i32 %13191, 255
  store i32 %13192, ptr %1702, align 4
  %13193 = load i32, ptr %1700, align 4
  store i32 %13193, ptr %1625, align 4
  %13194 = load i32, ptr %1625, align 4
  %13195 = and i32 %13194, 8388607
  store i32 %13195, ptr %1706, align 4
  %13196 = load i32, ptr %1700, align 4
  store i32 %13196, ptr %1626, align 4
  %13197 = load i32, ptr %1626, align 4
  %13198 = lshr i32 %13197, 23
  %13199 = and i32 %13198, 255
  store i32 %13199, ptr %1703, align 4
  %13200 = load i32, ptr %1702, align 4
  %13201 = load i32, ptr %1703, align 4
  %13202 = sub nsw i32 %13200, %13201
  store i32 %13202, ptr %1708, align 4
  %13203 = load i32, ptr %1705, align 4
  %13204 = shl i32 %13203, 6
  store i32 %13204, ptr %1705, align 4
  %13205 = load i32, ptr %1706, align 4
  %13206 = shl i32 %13205, 6
  store i32 %13206, ptr %1706, align 4
  %13207 = load i32, ptr %1708, align 4
  %13208 = icmp slt i32 0, %13207
  br i1 %13208, label %13209, label %13362

13209:                                            ; preds = %13182
  %13210 = load i32, ptr %1702, align 4
  %13211 = icmp eq i32 %13210, 255
  br i1 %13211, label %13212, label %13323

13212:                                            ; preds = %13209
  %13213 = load i32, ptr %1705, align 4
  %13214 = icmp ne i32 %13213, 0
  br i1 %13214, label %13215, label %13321

13215:                                            ; preds = %13212
  %13216 = load i32, ptr %1699, align 4
  %13217 = load i32, ptr %1700, align 4
  store i32 %13216, ptr %1633, align 4
  store i32 %13217, ptr %1634, align 4
  %13218 = load i32, ptr %1633, align 4
  store i32 %13218, ptr %1627, align 4
  %13219 = load i32, ptr %1627, align 4
  %13220 = shl i32 %13219, 1
  %13221 = icmp ult i32 -16777216, %13220
  %13222 = zext i1 %13221 to i32
  store i32 %13222, ptr %1635, align 4
  %13223 = load i32, ptr %1633, align 4
  store i32 %13223, ptr %1628, align 4
  %13224 = load i32, ptr %1628, align 4
  %13225 = lshr i32 %13224, 22
  %13226 = and i32 %13225, 511
  %13227 = icmp eq i32 %13226, 510
  br i1 %13227, label %13228, label %float32_is_signaling_nan.exit43

13228:                                            ; preds = %13215
  %13229 = load i32, ptr %1628, align 4
  %13230 = and i32 %13229, 4194303
  %13231 = icmp ne i32 %13230, 0
  br label %float32_is_signaling_nan.exit43

float32_is_signaling_nan.exit43:                  ; preds = %13215, %13228
  %13232 = phi i1 [ false, %13215 ], [ %13231, %13228 ]
  %13233 = zext i1 %13232 to i32
  store i32 %13233, ptr %1636, align 4
  %13234 = load i32, ptr %1634, align 4
  store i32 %13234, ptr %1629, align 4
  %13235 = load i32, ptr %1629, align 4
  %13236 = shl i32 %13235, 1
  %13237 = icmp ult i32 -16777216, %13236
  %13238 = zext i1 %13237 to i32
  store i32 %13238, ptr %1637, align 4
  %13239 = load i32, ptr %1634, align 4
  store i32 %13239, ptr %1630, align 4
  %13240 = load i32, ptr %1630, align 4
  %13241 = lshr i32 %13240, 22
  %13242 = and i32 %13241, 511
  %13243 = icmp eq i32 %13242, 510
  br i1 %13243, label %13244, label %float32_is_signaling_nan.exit42

13244:                                            ; preds = %float32_is_signaling_nan.exit43
  %13245 = load i32, ptr %1630, align 4
  %13246 = and i32 %13245, 4194303
  %13247 = icmp ne i32 %13246, 0
  br label %float32_is_signaling_nan.exit42

float32_is_signaling_nan.exit42:                  ; preds = %float32_is_signaling_nan.exit43, %13244
  %13248 = phi i1 [ false, %float32_is_signaling_nan.exit43 ], [ %13247, %13244 ]
  %13249 = zext i1 %13248 to i32
  store i32 %13249, ptr %1638, align 4
  %13250 = load i32, ptr %1633, align 4
  %13251 = or i32 %13250, 4194304
  store i32 %13251, ptr %1633, align 4
  %13252 = load i32, ptr %1634, align 4
  %13253 = or i32 %13252, 4194304
  store i32 %13253, ptr %1634, align 4
  %13254 = load i32, ptr %1636, align 4
  %13255 = load i32, ptr %1638, align 4
  %13256 = or i32 %13254, %13255
  %13257 = icmp ne i32 %13256, 0
  br i1 %13257, label %13258, label %13262

13258:                                            ; preds = %float32_is_signaling_nan.exit42
  store i32 16, ptr %1631, align 4
  %13259 = load i32, ptr %1631, align 4
  %13260 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13261 = or i32 %13260, %13259
  store i32 %13261, ptr @movlite_inline_float_exception_flags, align 4
  br label %13262

13262:                                            ; preds = %13258, %float32_is_signaling_nan.exit42
  %13263 = load i32, ptr %1636, align 4
  %13264 = icmp ne i32 %13263, 0
  br i1 %13264, label %13265, label %13278

13265:                                            ; preds = %13262
  %13266 = load i32, ptr %1638, align 4
  %13267 = icmp ne i32 %13266, 0
  br i1 %13267, label %13268, label %13269

13268:                                            ; preds = %13265
  br label %13292

13269:                                            ; preds = %13265
  %13270 = load i32, ptr %1637, align 4
  %13271 = icmp ne i32 %13270, 0
  br i1 %13271, label %13272, label %13274

13272:                                            ; preds = %13269
  %13273 = load i32, ptr %1634, align 4
  br label %13276

13274:                                            ; preds = %13269
  %13275 = load i32, ptr %1633, align 4
  br label %13276

13276:                                            ; preds = %13274, %13272
  %13277 = phi i32 [ %13273, %13272 ], [ %13275, %13274 ]
  store i32 %13277, ptr %1632, align 4
  br label %propagateFloat32NaN.exit41

13278:                                            ; preds = %13262
  %13279 = load i32, ptr %1635, align 4
  %13280 = icmp ne i32 %13279, 0
  br i1 %13280, label %13281, label %13318

13281:                                            ; preds = %13278
  %13282 = load i32, ptr %1638, align 4
  %13283 = load i32, ptr %1637, align 4
  %13284 = icmp ne i32 %13283, 0
  %13285 = xor i1 %13284, true
  %13286 = zext i1 %13285 to i32
  %13287 = or i32 %13282, %13286
  %13288 = icmp ne i32 %13287, 0
  br i1 %13288, label %13289, label %13291

13289:                                            ; preds = %13281
  %13290 = load i32, ptr %1633, align 4
  store i32 %13290, ptr %1632, align 4
  br label %propagateFloat32NaN.exit41

13291:                                            ; preds = %13281
  br label %13292

13292:                                            ; preds = %13291, %13268
  %13293 = load i32, ptr %1633, align 4
  %13294 = shl i32 %13293, 1
  %13295 = load i32, ptr %1634, align 4
  %13296 = shl i32 %13295, 1
  %13297 = icmp ult i32 %13294, %13296
  br i1 %13297, label %13298, label %13300

13298:                                            ; preds = %13292
  %13299 = load i32, ptr %1634, align 4
  store i32 %13299, ptr %1632, align 4
  br label %propagateFloat32NaN.exit41

13300:                                            ; preds = %13292
  %13301 = load i32, ptr %1634, align 4
  %13302 = shl i32 %13301, 1
  %13303 = load i32, ptr %1633, align 4
  %13304 = shl i32 %13303, 1
  %13305 = icmp ult i32 %13302, %13304
  br i1 %13305, label %13306, label %13308

13306:                                            ; preds = %13300
  %13307 = load i32, ptr %1633, align 4
  store i32 %13307, ptr %1632, align 4
  br label %propagateFloat32NaN.exit41

13308:                                            ; preds = %13300
  %13309 = load i32, ptr %1633, align 4
  %13310 = load i32, ptr %1634, align 4
  %13311 = icmp ult i32 %13309, %13310
  br i1 %13311, label %13312, label %13314

13312:                                            ; preds = %13308
  %13313 = load i32, ptr %1633, align 4
  br label %13316

13314:                                            ; preds = %13308
  %13315 = load i32, ptr %1634, align 4
  br label %13316

13316:                                            ; preds = %13314, %13312
  %13317 = phi i32 [ %13313, %13312 ], [ %13315, %13314 ]
  store i32 %13317, ptr %1632, align 4
  br label %propagateFloat32NaN.exit41

13318:                                            ; preds = %13278
  %13319 = load i32, ptr %1634, align 4
  store i32 %13319, ptr %1632, align 4
  br label %propagateFloat32NaN.exit41

propagateFloat32NaN.exit41:                       ; preds = %13276, %13289, %13298, %13306, %13316, %13318
  %13320 = load i32, ptr %1632, align 4
  store i32 %13320, ptr %1698, align 4
  br label %addFloat32Sigs.exit

13321:                                            ; preds = %13212
  %13322 = load i32, ptr %1699, align 4
  store i32 %13322, ptr %1698, align 4
  br label %addFloat32Sigs.exit

13323:                                            ; preds = %13209
  %13324 = load i32, ptr %1703, align 4
  %13325 = icmp eq i32 %13324, 0
  br i1 %13325, label %13326, label %13329

13326:                                            ; preds = %13323
  %13327 = load i32, ptr %1708, align 4
  %13328 = add nsw i32 %13327, -1
  store i32 %13328, ptr %1708, align 4
  br label %13332

13329:                                            ; preds = %13323
  %13330 = load i32, ptr %1706, align 4
  %13331 = or i32 %13330, 536870912
  store i32 %13331, ptr %1706, align 4
  br label %13332

13332:                                            ; preds = %13329, %13326
  %13333 = load i32, ptr %1706, align 4
  %13334 = load i32, ptr %1708, align 4
  store i32 %13333, ptr %1639, align 4
  store i32 %13334, ptr %1640, align 4
  store ptr %1706, ptr %1641, align 8
  %13335 = load i32, ptr %1640, align 4
  %13336 = icmp eq i32 %13335, 0
  br i1 %13336, label %13337, label %13339

13337:                                            ; preds = %13332
  %13338 = load i32, ptr %1639, align 4
  store i32 %13338, ptr %1642, align 4
  br label %shift32RightJamming.exit40

13339:                                            ; preds = %13332
  %13340 = load i32, ptr %1640, align 4
  %13341 = icmp slt i32 %13340, 32
  br i1 %13341, label %13342, label %13354

13342:                                            ; preds = %13339
  %13343 = load i32, ptr %1639, align 4
  %13344 = load i32, ptr %1640, align 4
  %13345 = lshr i32 %13343, %13344
  %13346 = load i32, ptr %1639, align 4
  %13347 = load i32, ptr %1640, align 4
  %13348 = sub nsw i32 0, %13347
  %13349 = and i32 %13348, 31
  %13350 = shl i32 %13346, %13349
  %13351 = icmp ne i32 %13350, 0
  %13352 = zext i1 %13351 to i32
  %13353 = or i32 %13345, %13352
  store i32 %13353, ptr %1642, align 4
  br label %13358

13354:                                            ; preds = %13339
  %13355 = load i32, ptr %1639, align 4
  %13356 = icmp ne i32 %13355, 0
  %13357 = zext i1 %13356 to i32
  store i32 %13357, ptr %1642, align 4
  br label %13358

13358:                                            ; preds = %13354, %13342
  br label %shift32RightJamming.exit40

shift32RightJamming.exit40:                       ; preds = %13337, %13358
  %13359 = load i32, ptr %1642, align 4
  %13360 = load ptr, ptr %1641, align 8
  store i32 %13359, ptr %13360, align 4
  %13361 = load i32, ptr %1702, align 4
  store i32 %13361, ptr %1704, align 4
  br label %13664

13362:                                            ; preds = %13182
  %13363 = load i32, ptr %1708, align 4
  %13364 = icmp slt i32 %13363, 0
  br i1 %13364, label %13365, label %13526

13365:                                            ; preds = %13362
  %13366 = load i32, ptr %1703, align 4
  %13367 = icmp eq i32 %13366, 255
  br i1 %13367, label %13368, label %13486

13368:                                            ; preds = %13365
  %13369 = load i32, ptr %1706, align 4
  %13370 = icmp ne i32 %13369, 0
  br i1 %13370, label %13371, label %13477

13371:                                            ; preds = %13368
  %13372 = load i32, ptr %1699, align 4
  %13373 = load i32, ptr %1700, align 4
  store i32 %13372, ptr %1649, align 4
  store i32 %13373, ptr %1650, align 4
  %13374 = load i32, ptr %1649, align 4
  store i32 %13374, ptr %1643, align 4
  %13375 = load i32, ptr %1643, align 4
  %13376 = shl i32 %13375, 1
  %13377 = icmp ult i32 -16777216, %13376
  %13378 = zext i1 %13377 to i32
  store i32 %13378, ptr %1651, align 4
  %13379 = load i32, ptr %1649, align 4
  store i32 %13379, ptr %1644, align 4
  %13380 = load i32, ptr %1644, align 4
  %13381 = lshr i32 %13380, 22
  %13382 = and i32 %13381, 511
  %13383 = icmp eq i32 %13382, 510
  br i1 %13383, label %13384, label %float32_is_signaling_nan.exit39

13384:                                            ; preds = %13371
  %13385 = load i32, ptr %1644, align 4
  %13386 = and i32 %13385, 4194303
  %13387 = icmp ne i32 %13386, 0
  br label %float32_is_signaling_nan.exit39

float32_is_signaling_nan.exit39:                  ; preds = %13371, %13384
  %13388 = phi i1 [ false, %13371 ], [ %13387, %13384 ]
  %13389 = zext i1 %13388 to i32
  store i32 %13389, ptr %1652, align 4
  %13390 = load i32, ptr %1650, align 4
  store i32 %13390, ptr %1645, align 4
  %13391 = load i32, ptr %1645, align 4
  %13392 = shl i32 %13391, 1
  %13393 = icmp ult i32 -16777216, %13392
  %13394 = zext i1 %13393 to i32
  store i32 %13394, ptr %1653, align 4
  %13395 = load i32, ptr %1650, align 4
  store i32 %13395, ptr %1646, align 4
  %13396 = load i32, ptr %1646, align 4
  %13397 = lshr i32 %13396, 22
  %13398 = and i32 %13397, 511
  %13399 = icmp eq i32 %13398, 510
  br i1 %13399, label %13400, label %float32_is_signaling_nan.exit38

13400:                                            ; preds = %float32_is_signaling_nan.exit39
  %13401 = load i32, ptr %1646, align 4
  %13402 = and i32 %13401, 4194303
  %13403 = icmp ne i32 %13402, 0
  br label %float32_is_signaling_nan.exit38

float32_is_signaling_nan.exit38:                  ; preds = %float32_is_signaling_nan.exit39, %13400
  %13404 = phi i1 [ false, %float32_is_signaling_nan.exit39 ], [ %13403, %13400 ]
  %13405 = zext i1 %13404 to i32
  store i32 %13405, ptr %1654, align 4
  %13406 = load i32, ptr %1649, align 4
  %13407 = or i32 %13406, 4194304
  store i32 %13407, ptr %1649, align 4
  %13408 = load i32, ptr %1650, align 4
  %13409 = or i32 %13408, 4194304
  store i32 %13409, ptr %1650, align 4
  %13410 = load i32, ptr %1652, align 4
  %13411 = load i32, ptr %1654, align 4
  %13412 = or i32 %13410, %13411
  %13413 = icmp ne i32 %13412, 0
  br i1 %13413, label %13414, label %13418

13414:                                            ; preds = %float32_is_signaling_nan.exit38
  store i32 16, ptr %1647, align 4
  %13415 = load i32, ptr %1647, align 4
  %13416 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13417 = or i32 %13416, %13415
  store i32 %13417, ptr @movlite_inline_float_exception_flags, align 4
  br label %13418

13418:                                            ; preds = %13414, %float32_is_signaling_nan.exit38
  %13419 = load i32, ptr %1652, align 4
  %13420 = icmp ne i32 %13419, 0
  br i1 %13420, label %13421, label %13434

13421:                                            ; preds = %13418
  %13422 = load i32, ptr %1654, align 4
  %13423 = icmp ne i32 %13422, 0
  br i1 %13423, label %13424, label %13425

13424:                                            ; preds = %13421
  br label %13448

13425:                                            ; preds = %13421
  %13426 = load i32, ptr %1653, align 4
  %13427 = icmp ne i32 %13426, 0
  br i1 %13427, label %13428, label %13430

13428:                                            ; preds = %13425
  %13429 = load i32, ptr %1650, align 4
  br label %13432

13430:                                            ; preds = %13425
  %13431 = load i32, ptr %1649, align 4
  br label %13432

13432:                                            ; preds = %13430, %13428
  %13433 = phi i32 [ %13429, %13428 ], [ %13431, %13430 ]
  store i32 %13433, ptr %1648, align 4
  br label %propagateFloat32NaN.exit37

13434:                                            ; preds = %13418
  %13435 = load i32, ptr %1651, align 4
  %13436 = icmp ne i32 %13435, 0
  br i1 %13436, label %13437, label %13474

13437:                                            ; preds = %13434
  %13438 = load i32, ptr %1654, align 4
  %13439 = load i32, ptr %1653, align 4
  %13440 = icmp ne i32 %13439, 0
  %13441 = xor i1 %13440, true
  %13442 = zext i1 %13441 to i32
  %13443 = or i32 %13438, %13442
  %13444 = icmp ne i32 %13443, 0
  br i1 %13444, label %13445, label %13447

13445:                                            ; preds = %13437
  %13446 = load i32, ptr %1649, align 4
  store i32 %13446, ptr %1648, align 4
  br label %propagateFloat32NaN.exit37

13447:                                            ; preds = %13437
  br label %13448

13448:                                            ; preds = %13447, %13424
  %13449 = load i32, ptr %1649, align 4
  %13450 = shl i32 %13449, 1
  %13451 = load i32, ptr %1650, align 4
  %13452 = shl i32 %13451, 1
  %13453 = icmp ult i32 %13450, %13452
  br i1 %13453, label %13454, label %13456

13454:                                            ; preds = %13448
  %13455 = load i32, ptr %1650, align 4
  store i32 %13455, ptr %1648, align 4
  br label %propagateFloat32NaN.exit37

13456:                                            ; preds = %13448
  %13457 = load i32, ptr %1650, align 4
  %13458 = shl i32 %13457, 1
  %13459 = load i32, ptr %1649, align 4
  %13460 = shl i32 %13459, 1
  %13461 = icmp ult i32 %13458, %13460
  br i1 %13461, label %13462, label %13464

13462:                                            ; preds = %13456
  %13463 = load i32, ptr %1649, align 4
  store i32 %13463, ptr %1648, align 4
  br label %propagateFloat32NaN.exit37

13464:                                            ; preds = %13456
  %13465 = load i32, ptr %1649, align 4
  %13466 = load i32, ptr %1650, align 4
  %13467 = icmp ult i32 %13465, %13466
  br i1 %13467, label %13468, label %13470

13468:                                            ; preds = %13464
  %13469 = load i32, ptr %1649, align 4
  br label %13472

13470:                                            ; preds = %13464
  %13471 = load i32, ptr %1650, align 4
  br label %13472

13472:                                            ; preds = %13470, %13468
  %13473 = phi i32 [ %13469, %13468 ], [ %13471, %13470 ]
  store i32 %13473, ptr %1648, align 4
  br label %propagateFloat32NaN.exit37

13474:                                            ; preds = %13434
  %13475 = load i32, ptr %1650, align 4
  store i32 %13475, ptr %1648, align 4
  br label %propagateFloat32NaN.exit37

propagateFloat32NaN.exit37:                       ; preds = %13432, %13445, %13454, %13462, %13472, %13474
  %13476 = load i32, ptr %1648, align 4
  store i32 %13476, ptr %1698, align 4
  br label %addFloat32Sigs.exit

13477:                                            ; preds = %13368
  %13478 = load i32, ptr %1701, align 4
  store i32 %13478, ptr %1655, align 4
  store i32 255, ptr %1656, align 4
  store i32 0, ptr %1657, align 4
  %13479 = load i32, ptr %1655, align 4
  %13480 = shl i32 %13479, 31
  %13481 = load i32, ptr %1656, align 4
  %13482 = shl i32 %13481, 23
  %13483 = add i32 %13480, %13482
  %13484 = load i32, ptr %1657, align 4
  %13485 = add i32 %13483, %13484
  store i32 %13485, ptr %1698, align 4
  br label %addFloat32Sigs.exit

13486:                                            ; preds = %13365
  %13487 = load i32, ptr %1702, align 4
  %13488 = icmp eq i32 %13487, 0
  br i1 %13488, label %13489, label %13492

13489:                                            ; preds = %13486
  %13490 = load i32, ptr %1708, align 4
  %13491 = add nsw i32 %13490, 1
  store i32 %13491, ptr %1708, align 4
  br label %13495

13492:                                            ; preds = %13486
  %13493 = load i32, ptr %1705, align 4
  %13494 = or i32 %13493, 536870912
  store i32 %13494, ptr %1705, align 4
  br label %13495

13495:                                            ; preds = %13492, %13489
  %13496 = load i32, ptr %1705, align 4
  %13497 = load i32, ptr %1708, align 4
  %13498 = sub nsw i32 0, %13497
  store i32 %13496, ptr %1658, align 4
  store i32 %13498, ptr %1659, align 4
  store ptr %1705, ptr %1660, align 8
  %13499 = load i32, ptr %1659, align 4
  %13500 = icmp eq i32 %13499, 0
  br i1 %13500, label %13501, label %13503

13501:                                            ; preds = %13495
  %13502 = load i32, ptr %1658, align 4
  store i32 %13502, ptr %1661, align 4
  br label %shift32RightJamming.exit36

13503:                                            ; preds = %13495
  %13504 = load i32, ptr %1659, align 4
  %13505 = icmp slt i32 %13504, 32
  br i1 %13505, label %13506, label %13518

13506:                                            ; preds = %13503
  %13507 = load i32, ptr %1658, align 4
  %13508 = load i32, ptr %1659, align 4
  %13509 = lshr i32 %13507, %13508
  %13510 = load i32, ptr %1658, align 4
  %13511 = load i32, ptr %1659, align 4
  %13512 = sub nsw i32 0, %13511
  %13513 = and i32 %13512, 31
  %13514 = shl i32 %13510, %13513
  %13515 = icmp ne i32 %13514, 0
  %13516 = zext i1 %13515 to i32
  %13517 = or i32 %13509, %13516
  store i32 %13517, ptr %1661, align 4
  br label %13522

13518:                                            ; preds = %13503
  %13519 = load i32, ptr %1658, align 4
  %13520 = icmp ne i32 %13519, 0
  %13521 = zext i1 %13520 to i32
  store i32 %13521, ptr %1661, align 4
  br label %13522

13522:                                            ; preds = %13518, %13506
  br label %shift32RightJamming.exit36

shift32RightJamming.exit36:                       ; preds = %13501, %13522
  %13523 = load i32, ptr %1661, align 4
  %13524 = load ptr, ptr %1660, align 8
  store i32 %13523, ptr %13524, align 4
  %13525 = load i32, ptr %1703, align 4
  store i32 %13525, ptr %1704, align 4
  br label %13664

13526:                                            ; preds = %13362
  %13527 = load i32, ptr %1702, align 4
  %13528 = icmp eq i32 %13527, 255
  br i1 %13528, label %13529, label %13642

13529:                                            ; preds = %13526
  %13530 = load i32, ptr %1705, align 4
  %13531 = load i32, ptr %1706, align 4
  %13532 = or i32 %13530, %13531
  %13533 = icmp ne i32 %13532, 0
  br i1 %13533, label %13534, label %13640

13534:                                            ; preds = %13529
  %13535 = load i32, ptr %1699, align 4
  %13536 = load i32, ptr %1700, align 4
  store i32 %13535, ptr %1668, align 4
  store i32 %13536, ptr %1669, align 4
  %13537 = load i32, ptr %1668, align 4
  store i32 %13537, ptr %1662, align 4
  %13538 = load i32, ptr %1662, align 4
  %13539 = shl i32 %13538, 1
  %13540 = icmp ult i32 -16777216, %13539
  %13541 = zext i1 %13540 to i32
  store i32 %13541, ptr %1670, align 4
  %13542 = load i32, ptr %1668, align 4
  store i32 %13542, ptr %1663, align 4
  %13543 = load i32, ptr %1663, align 4
  %13544 = lshr i32 %13543, 22
  %13545 = and i32 %13544, 511
  %13546 = icmp eq i32 %13545, 510
  br i1 %13546, label %13547, label %float32_is_signaling_nan.exit35

13547:                                            ; preds = %13534
  %13548 = load i32, ptr %1663, align 4
  %13549 = and i32 %13548, 4194303
  %13550 = icmp ne i32 %13549, 0
  br label %float32_is_signaling_nan.exit35

float32_is_signaling_nan.exit35:                  ; preds = %13534, %13547
  %13551 = phi i1 [ false, %13534 ], [ %13550, %13547 ]
  %13552 = zext i1 %13551 to i32
  store i32 %13552, ptr %1671, align 4
  %13553 = load i32, ptr %1669, align 4
  store i32 %13553, ptr %1664, align 4
  %13554 = load i32, ptr %1664, align 4
  %13555 = shl i32 %13554, 1
  %13556 = icmp ult i32 -16777216, %13555
  %13557 = zext i1 %13556 to i32
  store i32 %13557, ptr %1672, align 4
  %13558 = load i32, ptr %1669, align 4
  store i32 %13558, ptr %1665, align 4
  %13559 = load i32, ptr %1665, align 4
  %13560 = lshr i32 %13559, 22
  %13561 = and i32 %13560, 511
  %13562 = icmp eq i32 %13561, 510
  br i1 %13562, label %13563, label %float32_is_signaling_nan.exit34

13563:                                            ; preds = %float32_is_signaling_nan.exit35
  %13564 = load i32, ptr %1665, align 4
  %13565 = and i32 %13564, 4194303
  %13566 = icmp ne i32 %13565, 0
  br label %float32_is_signaling_nan.exit34

float32_is_signaling_nan.exit34:                  ; preds = %float32_is_signaling_nan.exit35, %13563
  %13567 = phi i1 [ false, %float32_is_signaling_nan.exit35 ], [ %13566, %13563 ]
  %13568 = zext i1 %13567 to i32
  store i32 %13568, ptr %1673, align 4
  %13569 = load i32, ptr %1668, align 4
  %13570 = or i32 %13569, 4194304
  store i32 %13570, ptr %1668, align 4
  %13571 = load i32, ptr %1669, align 4
  %13572 = or i32 %13571, 4194304
  store i32 %13572, ptr %1669, align 4
  %13573 = load i32, ptr %1671, align 4
  %13574 = load i32, ptr %1673, align 4
  %13575 = or i32 %13573, %13574
  %13576 = icmp ne i32 %13575, 0
  br i1 %13576, label %13577, label %13581

13577:                                            ; preds = %float32_is_signaling_nan.exit34
  store i32 16, ptr %1666, align 4
  %13578 = load i32, ptr %1666, align 4
  %13579 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13580 = or i32 %13579, %13578
  store i32 %13580, ptr @movlite_inline_float_exception_flags, align 4
  br label %13581

13581:                                            ; preds = %13577, %float32_is_signaling_nan.exit34
  %13582 = load i32, ptr %1671, align 4
  %13583 = icmp ne i32 %13582, 0
  br i1 %13583, label %13584, label %13597

13584:                                            ; preds = %13581
  %13585 = load i32, ptr %1673, align 4
  %13586 = icmp ne i32 %13585, 0
  br i1 %13586, label %13587, label %13588

13587:                                            ; preds = %13584
  br label %13611

13588:                                            ; preds = %13584
  %13589 = load i32, ptr %1672, align 4
  %13590 = icmp ne i32 %13589, 0
  br i1 %13590, label %13591, label %13593

13591:                                            ; preds = %13588
  %13592 = load i32, ptr %1669, align 4
  br label %13595

13593:                                            ; preds = %13588
  %13594 = load i32, ptr %1668, align 4
  br label %13595

13595:                                            ; preds = %13593, %13591
  %13596 = phi i32 [ %13592, %13591 ], [ %13594, %13593 ]
  store i32 %13596, ptr %1667, align 4
  br label %propagateFloat32NaN.exit33

13597:                                            ; preds = %13581
  %13598 = load i32, ptr %1670, align 4
  %13599 = icmp ne i32 %13598, 0
  br i1 %13599, label %13600, label %13637

13600:                                            ; preds = %13597
  %13601 = load i32, ptr %1673, align 4
  %13602 = load i32, ptr %1672, align 4
  %13603 = icmp ne i32 %13602, 0
  %13604 = xor i1 %13603, true
  %13605 = zext i1 %13604 to i32
  %13606 = or i32 %13601, %13605
  %13607 = icmp ne i32 %13606, 0
  br i1 %13607, label %13608, label %13610

13608:                                            ; preds = %13600
  %13609 = load i32, ptr %1668, align 4
  store i32 %13609, ptr %1667, align 4
  br label %propagateFloat32NaN.exit33

13610:                                            ; preds = %13600
  br label %13611

13611:                                            ; preds = %13610, %13587
  %13612 = load i32, ptr %1668, align 4
  %13613 = shl i32 %13612, 1
  %13614 = load i32, ptr %1669, align 4
  %13615 = shl i32 %13614, 1
  %13616 = icmp ult i32 %13613, %13615
  br i1 %13616, label %13617, label %13619

13617:                                            ; preds = %13611
  %13618 = load i32, ptr %1669, align 4
  store i32 %13618, ptr %1667, align 4
  br label %propagateFloat32NaN.exit33

13619:                                            ; preds = %13611
  %13620 = load i32, ptr %1669, align 4
  %13621 = shl i32 %13620, 1
  %13622 = load i32, ptr %1668, align 4
  %13623 = shl i32 %13622, 1
  %13624 = icmp ult i32 %13621, %13623
  br i1 %13624, label %13625, label %13627

13625:                                            ; preds = %13619
  %13626 = load i32, ptr %1668, align 4
  store i32 %13626, ptr %1667, align 4
  br label %propagateFloat32NaN.exit33

13627:                                            ; preds = %13619
  %13628 = load i32, ptr %1668, align 4
  %13629 = load i32, ptr %1669, align 4
  %13630 = icmp ult i32 %13628, %13629
  br i1 %13630, label %13631, label %13633

13631:                                            ; preds = %13627
  %13632 = load i32, ptr %1668, align 4
  br label %13635

13633:                                            ; preds = %13627
  %13634 = load i32, ptr %1669, align 4
  br label %13635

13635:                                            ; preds = %13633, %13631
  %13636 = phi i32 [ %13632, %13631 ], [ %13634, %13633 ]
  store i32 %13636, ptr %1667, align 4
  br label %propagateFloat32NaN.exit33

13637:                                            ; preds = %13597
  %13638 = load i32, ptr %1669, align 4
  store i32 %13638, ptr %1667, align 4
  br label %propagateFloat32NaN.exit33

propagateFloat32NaN.exit33:                       ; preds = %13595, %13608, %13617, %13625, %13635, %13637
  %13639 = load i32, ptr %1667, align 4
  store i32 %13639, ptr %1698, align 4
  br label %addFloat32Sigs.exit

13640:                                            ; preds = %13529
  %13641 = load i32, ptr %1699, align 4
  store i32 %13641, ptr %1698, align 4
  br label %addFloat32Sigs.exit

13642:                                            ; preds = %13526
  %13643 = load i32, ptr %1702, align 4
  %13644 = icmp eq i32 %13643, 0
  br i1 %13644, label %13645, label %13658

13645:                                            ; preds = %13642
  %13646 = load i32, ptr %1701, align 4
  %13647 = load i32, ptr %1705, align 4
  %13648 = load i32, ptr %1706, align 4
  %13649 = add i32 %13647, %13648
  %13650 = lshr i32 %13649, 6
  store i32 %13646, ptr %1674, align 4
  store i32 0, ptr %1675, align 4
  store i32 %13650, ptr %1676, align 4
  %13651 = load i32, ptr %1674, align 4
  %13652 = shl i32 %13651, 31
  %13653 = load i32, ptr %1675, align 4
  %13654 = shl i32 %13653, 23
  %13655 = add i32 %13652, %13654
  %13656 = load i32, ptr %1676, align 4
  %13657 = add i32 %13655, %13656
  store i32 %13657, ptr %1698, align 4
  br label %addFloat32Sigs.exit

13658:                                            ; preds = %13642
  %13659 = load i32, ptr %1705, align 4
  %13660 = add i32 1073741824, %13659
  %13661 = load i32, ptr %1706, align 4
  %13662 = add i32 %13660, %13661
  store i32 %13662, ptr %1707, align 4
  %13663 = load i32, ptr %1702, align 4
  store i32 %13663, ptr %1704, align 4
  br label %13682

13664:                                            ; preds = %shift32RightJamming.exit36, %shift32RightJamming.exit40
  %13665 = load i32, ptr %1705, align 4
  %13666 = or i32 %13665, 536870912
  store i32 %13666, ptr %1705, align 4
  %13667 = load i32, ptr %1705, align 4
  %13668 = load i32, ptr %1706, align 4
  %13669 = add i32 %13667, %13668
  %13670 = shl i32 %13669, 1
  store i32 %13670, ptr %1707, align 4
  %13671 = load i32, ptr %1704, align 4
  %13672 = add nsw i32 %13671, -1
  store i32 %13672, ptr %1704, align 4
  %13673 = load i32, ptr %1707, align 4
  %13674 = icmp slt i32 %13673, 0
  br i1 %13674, label %13675, label %13681

13675:                                            ; preds = %13664
  %13676 = load i32, ptr %1705, align 4
  %13677 = load i32, ptr %1706, align 4
  %13678 = add i32 %13676, %13677
  store i32 %13678, ptr %1707, align 4
  %13679 = load i32, ptr %1704, align 4
  %13680 = add nsw i32 %13679, 1
  store i32 %13680, ptr %1704, align 4
  br label %13681

13681:                                            ; preds = %13675, %13664
  br label %13682

13682:                                            ; preds = %13681, %13658
  %13683 = load i32, ptr %1701, align 4
  %13684 = load i32, ptr %1704, align 4
  %13685 = load i32, ptr %1707, align 4
  store i32 %13683, ptr %1690, align 4
  store i32 %13684, ptr %1691, align 4
  store i32 %13685, ptr %1692, align 4
  %13686 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %13686, ptr %1693, align 4
  %13687 = load i32, ptr %1693, align 4
  %13688 = icmp eq i32 %13687, 0
  %13689 = zext i1 %13688 to i32
  store i32 %13689, ptr %1694, align 4
  store i32 64, ptr %1695, align 4
  %13690 = load i32, ptr %1694, align 4
  %13691 = icmp ne i32 %13690, 0
  br i1 %13691, label %13711, label %13692

13692:                                            ; preds = %13682
  %13693 = load i32, ptr %1693, align 4
  %13694 = icmp eq i32 %13693, 1
  br i1 %13694, label %13695, label %13696

13695:                                            ; preds = %13692
  store i32 0, ptr %1695, align 4
  br label %13710

13696:                                            ; preds = %13692
  store i32 127, ptr %1695, align 4
  %13697 = load i32, ptr %1690, align 4
  %13698 = icmp ne i32 %13697, 0
  br i1 %13698, label %13699, label %13704

13699:                                            ; preds = %13696
  %13700 = load i32, ptr %1693, align 4
  %13701 = icmp eq i32 %13700, 3
  br i1 %13701, label %13702, label %13703

13702:                                            ; preds = %13699
  store i32 0, ptr %1695, align 4
  br label %13703

13703:                                            ; preds = %13702, %13699
  br label %13709

13704:                                            ; preds = %13696
  %13705 = load i32, ptr %1693, align 4
  %13706 = icmp eq i32 %13705, 2
  br i1 %13706, label %13707, label %13708

13707:                                            ; preds = %13704
  store i32 0, ptr %1695, align 4
  br label %13708

13708:                                            ; preds = %13707, %13704
  br label %13709

13709:                                            ; preds = %13708, %13703
  br label %13710

13710:                                            ; preds = %13709, %13695
  br label %13711

13711:                                            ; preds = %13710, %13682
  %13712 = load i32, ptr %1692, align 4
  %13713 = and i32 %13712, 127
  store i32 %13713, ptr %1696, align 4
  %13714 = load i32, ptr %1691, align 4
  %13715 = trunc i32 %13714 to i16
  %13716 = zext i16 %13715 to i32
  %13717 = icmp sle i32 253, %13716
  br i1 %13717, label %13718, label %13804

13718:                                            ; preds = %13711
  %13719 = load i32, ptr %1691, align 4
  %13720 = icmp slt i32 253, %13719
  br i1 %13720, label %13729, label %13721

13721:                                            ; preds = %13718
  %13722 = load i32, ptr %1691, align 4
  %13723 = icmp eq i32 %13722, 253
  br i1 %13723, label %13724, label %13745

13724:                                            ; preds = %13721
  %13725 = load i32, ptr %1692, align 4
  %13726 = load i32, ptr %1695, align 4
  %13727 = add i32 %13725, %13726
  %13728 = icmp slt i32 %13727, 0
  br i1 %13728, label %13729, label %13745

13729:                                            ; preds = %13724, %13718
  store i32 5, ptr %1677, align 4
  %13730 = load i32, ptr %1677, align 4
  %13731 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13732 = or i32 %13731, %13730
  store i32 %13732, ptr @movlite_inline_float_exception_flags, align 4
  %13733 = load i32, ptr %1690, align 4
  store i32 %13733, ptr %1678, align 4
  store i32 255, ptr %1679, align 4
  store i32 0, ptr %1680, align 4
  %13734 = load i32, ptr %1678, align 4
  %13735 = shl i32 %13734, 31
  %13736 = load i32, ptr %1679, align 4
  %13737 = shl i32 %13736, 23
  %13738 = add i32 %13735, %13737
  %13739 = load i32, ptr %1680, align 4
  %13740 = add i32 %13738, %13739
  %13741 = load i32, ptr %1695, align 4
  %13742 = icmp eq i32 %13741, 0
  %13743 = zext i1 %13742 to i32
  %13744 = sub i32 %13740, %13743
  store i32 %13744, ptr %1689, align 4
  br label %roundAndPackFloat32.exit31

13745:                                            ; preds = %13724, %13721
  %13746 = load i32, ptr %1691, align 4
  %13747 = icmp slt i32 %13746, 0
  br i1 %13747, label %13748, label %13803

13748:                                            ; preds = %13745
  %13749 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %13750 = icmp eq i32 %13749, 1
  br i1 %13750, label %13759, label %13751

13751:                                            ; preds = %13748
  %13752 = load i32, ptr %1691, align 4
  %13753 = icmp slt i32 %13752, -1
  br i1 %13753, label %13759, label %13754

13754:                                            ; preds = %13751
  %13755 = load i32, ptr %1692, align 4
  %13756 = load i32, ptr %1695, align 4
  %13757 = add i32 %13755, %13756
  %13758 = icmp ult i32 %13757, -2147483648
  br label %13759

13759:                                            ; preds = %13754, %13751, %13748
  %13760 = phi i1 [ true, %13751 ], [ true, %13748 ], [ %13758, %13754 ]
  %13761 = zext i1 %13760 to i32
  store i32 %13761, ptr %1697, align 4
  %13762 = load i32, ptr %1692, align 4
  %13763 = load i32, ptr %1691, align 4
  %13764 = sub nsw i32 0, %13763
  store i32 %13762, ptr %1681, align 4
  store i32 %13764, ptr %1682, align 4
  store ptr %1692, ptr %1683, align 8
  %13765 = load i32, ptr %1682, align 4
  %13766 = icmp eq i32 %13765, 0
  br i1 %13766, label %13767, label %13769

13767:                                            ; preds = %13759
  %13768 = load i32, ptr %1681, align 4
  store i32 %13768, ptr %1684, align 4
  br label %shift32RightJamming.exit32

13769:                                            ; preds = %13759
  %13770 = load i32, ptr %1682, align 4
  %13771 = icmp slt i32 %13770, 32
  br i1 %13771, label %13772, label %13784

13772:                                            ; preds = %13769
  %13773 = load i32, ptr %1681, align 4
  %13774 = load i32, ptr %1682, align 4
  %13775 = lshr i32 %13773, %13774
  %13776 = load i32, ptr %1681, align 4
  %13777 = load i32, ptr %1682, align 4
  %13778 = sub nsw i32 0, %13777
  %13779 = and i32 %13778, 31
  %13780 = shl i32 %13776, %13779
  %13781 = icmp ne i32 %13780, 0
  %13782 = zext i1 %13781 to i32
  %13783 = or i32 %13775, %13782
  store i32 %13783, ptr %1684, align 4
  br label %13788

13784:                                            ; preds = %13769
  %13785 = load i32, ptr %1681, align 4
  %13786 = icmp ne i32 %13785, 0
  %13787 = zext i1 %13786 to i32
  store i32 %13787, ptr %1684, align 4
  br label %13788

13788:                                            ; preds = %13784, %13772
  br label %shift32RightJamming.exit32

shift32RightJamming.exit32:                       ; preds = %13767, %13788
  %13789 = load i32, ptr %1684, align 4
  %13790 = load ptr, ptr %1683, align 8
  store i32 %13789, ptr %13790, align 4
  store i32 0, ptr %1691, align 4
  %13791 = load i32, ptr %1692, align 4
  %13792 = and i32 %13791, 127
  store i32 %13792, ptr %1696, align 4
  %13793 = load i32, ptr %1697, align 4
  %13794 = icmp ne i32 %13793, 0
  br i1 %13794, label %13795, label %13802

13795:                                            ; preds = %shift32RightJamming.exit32
  %13796 = load i32, ptr %1696, align 4
  %13797 = icmp ne i32 %13796, 0
  br i1 %13797, label %13798, label %13802

13798:                                            ; preds = %13795
  store i32 2, ptr %1685, align 4
  %13799 = load i32, ptr %1685, align 4
  %13800 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13801 = or i32 %13800, %13799
  store i32 %13801, ptr @movlite_inline_float_exception_flags, align 4
  br label %13802

13802:                                            ; preds = %13798, %13795, %shift32RightJamming.exit32
  br label %13803

13803:                                            ; preds = %13802, %13745
  br label %13804

13804:                                            ; preds = %13803, %13711
  %13805 = load i32, ptr %1696, align 4
  %13806 = icmp ne i32 %13805, 0
  br i1 %13806, label %13807, label %13810

13807:                                            ; preds = %13804
  %13808 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13809 = or i32 %13808, 1
  store i32 %13809, ptr @movlite_inline_float_exception_flags, align 4
  br label %13810

13810:                                            ; preds = %13807, %13804
  %13811 = load i32, ptr %1692, align 4
  %13812 = load i32, ptr %1695, align 4
  %13813 = add i32 %13811, %13812
  %13814 = lshr i32 %13813, 7
  store i32 %13814, ptr %1692, align 4
  %13815 = load i32, ptr %1696, align 4
  %13816 = xor i32 %13815, 64
  %13817 = icmp eq i32 %13816, 0
  %13818 = zext i1 %13817 to i32
  %13819 = load i32, ptr %1694, align 4
  %13820 = and i32 %13818, %13819
  %13821 = xor i32 %13820, -1
  %13822 = load i32, ptr %1692, align 4
  %13823 = and i32 %13822, %13821
  store i32 %13823, ptr %1692, align 4
  %13824 = load i32, ptr %1692, align 4
  %13825 = icmp eq i32 %13824, 0
  br i1 %13825, label %13826, label %13827

13826:                                            ; preds = %13810
  store i32 0, ptr %1691, align 4
  br label %13827

13827:                                            ; preds = %13826, %13810
  %13828 = load i32, ptr %1690, align 4
  %13829 = load i32, ptr %1691, align 4
  %13830 = load i32, ptr %1692, align 4
  store i32 %13828, ptr %1686, align 4
  store i32 %13829, ptr %1687, align 4
  store i32 %13830, ptr %1688, align 4
  %13831 = load i32, ptr %1686, align 4
  %13832 = shl i32 %13831, 31
  %13833 = load i32, ptr %1687, align 4
  %13834 = shl i32 %13833, 23
  %13835 = add i32 %13832, %13834
  %13836 = load i32, ptr %1688, align 4
  %13837 = add i32 %13835, %13836
  store i32 %13837, ptr %1689, align 4
  br label %roundAndPackFloat32.exit31

roundAndPackFloat32.exit31:                       ; preds = %13729, %13827
  %13838 = load i32, ptr %1689, align 4
  store i32 %13838, ptr %1698, align 4
  br label %addFloat32Sigs.exit

addFloat32Sigs.exit:                              ; preds = %propagateFloat32NaN.exit41, %13321, %propagateFloat32NaN.exit37, %13477, %propagateFloat32NaN.exit33, %13640, %13645, %roundAndPackFloat32.exit31
  %13839 = load i32, ptr %1698, align 4
  store i32 %13839, ptr %1802, align 4
  br label %float32_add.exit

13840:                                            ; preds = %float32_sub.exit
  %13841 = load i32, ptr %1803, align 4
  %13842 = load i32, ptr %1804, align 4
  %13843 = load i32, ptr %1805, align 4
  store i32 %13841, ptr %1792, align 4
  store i32 %13842, ptr %1793, align 4
  store i32 %13843, ptr %1794, align 4
  %13844 = load i32, ptr %1792, align 4
  store i32 %13844, ptr %1709, align 4
  %13845 = load i32, ptr %1709, align 4
  %13846 = and i32 %13845, 8388607
  store i32 %13846, ptr %1798, align 4
  %13847 = load i32, ptr %1792, align 4
  store i32 %13847, ptr %1710, align 4
  %13848 = load i32, ptr %1710, align 4
  %13849 = lshr i32 %13848, 23
  %13850 = and i32 %13849, 255
  store i32 %13850, ptr %1795, align 4
  %13851 = load i32, ptr %1793, align 4
  store i32 %13851, ptr %1711, align 4
  %13852 = load i32, ptr %1711, align 4
  %13853 = and i32 %13852, 8388607
  store i32 %13853, ptr %1799, align 4
  %13854 = load i32, ptr %1793, align 4
  store i32 %13854, ptr %1712, align 4
  %13855 = load i32, ptr %1712, align 4
  %13856 = lshr i32 %13855, 23
  %13857 = and i32 %13856, 255
  store i32 %13857, ptr %1796, align 4
  %13858 = load i32, ptr %1795, align 4
  %13859 = load i32, ptr %1796, align 4
  %13860 = sub nsw i32 %13858, %13859
  store i32 %13860, ptr %1801, align 4
  %13861 = load i32, ptr %1798, align 4
  %13862 = shl i32 %13861, 7
  store i32 %13862, ptr %1798, align 4
  %13863 = load i32, ptr %1799, align 4
  %13864 = shl i32 %13863, 7
  store i32 %13864, ptr %1799, align 4
  %13865 = load i32, ptr %1801, align 4
  %13866 = icmp slt i32 0, %13865
  br i1 %13866, label %13867, label %13870

13867:                                            ; preds = %13840
  %13868 = load i32, ptr %1795, align 4
  %13869 = icmp eq i32 %13868, 255
  br i1 %13869, label %14186, label %14297

13870:                                            ; preds = %13840
  %13871 = load i32, ptr %1801, align 4
  %13872 = icmp slt i32 %13871, 0
  br i1 %13872, label %13873, label %13876

13873:                                            ; preds = %13870
  %13874 = load i32, ptr %1796, align 4
  %13875 = icmp eq i32 %13874, 255
  br i1 %13875, label %14019, label %14138

13876:                                            ; preds = %13870
  %13877 = load i32, ptr %1795, align 4
  %13878 = icmp eq i32 %13877, 255
  br i1 %13878, label %13879, label %13994

13879:                                            ; preds = %13876
  %13880 = load i32, ptr %1798, align 4
  %13881 = load i32, ptr %1799, align 4
  %13882 = or i32 %13880, %13881
  %13883 = icmp ne i32 %13882, 0
  br i1 %13883, label %13884, label %13990

13884:                                            ; preds = %13879
  %13885 = load i32, ptr %1792, align 4
  %13886 = load i32, ptr %1793, align 4
  store i32 %13885, ptr %1719, align 4
  store i32 %13886, ptr %1720, align 4
  %13887 = load i32, ptr %1719, align 4
  store i32 %13887, ptr %1713, align 4
  %13888 = load i32, ptr %1713, align 4
  %13889 = shl i32 %13888, 1
  %13890 = icmp ult i32 -16777216, %13889
  %13891 = zext i1 %13890 to i32
  store i32 %13891, ptr %1721, align 4
  %13892 = load i32, ptr %1719, align 4
  store i32 %13892, ptr %1714, align 4
  %13893 = load i32, ptr %1714, align 4
  %13894 = lshr i32 %13893, 22
  %13895 = and i32 %13894, 511
  %13896 = icmp eq i32 %13895, 510
  br i1 %13896, label %13897, label %float32_is_signaling_nan.exit30

13897:                                            ; preds = %13884
  %13898 = load i32, ptr %1714, align 4
  %13899 = and i32 %13898, 4194303
  %13900 = icmp ne i32 %13899, 0
  br label %float32_is_signaling_nan.exit30

float32_is_signaling_nan.exit30:                  ; preds = %13884, %13897
  %13901 = phi i1 [ false, %13884 ], [ %13900, %13897 ]
  %13902 = zext i1 %13901 to i32
  store i32 %13902, ptr %1722, align 4
  %13903 = load i32, ptr %1720, align 4
  store i32 %13903, ptr %1715, align 4
  %13904 = load i32, ptr %1715, align 4
  %13905 = shl i32 %13904, 1
  %13906 = icmp ult i32 -16777216, %13905
  %13907 = zext i1 %13906 to i32
  store i32 %13907, ptr %1723, align 4
  %13908 = load i32, ptr %1720, align 4
  store i32 %13908, ptr %1716, align 4
  %13909 = load i32, ptr %1716, align 4
  %13910 = lshr i32 %13909, 22
  %13911 = and i32 %13910, 511
  %13912 = icmp eq i32 %13911, 510
  br i1 %13912, label %13913, label %float32_is_signaling_nan.exit29

13913:                                            ; preds = %float32_is_signaling_nan.exit30
  %13914 = load i32, ptr %1716, align 4
  %13915 = and i32 %13914, 4194303
  %13916 = icmp ne i32 %13915, 0
  br label %float32_is_signaling_nan.exit29

float32_is_signaling_nan.exit29:                  ; preds = %float32_is_signaling_nan.exit30, %13913
  %13917 = phi i1 [ false, %float32_is_signaling_nan.exit30 ], [ %13916, %13913 ]
  %13918 = zext i1 %13917 to i32
  store i32 %13918, ptr %1724, align 4
  %13919 = load i32, ptr %1719, align 4
  %13920 = or i32 %13919, 4194304
  store i32 %13920, ptr %1719, align 4
  %13921 = load i32, ptr %1720, align 4
  %13922 = or i32 %13921, 4194304
  store i32 %13922, ptr %1720, align 4
  %13923 = load i32, ptr %1722, align 4
  %13924 = load i32, ptr %1724, align 4
  %13925 = or i32 %13923, %13924
  %13926 = icmp ne i32 %13925, 0
  br i1 %13926, label %13927, label %13931

13927:                                            ; preds = %float32_is_signaling_nan.exit29
  store i32 16, ptr %1717, align 4
  %13928 = load i32, ptr %1717, align 4
  %13929 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13930 = or i32 %13929, %13928
  store i32 %13930, ptr @movlite_inline_float_exception_flags, align 4
  br label %13931

13931:                                            ; preds = %13927, %float32_is_signaling_nan.exit29
  %13932 = load i32, ptr %1722, align 4
  %13933 = icmp ne i32 %13932, 0
  br i1 %13933, label %13934, label %13947

13934:                                            ; preds = %13931
  %13935 = load i32, ptr %1724, align 4
  %13936 = icmp ne i32 %13935, 0
  br i1 %13936, label %13937, label %13938

13937:                                            ; preds = %13934
  br label %13961

13938:                                            ; preds = %13934
  %13939 = load i32, ptr %1723, align 4
  %13940 = icmp ne i32 %13939, 0
  br i1 %13940, label %13941, label %13943

13941:                                            ; preds = %13938
  %13942 = load i32, ptr %1720, align 4
  br label %13945

13943:                                            ; preds = %13938
  %13944 = load i32, ptr %1719, align 4
  br label %13945

13945:                                            ; preds = %13943, %13941
  %13946 = phi i32 [ %13942, %13941 ], [ %13944, %13943 ]
  store i32 %13946, ptr %1718, align 4
  br label %propagateFloat32NaN.exit28

13947:                                            ; preds = %13931
  %13948 = load i32, ptr %1721, align 4
  %13949 = icmp ne i32 %13948, 0
  br i1 %13949, label %13950, label %13987

13950:                                            ; preds = %13947
  %13951 = load i32, ptr %1724, align 4
  %13952 = load i32, ptr %1723, align 4
  %13953 = icmp ne i32 %13952, 0
  %13954 = xor i1 %13953, true
  %13955 = zext i1 %13954 to i32
  %13956 = or i32 %13951, %13955
  %13957 = icmp ne i32 %13956, 0
  br i1 %13957, label %13958, label %13960

13958:                                            ; preds = %13950
  %13959 = load i32, ptr %1719, align 4
  store i32 %13959, ptr %1718, align 4
  br label %propagateFloat32NaN.exit28

13960:                                            ; preds = %13950
  br label %13961

13961:                                            ; preds = %13960, %13937
  %13962 = load i32, ptr %1719, align 4
  %13963 = shl i32 %13962, 1
  %13964 = load i32, ptr %1720, align 4
  %13965 = shl i32 %13964, 1
  %13966 = icmp ult i32 %13963, %13965
  br i1 %13966, label %13967, label %13969

13967:                                            ; preds = %13961
  %13968 = load i32, ptr %1720, align 4
  store i32 %13968, ptr %1718, align 4
  br label %propagateFloat32NaN.exit28

13969:                                            ; preds = %13961
  %13970 = load i32, ptr %1720, align 4
  %13971 = shl i32 %13970, 1
  %13972 = load i32, ptr %1719, align 4
  %13973 = shl i32 %13972, 1
  %13974 = icmp ult i32 %13971, %13973
  br i1 %13974, label %13975, label %13977

13975:                                            ; preds = %13969
  %13976 = load i32, ptr %1719, align 4
  store i32 %13976, ptr %1718, align 4
  br label %propagateFloat32NaN.exit28

13977:                                            ; preds = %13969
  %13978 = load i32, ptr %1719, align 4
  %13979 = load i32, ptr %1720, align 4
  %13980 = icmp ult i32 %13978, %13979
  br i1 %13980, label %13981, label %13983

13981:                                            ; preds = %13977
  %13982 = load i32, ptr %1719, align 4
  br label %13985

13983:                                            ; preds = %13977
  %13984 = load i32, ptr %1720, align 4
  br label %13985

13985:                                            ; preds = %13983, %13981
  %13986 = phi i32 [ %13982, %13981 ], [ %13984, %13983 ]
  store i32 %13986, ptr %1718, align 4
  br label %propagateFloat32NaN.exit28

13987:                                            ; preds = %13947
  %13988 = load i32, ptr %1720, align 4
  store i32 %13988, ptr %1718, align 4
  br label %propagateFloat32NaN.exit28

propagateFloat32NaN.exit28:                       ; preds = %13945, %13958, %13967, %13975, %13985, %13987
  %13989 = load i32, ptr %1718, align 4
  store i32 %13989, ptr %1791, align 4
  br label %subFloat32Sigs.exit

13990:                                            ; preds = %13879
  store i32 16, ptr %1725, align 4
  %13991 = load i32, ptr %1725, align 4
  %13992 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %13993 = or i32 %13992, %13991
  store i32 %13993, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1791, align 4
  br label %subFloat32Sigs.exit

13994:                                            ; preds = %13876
  %13995 = load i32, ptr %1795, align 4
  %13996 = icmp eq i32 %13995, 0
  br i1 %13996, label %13997, label %13998

13997:                                            ; preds = %13994
  store i32 1, ptr %1795, align 4
  store i32 1, ptr %1796, align 4
  br label %13998

13998:                                            ; preds = %13997, %13994
  %13999 = load i32, ptr %1799, align 4
  %14000 = load i32, ptr %1798, align 4
  %14001 = icmp ult i32 %13999, %14000
  br i1 %14001, label %14002, label %14003

14002:                                            ; preds = %13998
  br label %14337

14003:                                            ; preds = %13998
  %14004 = load i32, ptr %1798, align 4
  %14005 = load i32, ptr %1799, align 4
  %14006 = icmp ult i32 %14004, %14005
  br i1 %14006, label %14007, label %14008

14007:                                            ; preds = %14003
  br label %14179

14008:                                            ; preds = %14003
  %14009 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  %14010 = icmp eq i32 %14009, 2
  %14011 = zext i1 %14010 to i32
  store i32 %14011, ptr %1726, align 4
  store i32 0, ptr %1727, align 4
  store i32 0, ptr %1728, align 4
  %14012 = load i32, ptr %1726, align 4
  %14013 = shl i32 %14012, 31
  %14014 = load i32, ptr %1727, align 4
  %14015 = shl i32 %14014, 23
  %14016 = add i32 %14013, %14015
  %14017 = load i32, ptr %1728, align 4
  %14018 = add i32 %14016, %14017
  store i32 %14018, ptr %1791, align 4
  br label %subFloat32Sigs.exit

14019:                                            ; preds = %13873
  %14020 = load i32, ptr %1799, align 4
  %14021 = icmp ne i32 %14020, 0
  br i1 %14021, label %14022, label %14128

14022:                                            ; preds = %14019
  %14023 = load i32, ptr %1792, align 4
  %14024 = load i32, ptr %1793, align 4
  store i32 %14023, ptr %1735, align 4
  store i32 %14024, ptr %1736, align 4
  %14025 = load i32, ptr %1735, align 4
  store i32 %14025, ptr %1729, align 4
  %14026 = load i32, ptr %1729, align 4
  %14027 = shl i32 %14026, 1
  %14028 = icmp ult i32 -16777216, %14027
  %14029 = zext i1 %14028 to i32
  store i32 %14029, ptr %1737, align 4
  %14030 = load i32, ptr %1735, align 4
  store i32 %14030, ptr %1730, align 4
  %14031 = load i32, ptr %1730, align 4
  %14032 = lshr i32 %14031, 22
  %14033 = and i32 %14032, 511
  %14034 = icmp eq i32 %14033, 510
  br i1 %14034, label %14035, label %float32_is_signaling_nan.exit27

14035:                                            ; preds = %14022
  %14036 = load i32, ptr %1730, align 4
  %14037 = and i32 %14036, 4194303
  %14038 = icmp ne i32 %14037, 0
  br label %float32_is_signaling_nan.exit27

float32_is_signaling_nan.exit27:                  ; preds = %14022, %14035
  %14039 = phi i1 [ false, %14022 ], [ %14038, %14035 ]
  %14040 = zext i1 %14039 to i32
  store i32 %14040, ptr %1738, align 4
  %14041 = load i32, ptr %1736, align 4
  store i32 %14041, ptr %1731, align 4
  %14042 = load i32, ptr %1731, align 4
  %14043 = shl i32 %14042, 1
  %14044 = icmp ult i32 -16777216, %14043
  %14045 = zext i1 %14044 to i32
  store i32 %14045, ptr %1739, align 4
  %14046 = load i32, ptr %1736, align 4
  store i32 %14046, ptr %1732, align 4
  %14047 = load i32, ptr %1732, align 4
  %14048 = lshr i32 %14047, 22
  %14049 = and i32 %14048, 511
  %14050 = icmp eq i32 %14049, 510
  br i1 %14050, label %14051, label %float32_is_signaling_nan.exit26

14051:                                            ; preds = %float32_is_signaling_nan.exit27
  %14052 = load i32, ptr %1732, align 4
  %14053 = and i32 %14052, 4194303
  %14054 = icmp ne i32 %14053, 0
  br label %float32_is_signaling_nan.exit26

float32_is_signaling_nan.exit26:                  ; preds = %float32_is_signaling_nan.exit27, %14051
  %14055 = phi i1 [ false, %float32_is_signaling_nan.exit27 ], [ %14054, %14051 ]
  %14056 = zext i1 %14055 to i32
  store i32 %14056, ptr %1740, align 4
  %14057 = load i32, ptr %1735, align 4
  %14058 = or i32 %14057, 4194304
  store i32 %14058, ptr %1735, align 4
  %14059 = load i32, ptr %1736, align 4
  %14060 = or i32 %14059, 4194304
  store i32 %14060, ptr %1736, align 4
  %14061 = load i32, ptr %1738, align 4
  %14062 = load i32, ptr %1740, align 4
  %14063 = or i32 %14061, %14062
  %14064 = icmp ne i32 %14063, 0
  br i1 %14064, label %14065, label %14069

14065:                                            ; preds = %float32_is_signaling_nan.exit26
  store i32 16, ptr %1733, align 4
  %14066 = load i32, ptr %1733, align 4
  %14067 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %14068 = or i32 %14067, %14066
  store i32 %14068, ptr @movlite_inline_float_exception_flags, align 4
  br label %14069

14069:                                            ; preds = %14065, %float32_is_signaling_nan.exit26
  %14070 = load i32, ptr %1738, align 4
  %14071 = icmp ne i32 %14070, 0
  br i1 %14071, label %14072, label %14085

14072:                                            ; preds = %14069
  %14073 = load i32, ptr %1740, align 4
  %14074 = icmp ne i32 %14073, 0
  br i1 %14074, label %14075, label %14076

14075:                                            ; preds = %14072
  br label %14099

14076:                                            ; preds = %14072
  %14077 = load i32, ptr %1739, align 4
  %14078 = icmp ne i32 %14077, 0
  br i1 %14078, label %14079, label %14081

14079:                                            ; preds = %14076
  %14080 = load i32, ptr %1736, align 4
  br label %14083

14081:                                            ; preds = %14076
  %14082 = load i32, ptr %1735, align 4
  br label %14083

14083:                                            ; preds = %14081, %14079
  %14084 = phi i32 [ %14080, %14079 ], [ %14082, %14081 ]
  store i32 %14084, ptr %1734, align 4
  br label %propagateFloat32NaN.exit25

14085:                                            ; preds = %14069
  %14086 = load i32, ptr %1737, align 4
  %14087 = icmp ne i32 %14086, 0
  br i1 %14087, label %14088, label %14125

14088:                                            ; preds = %14085
  %14089 = load i32, ptr %1740, align 4
  %14090 = load i32, ptr %1739, align 4
  %14091 = icmp ne i32 %14090, 0
  %14092 = xor i1 %14091, true
  %14093 = zext i1 %14092 to i32
  %14094 = or i32 %14089, %14093
  %14095 = icmp ne i32 %14094, 0
  br i1 %14095, label %14096, label %14098

14096:                                            ; preds = %14088
  %14097 = load i32, ptr %1735, align 4
  store i32 %14097, ptr %1734, align 4
  br label %propagateFloat32NaN.exit25

14098:                                            ; preds = %14088
  br label %14099

14099:                                            ; preds = %14098, %14075
  %14100 = load i32, ptr %1735, align 4
  %14101 = shl i32 %14100, 1
  %14102 = load i32, ptr %1736, align 4
  %14103 = shl i32 %14102, 1
  %14104 = icmp ult i32 %14101, %14103
  br i1 %14104, label %14105, label %14107

14105:                                            ; preds = %14099
  %14106 = load i32, ptr %1736, align 4
  store i32 %14106, ptr %1734, align 4
  br label %propagateFloat32NaN.exit25

14107:                                            ; preds = %14099
  %14108 = load i32, ptr %1736, align 4
  %14109 = shl i32 %14108, 1
  %14110 = load i32, ptr %1735, align 4
  %14111 = shl i32 %14110, 1
  %14112 = icmp ult i32 %14109, %14111
  br i1 %14112, label %14113, label %14115

14113:                                            ; preds = %14107
  %14114 = load i32, ptr %1735, align 4
  store i32 %14114, ptr %1734, align 4
  br label %propagateFloat32NaN.exit25

14115:                                            ; preds = %14107
  %14116 = load i32, ptr %1735, align 4
  %14117 = load i32, ptr %1736, align 4
  %14118 = icmp ult i32 %14116, %14117
  br i1 %14118, label %14119, label %14121

14119:                                            ; preds = %14115
  %14120 = load i32, ptr %1735, align 4
  br label %14123

14121:                                            ; preds = %14115
  %14122 = load i32, ptr %1736, align 4
  br label %14123

14123:                                            ; preds = %14121, %14119
  %14124 = phi i32 [ %14120, %14119 ], [ %14122, %14121 ]
  store i32 %14124, ptr %1734, align 4
  br label %propagateFloat32NaN.exit25

14125:                                            ; preds = %14085
  %14126 = load i32, ptr %1736, align 4
  store i32 %14126, ptr %1734, align 4
  br label %propagateFloat32NaN.exit25

propagateFloat32NaN.exit25:                       ; preds = %14083, %14096, %14105, %14113, %14123, %14125
  %14127 = load i32, ptr %1734, align 4
  store i32 %14127, ptr %1791, align 4
  br label %subFloat32Sigs.exit

14128:                                            ; preds = %14019
  %14129 = load i32, ptr %1794, align 4
  %14130 = xor i32 %14129, 1
  store i32 %14130, ptr %1741, align 4
  store i32 255, ptr %1742, align 4
  store i32 0, ptr %1743, align 4
  %14131 = load i32, ptr %1741, align 4
  %14132 = shl i32 %14131, 31
  %14133 = load i32, ptr %1742, align 4
  %14134 = shl i32 %14133, 23
  %14135 = add i32 %14132, %14134
  %14136 = load i32, ptr %1743, align 4
  %14137 = add i32 %14135, %14136
  store i32 %14137, ptr %1791, align 4
  br label %subFloat32Sigs.exit

14138:                                            ; preds = %13873
  %14139 = load i32, ptr %1795, align 4
  %14140 = icmp eq i32 %14139, 0
  br i1 %14140, label %14141, label %14144

14141:                                            ; preds = %14138
  %14142 = load i32, ptr %1801, align 4
  %14143 = add nsw i32 %14142, 1
  store i32 %14143, ptr %1801, align 4
  br label %14147

14144:                                            ; preds = %14138
  %14145 = load i32, ptr %1798, align 4
  %14146 = or i32 %14145, 1073741824
  store i32 %14146, ptr %1798, align 4
  br label %14147

14147:                                            ; preds = %14144, %14141
  %14148 = load i32, ptr %1798, align 4
  %14149 = load i32, ptr %1801, align 4
  %14150 = sub nsw i32 0, %14149
  store i32 %14148, ptr %1744, align 4
  store i32 %14150, ptr %1745, align 4
  store ptr %1798, ptr %1746, align 8
  %14151 = load i32, ptr %1745, align 4
  %14152 = icmp eq i32 %14151, 0
  br i1 %14152, label %14153, label %14155

14153:                                            ; preds = %14147
  %14154 = load i32, ptr %1744, align 4
  store i32 %14154, ptr %1747, align 4
  br label %shift32RightJamming.exit24

14155:                                            ; preds = %14147
  %14156 = load i32, ptr %1745, align 4
  %14157 = icmp slt i32 %14156, 32
  br i1 %14157, label %14158, label %14170

14158:                                            ; preds = %14155
  %14159 = load i32, ptr %1744, align 4
  %14160 = load i32, ptr %1745, align 4
  %14161 = lshr i32 %14159, %14160
  %14162 = load i32, ptr %1744, align 4
  %14163 = load i32, ptr %1745, align 4
  %14164 = sub nsw i32 0, %14163
  %14165 = and i32 %14164, 31
  %14166 = shl i32 %14162, %14165
  %14167 = icmp ne i32 %14166, 0
  %14168 = zext i1 %14167 to i32
  %14169 = or i32 %14161, %14168
  store i32 %14169, ptr %1747, align 4
  br label %14174

14170:                                            ; preds = %14155
  %14171 = load i32, ptr %1744, align 4
  %14172 = icmp ne i32 %14171, 0
  %14173 = zext i1 %14172 to i32
  store i32 %14173, ptr %1747, align 4
  br label %14174

14174:                                            ; preds = %14170, %14158
  br label %shift32RightJamming.exit24

shift32RightJamming.exit24:                       ; preds = %14153, %14174
  %14175 = load i32, ptr %1747, align 4
  %14176 = load ptr, ptr %1746, align 8
  store i32 %14175, ptr %14176, align 4
  %14177 = load i32, ptr %1799, align 4
  %14178 = or i32 %14177, 1073741824
  store i32 %14178, ptr %1799, align 4
  br label %14179

14179:                                            ; preds = %shift32RightJamming.exit24, %14007
  %14180 = load i32, ptr %1799, align 4
  %14181 = load i32, ptr %1798, align 4
  %14182 = sub i32 %14180, %14181
  store i32 %14182, ptr %1800, align 4
  %14183 = load i32, ptr %1796, align 4
  store i32 %14183, ptr %1797, align 4
  %14184 = load i32, ptr %1794, align 4
  %14185 = xor i32 %14184, 1
  store i32 %14185, ptr %1794, align 4
  br label %14342

14186:                                            ; preds = %13867
  %14187 = load i32, ptr %1798, align 4
  %14188 = icmp ne i32 %14187, 0
  br i1 %14188, label %14189, label %14295

14189:                                            ; preds = %14186
  %14190 = load i32, ptr %1792, align 4
  %14191 = load i32, ptr %1793, align 4
  store i32 %14190, ptr %1754, align 4
  store i32 %14191, ptr %1755, align 4
  %14192 = load i32, ptr %1754, align 4
  store i32 %14192, ptr %1748, align 4
  %14193 = load i32, ptr %1748, align 4
  %14194 = shl i32 %14193, 1
  %14195 = icmp ult i32 -16777216, %14194
  %14196 = zext i1 %14195 to i32
  store i32 %14196, ptr %1756, align 4
  %14197 = load i32, ptr %1754, align 4
  store i32 %14197, ptr %1749, align 4
  %14198 = load i32, ptr %1749, align 4
  %14199 = lshr i32 %14198, 22
  %14200 = and i32 %14199, 511
  %14201 = icmp eq i32 %14200, 510
  br i1 %14201, label %14202, label %float32_is_signaling_nan.exit23

14202:                                            ; preds = %14189
  %14203 = load i32, ptr %1749, align 4
  %14204 = and i32 %14203, 4194303
  %14205 = icmp ne i32 %14204, 0
  br label %float32_is_signaling_nan.exit23

float32_is_signaling_nan.exit23:                  ; preds = %14189, %14202
  %14206 = phi i1 [ false, %14189 ], [ %14205, %14202 ]
  %14207 = zext i1 %14206 to i32
  store i32 %14207, ptr %1757, align 4
  %14208 = load i32, ptr %1755, align 4
  store i32 %14208, ptr %1750, align 4
  %14209 = load i32, ptr %1750, align 4
  %14210 = shl i32 %14209, 1
  %14211 = icmp ult i32 -16777216, %14210
  %14212 = zext i1 %14211 to i32
  store i32 %14212, ptr %1758, align 4
  %14213 = load i32, ptr %1755, align 4
  store i32 %14213, ptr %1751, align 4
  %14214 = load i32, ptr %1751, align 4
  %14215 = lshr i32 %14214, 22
  %14216 = and i32 %14215, 511
  %14217 = icmp eq i32 %14216, 510
  br i1 %14217, label %14218, label %float32_is_signaling_nan.exit22

14218:                                            ; preds = %float32_is_signaling_nan.exit23
  %14219 = load i32, ptr %1751, align 4
  %14220 = and i32 %14219, 4194303
  %14221 = icmp ne i32 %14220, 0
  br label %float32_is_signaling_nan.exit22

float32_is_signaling_nan.exit22:                  ; preds = %float32_is_signaling_nan.exit23, %14218
  %14222 = phi i1 [ false, %float32_is_signaling_nan.exit23 ], [ %14221, %14218 ]
  %14223 = zext i1 %14222 to i32
  store i32 %14223, ptr %1759, align 4
  %14224 = load i32, ptr %1754, align 4
  %14225 = or i32 %14224, 4194304
  store i32 %14225, ptr %1754, align 4
  %14226 = load i32, ptr %1755, align 4
  %14227 = or i32 %14226, 4194304
  store i32 %14227, ptr %1755, align 4
  %14228 = load i32, ptr %1757, align 4
  %14229 = load i32, ptr %1759, align 4
  %14230 = or i32 %14228, %14229
  %14231 = icmp ne i32 %14230, 0
  br i1 %14231, label %14232, label %14236

14232:                                            ; preds = %float32_is_signaling_nan.exit22
  store i32 16, ptr %1752, align 4
  %14233 = load i32, ptr %1752, align 4
  %14234 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %14235 = or i32 %14234, %14233
  store i32 %14235, ptr @movlite_inline_float_exception_flags, align 4
  br label %14236

14236:                                            ; preds = %14232, %float32_is_signaling_nan.exit22
  %14237 = load i32, ptr %1757, align 4
  %14238 = icmp ne i32 %14237, 0
  br i1 %14238, label %14239, label %14252

14239:                                            ; preds = %14236
  %14240 = load i32, ptr %1759, align 4
  %14241 = icmp ne i32 %14240, 0
  br i1 %14241, label %14242, label %14243

14242:                                            ; preds = %14239
  br label %14266

14243:                                            ; preds = %14239
  %14244 = load i32, ptr %1758, align 4
  %14245 = icmp ne i32 %14244, 0
  br i1 %14245, label %14246, label %14248

14246:                                            ; preds = %14243
  %14247 = load i32, ptr %1755, align 4
  br label %14250

14248:                                            ; preds = %14243
  %14249 = load i32, ptr %1754, align 4
  br label %14250

14250:                                            ; preds = %14248, %14246
  %14251 = phi i32 [ %14247, %14246 ], [ %14249, %14248 ]
  store i32 %14251, ptr %1753, align 4
  br label %propagateFloat32NaN.exit21

14252:                                            ; preds = %14236
  %14253 = load i32, ptr %1756, align 4
  %14254 = icmp ne i32 %14253, 0
  br i1 %14254, label %14255, label %14292

14255:                                            ; preds = %14252
  %14256 = load i32, ptr %1759, align 4
  %14257 = load i32, ptr %1758, align 4
  %14258 = icmp ne i32 %14257, 0
  %14259 = xor i1 %14258, true
  %14260 = zext i1 %14259 to i32
  %14261 = or i32 %14256, %14260
  %14262 = icmp ne i32 %14261, 0
  br i1 %14262, label %14263, label %14265

14263:                                            ; preds = %14255
  %14264 = load i32, ptr %1754, align 4
  store i32 %14264, ptr %1753, align 4
  br label %propagateFloat32NaN.exit21

14265:                                            ; preds = %14255
  br label %14266

14266:                                            ; preds = %14265, %14242
  %14267 = load i32, ptr %1754, align 4
  %14268 = shl i32 %14267, 1
  %14269 = load i32, ptr %1755, align 4
  %14270 = shl i32 %14269, 1
  %14271 = icmp ult i32 %14268, %14270
  br i1 %14271, label %14272, label %14274

14272:                                            ; preds = %14266
  %14273 = load i32, ptr %1755, align 4
  store i32 %14273, ptr %1753, align 4
  br label %propagateFloat32NaN.exit21

14274:                                            ; preds = %14266
  %14275 = load i32, ptr %1755, align 4
  %14276 = shl i32 %14275, 1
  %14277 = load i32, ptr %1754, align 4
  %14278 = shl i32 %14277, 1
  %14279 = icmp ult i32 %14276, %14278
  br i1 %14279, label %14280, label %14282

14280:                                            ; preds = %14274
  %14281 = load i32, ptr %1754, align 4
  store i32 %14281, ptr %1753, align 4
  br label %propagateFloat32NaN.exit21

14282:                                            ; preds = %14274
  %14283 = load i32, ptr %1754, align 4
  %14284 = load i32, ptr %1755, align 4
  %14285 = icmp ult i32 %14283, %14284
  br i1 %14285, label %14286, label %14288

14286:                                            ; preds = %14282
  %14287 = load i32, ptr %1754, align 4
  br label %14290

14288:                                            ; preds = %14282
  %14289 = load i32, ptr %1755, align 4
  br label %14290

14290:                                            ; preds = %14288, %14286
  %14291 = phi i32 [ %14287, %14286 ], [ %14289, %14288 ]
  store i32 %14291, ptr %1753, align 4
  br label %propagateFloat32NaN.exit21

14292:                                            ; preds = %14252
  %14293 = load i32, ptr %1755, align 4
  store i32 %14293, ptr %1753, align 4
  br label %propagateFloat32NaN.exit21

propagateFloat32NaN.exit21:                       ; preds = %14250, %14263, %14272, %14280, %14290, %14292
  %14294 = load i32, ptr %1753, align 4
  store i32 %14294, ptr %1791, align 4
  br label %subFloat32Sigs.exit

14295:                                            ; preds = %14186
  %14296 = load i32, ptr %1792, align 4
  store i32 %14296, ptr %1791, align 4
  br label %subFloat32Sigs.exit

14297:                                            ; preds = %13867
  %14298 = load i32, ptr %1796, align 4
  %14299 = icmp eq i32 %14298, 0
  br i1 %14299, label %14300, label %14303

14300:                                            ; preds = %14297
  %14301 = load i32, ptr %1801, align 4
  %14302 = add nsw i32 %14301, -1
  store i32 %14302, ptr %1801, align 4
  br label %14306

14303:                                            ; preds = %14297
  %14304 = load i32, ptr %1799, align 4
  %14305 = or i32 %14304, 1073741824
  store i32 %14305, ptr %1799, align 4
  br label %14306

14306:                                            ; preds = %14303, %14300
  %14307 = load i32, ptr %1799, align 4
  %14308 = load i32, ptr %1801, align 4
  store i32 %14307, ptr %1760, align 4
  store i32 %14308, ptr %1761, align 4
  store ptr %1799, ptr %1762, align 8
  %14309 = load i32, ptr %1761, align 4
  %14310 = icmp eq i32 %14309, 0
  br i1 %14310, label %14311, label %14313

14311:                                            ; preds = %14306
  %14312 = load i32, ptr %1760, align 4
  store i32 %14312, ptr %1763, align 4
  br label %shift32RightJamming.exit20

14313:                                            ; preds = %14306
  %14314 = load i32, ptr %1761, align 4
  %14315 = icmp slt i32 %14314, 32
  br i1 %14315, label %14316, label %14328

14316:                                            ; preds = %14313
  %14317 = load i32, ptr %1760, align 4
  %14318 = load i32, ptr %1761, align 4
  %14319 = lshr i32 %14317, %14318
  %14320 = load i32, ptr %1760, align 4
  %14321 = load i32, ptr %1761, align 4
  %14322 = sub nsw i32 0, %14321
  %14323 = and i32 %14322, 31
  %14324 = shl i32 %14320, %14323
  %14325 = icmp ne i32 %14324, 0
  %14326 = zext i1 %14325 to i32
  %14327 = or i32 %14319, %14326
  store i32 %14327, ptr %1763, align 4
  br label %14332

14328:                                            ; preds = %14313
  %14329 = load i32, ptr %1760, align 4
  %14330 = icmp ne i32 %14329, 0
  %14331 = zext i1 %14330 to i32
  store i32 %14331, ptr %1763, align 4
  br label %14332

14332:                                            ; preds = %14328, %14316
  br label %shift32RightJamming.exit20

shift32RightJamming.exit20:                       ; preds = %14311, %14332
  %14333 = load i32, ptr %1763, align 4
  %14334 = load ptr, ptr %1762, align 8
  store i32 %14333, ptr %14334, align 4
  %14335 = load i32, ptr %1798, align 4
  %14336 = or i32 %14335, 1073741824
  store i32 %14336, ptr %1798, align 4
  br label %14337

14337:                                            ; preds = %shift32RightJamming.exit20, %14002
  %14338 = load i32, ptr %1798, align 4
  %14339 = load i32, ptr %1799, align 4
  %14340 = sub i32 %14338, %14339
  store i32 %14340, ptr %1800, align 4
  %14341 = load i32, ptr %1795, align 4
  store i32 %14341, ptr %1797, align 4
  br label %14342

14342:                                            ; preds = %14337, %14179
  %14343 = load i32, ptr %1797, align 4
  %14344 = add nsw i32 %14343, -1
  store i32 %14344, ptr %1797, align 4
  %14345 = load i32, ptr %1794, align 4
  %14346 = load i32, ptr %1797, align 4
  %14347 = load i32, ptr %1800, align 4
  store i32 %14345, ptr %1787, align 4
  store i32 %14346, ptr %1788, align 4
  store i32 %14347, ptr %1789, align 4
  %14348 = load i32, ptr %1789, align 4
  store i32 %14348, ptr %1764, align 4
  store i32 0, ptr %1765, align 4
  %14349 = load i32, ptr %1764, align 4
  %14350 = icmp ult i32 %14349, 65536
  br i1 %14350, label %14351, label %14356

14351:                                            ; preds = %14342
  %14352 = load i32, ptr %1765, align 4
  %14353 = add nsw i32 %14352, 16
  store i32 %14353, ptr %1765, align 4
  %14354 = load i32, ptr %1764, align 4
  %14355 = shl i32 %14354, 16
  store i32 %14355, ptr %1764, align 4
  br label %14356

14356:                                            ; preds = %14351, %14342
  %14357 = load i32, ptr %1764, align 4
  %14358 = icmp ult i32 %14357, 16777216
  br i1 %14358, label %14359, label %countLeadingZeros32.exit19

14359:                                            ; preds = %14356
  %14360 = load i32, ptr %1765, align 4
  %14361 = add nsw i32 %14360, 8
  store i32 %14361, ptr %1765, align 4
  %14362 = load i32, ptr %1764, align 4
  %14363 = shl i32 %14362, 8
  store i32 %14363, ptr %1764, align 4
  br label %countLeadingZeros32.exit19

countLeadingZeros32.exit19:                       ; preds = %14356, %14359
  %14364 = load i32, ptr %1764, align 4
  %14365 = lshr i32 %14364, 24
  %14366 = zext i32 %14365 to i64
  %14367 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %14366
  %14368 = load i32, ptr %14367, align 4
  %14369 = load i32, ptr %1765, align 4
  %14370 = add nsw i32 %14369, %14368
  store i32 %14370, ptr %1765, align 4
  %14371 = load i32, ptr %1765, align 4
  %14372 = sub nsw i32 %14371, 1
  store i32 %14372, ptr %1790, align 4
  %14373 = load i32, ptr %1787, align 4
  %14374 = load i32, ptr %1788, align 4
  %14375 = load i32, ptr %1790, align 4
  %14376 = sub nsw i32 %14374, %14375
  %14377 = load i32, ptr %1789, align 4
  %14378 = load i32, ptr %1790, align 4
  %14379 = shl i32 %14377, %14378
  store i32 %14373, ptr %1779, align 4
  store i32 %14376, ptr %1780, align 4
  store i32 %14379, ptr %1781, align 4
  %14380 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %14380, ptr %1782, align 4
  %14381 = load i32, ptr %1782, align 4
  %14382 = icmp eq i32 %14381, 0
  %14383 = zext i1 %14382 to i32
  store i32 %14383, ptr %1783, align 4
  store i32 64, ptr %1784, align 4
  %14384 = load i32, ptr %1783, align 4
  %14385 = icmp ne i32 %14384, 0
  br i1 %14385, label %14405, label %14386

14386:                                            ; preds = %countLeadingZeros32.exit19
  %14387 = load i32, ptr %1782, align 4
  %14388 = icmp eq i32 %14387, 1
  br i1 %14388, label %14389, label %14390

14389:                                            ; preds = %14386
  store i32 0, ptr %1784, align 4
  br label %14404

14390:                                            ; preds = %14386
  store i32 127, ptr %1784, align 4
  %14391 = load i32, ptr %1779, align 4
  %14392 = icmp ne i32 %14391, 0
  br i1 %14392, label %14393, label %14398

14393:                                            ; preds = %14390
  %14394 = load i32, ptr %1782, align 4
  %14395 = icmp eq i32 %14394, 3
  br i1 %14395, label %14396, label %14397

14396:                                            ; preds = %14393
  store i32 0, ptr %1784, align 4
  br label %14397

14397:                                            ; preds = %14396, %14393
  br label %14403

14398:                                            ; preds = %14390
  %14399 = load i32, ptr %1782, align 4
  %14400 = icmp eq i32 %14399, 2
  br i1 %14400, label %14401, label %14402

14401:                                            ; preds = %14398
  store i32 0, ptr %1784, align 4
  br label %14402

14402:                                            ; preds = %14401, %14398
  br label %14403

14403:                                            ; preds = %14402, %14397
  br label %14404

14404:                                            ; preds = %14403, %14389
  br label %14405

14405:                                            ; preds = %14404, %countLeadingZeros32.exit19
  %14406 = load i32, ptr %1781, align 4
  %14407 = and i32 %14406, 127
  store i32 %14407, ptr %1785, align 4
  %14408 = load i32, ptr %1780, align 4
  %14409 = trunc i32 %14408 to i16
  %14410 = zext i16 %14409 to i32
  %14411 = icmp sle i32 253, %14410
  br i1 %14411, label %14412, label %14498

14412:                                            ; preds = %14405
  %14413 = load i32, ptr %1780, align 4
  %14414 = icmp slt i32 253, %14413
  br i1 %14414, label %14423, label %14415

14415:                                            ; preds = %14412
  %14416 = load i32, ptr %1780, align 4
  %14417 = icmp eq i32 %14416, 253
  br i1 %14417, label %14418, label %14439

14418:                                            ; preds = %14415
  %14419 = load i32, ptr %1781, align 4
  %14420 = load i32, ptr %1784, align 4
  %14421 = add i32 %14419, %14420
  %14422 = icmp slt i32 %14421, 0
  br i1 %14422, label %14423, label %14439

14423:                                            ; preds = %14418, %14412
  store i32 5, ptr %1766, align 4
  %14424 = load i32, ptr %1766, align 4
  %14425 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %14426 = or i32 %14425, %14424
  store i32 %14426, ptr @movlite_inline_float_exception_flags, align 4
  %14427 = load i32, ptr %1779, align 4
  store i32 %14427, ptr %1767, align 4
  store i32 255, ptr %1768, align 4
  store i32 0, ptr %1769, align 4
  %14428 = load i32, ptr %1767, align 4
  %14429 = shl i32 %14428, 31
  %14430 = load i32, ptr %1768, align 4
  %14431 = shl i32 %14430, 23
  %14432 = add i32 %14429, %14431
  %14433 = load i32, ptr %1769, align 4
  %14434 = add i32 %14432, %14433
  %14435 = load i32, ptr %1784, align 4
  %14436 = icmp eq i32 %14435, 0
  %14437 = zext i1 %14436 to i32
  %14438 = sub i32 %14434, %14437
  store i32 %14438, ptr %1778, align 4
  br label %roundAndPackFloat32.exit17

14439:                                            ; preds = %14418, %14415
  %14440 = load i32, ptr %1780, align 4
  %14441 = icmp slt i32 %14440, 0
  br i1 %14441, label %14442, label %14497

14442:                                            ; preds = %14439
  %14443 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %14444 = icmp eq i32 %14443, 1
  br i1 %14444, label %14453, label %14445

14445:                                            ; preds = %14442
  %14446 = load i32, ptr %1780, align 4
  %14447 = icmp slt i32 %14446, -1
  br i1 %14447, label %14453, label %14448

14448:                                            ; preds = %14445
  %14449 = load i32, ptr %1781, align 4
  %14450 = load i32, ptr %1784, align 4
  %14451 = add i32 %14449, %14450
  %14452 = icmp ult i32 %14451, -2147483648
  br label %14453

14453:                                            ; preds = %14448, %14445, %14442
  %14454 = phi i1 [ true, %14445 ], [ true, %14442 ], [ %14452, %14448 ]
  %14455 = zext i1 %14454 to i32
  store i32 %14455, ptr %1786, align 4
  %14456 = load i32, ptr %1781, align 4
  %14457 = load i32, ptr %1780, align 4
  %14458 = sub nsw i32 0, %14457
  store i32 %14456, ptr %1770, align 4
  store i32 %14458, ptr %1771, align 4
  store ptr %1781, ptr %1772, align 8
  %14459 = load i32, ptr %1771, align 4
  %14460 = icmp eq i32 %14459, 0
  br i1 %14460, label %14461, label %14463

14461:                                            ; preds = %14453
  %14462 = load i32, ptr %1770, align 4
  store i32 %14462, ptr %1773, align 4
  br label %shift32RightJamming.exit18

14463:                                            ; preds = %14453
  %14464 = load i32, ptr %1771, align 4
  %14465 = icmp slt i32 %14464, 32
  br i1 %14465, label %14466, label %14478

14466:                                            ; preds = %14463
  %14467 = load i32, ptr %1770, align 4
  %14468 = load i32, ptr %1771, align 4
  %14469 = lshr i32 %14467, %14468
  %14470 = load i32, ptr %1770, align 4
  %14471 = load i32, ptr %1771, align 4
  %14472 = sub nsw i32 0, %14471
  %14473 = and i32 %14472, 31
  %14474 = shl i32 %14470, %14473
  %14475 = icmp ne i32 %14474, 0
  %14476 = zext i1 %14475 to i32
  %14477 = or i32 %14469, %14476
  store i32 %14477, ptr %1773, align 4
  br label %14482

14478:                                            ; preds = %14463
  %14479 = load i32, ptr %1770, align 4
  %14480 = icmp ne i32 %14479, 0
  %14481 = zext i1 %14480 to i32
  store i32 %14481, ptr %1773, align 4
  br label %14482

14482:                                            ; preds = %14478, %14466
  br label %shift32RightJamming.exit18

shift32RightJamming.exit18:                       ; preds = %14461, %14482
  %14483 = load i32, ptr %1773, align 4
  %14484 = load ptr, ptr %1772, align 8
  store i32 %14483, ptr %14484, align 4
  store i32 0, ptr %1780, align 4
  %14485 = load i32, ptr %1781, align 4
  %14486 = and i32 %14485, 127
  store i32 %14486, ptr %1785, align 4
  %14487 = load i32, ptr %1786, align 4
  %14488 = icmp ne i32 %14487, 0
  br i1 %14488, label %14489, label %14496

14489:                                            ; preds = %shift32RightJamming.exit18
  %14490 = load i32, ptr %1785, align 4
  %14491 = icmp ne i32 %14490, 0
  br i1 %14491, label %14492, label %14496

14492:                                            ; preds = %14489
  store i32 2, ptr %1774, align 4
  %14493 = load i32, ptr %1774, align 4
  %14494 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %14495 = or i32 %14494, %14493
  store i32 %14495, ptr @movlite_inline_float_exception_flags, align 4
  br label %14496

14496:                                            ; preds = %14492, %14489, %shift32RightJamming.exit18
  br label %14497

14497:                                            ; preds = %14496, %14439
  br label %14498

14498:                                            ; preds = %14497, %14405
  %14499 = load i32, ptr %1785, align 4
  %14500 = icmp ne i32 %14499, 0
  br i1 %14500, label %14501, label %14504

14501:                                            ; preds = %14498
  %14502 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %14503 = or i32 %14502, 1
  store i32 %14503, ptr @movlite_inline_float_exception_flags, align 4
  br label %14504

14504:                                            ; preds = %14501, %14498
  %14505 = load i32, ptr %1781, align 4
  %14506 = load i32, ptr %1784, align 4
  %14507 = add i32 %14505, %14506
  %14508 = lshr i32 %14507, 7
  store i32 %14508, ptr %1781, align 4
  %14509 = load i32, ptr %1785, align 4
  %14510 = xor i32 %14509, 64
  %14511 = icmp eq i32 %14510, 0
  %14512 = zext i1 %14511 to i32
  %14513 = load i32, ptr %1783, align 4
  %14514 = and i32 %14512, %14513
  %14515 = xor i32 %14514, -1
  %14516 = load i32, ptr %1781, align 4
  %14517 = and i32 %14516, %14515
  store i32 %14517, ptr %1781, align 4
  %14518 = load i32, ptr %1781, align 4
  %14519 = icmp eq i32 %14518, 0
  br i1 %14519, label %14520, label %14521

14520:                                            ; preds = %14504
  store i32 0, ptr %1780, align 4
  br label %14521

14521:                                            ; preds = %14520, %14504
  %14522 = load i32, ptr %1779, align 4
  %14523 = load i32, ptr %1780, align 4
  %14524 = load i32, ptr %1781, align 4
  store i32 %14522, ptr %1775, align 4
  store i32 %14523, ptr %1776, align 4
  store i32 %14524, ptr %1777, align 4
  %14525 = load i32, ptr %1775, align 4
  %14526 = shl i32 %14525, 31
  %14527 = load i32, ptr %1776, align 4
  %14528 = shl i32 %14527, 23
  %14529 = add i32 %14526, %14528
  %14530 = load i32, ptr %1777, align 4
  %14531 = add i32 %14529, %14530
  store i32 %14531, ptr %1778, align 4
  br label %roundAndPackFloat32.exit17

roundAndPackFloat32.exit17:                       ; preds = %14423, %14521
  %14532 = load i32, ptr %1778, align 4
  store i32 %14532, ptr %1791, align 4
  br label %subFloat32Sigs.exit

subFloat32Sigs.exit:                              ; preds = %propagateFloat32NaN.exit28, %13990, %14008, %propagateFloat32NaN.exit25, %14128, %propagateFloat32NaN.exit21, %14295, %roundAndPackFloat32.exit17
  %14533 = load i32, ptr %1791, align 4
  store i32 %14533, ptr %1802, align 4
  br label %float32_add.exit

float32_add.exit:                                 ; preds = %addFloat32Sigs.exit, %subFloat32Sigs.exit
  %14534 = load i32, ptr %1802, align 4
  %14535 = bitcast i32 %14534 to float
  store float %14535, ptr %2024, align 4
  %14536 = load float, ptr %2024, align 4
  %14537 = load float, ptr %2024, align 4
  %14538 = bitcast float %14536 to i32
  %14539 = bitcast float %14537 to i32
  store i32 %14538, ptr %1897, align 4
  store i32 %14539, ptr %1898, align 4
  %14540 = load i32, ptr %1897, align 4
  store i32 %14540, ptr %1807, align 4
  %14541 = load i32, ptr %1807, align 4
  %14542 = and i32 %14541, 8388607
  store i32 %14542, ptr %1905, align 4
  %14543 = load i32, ptr %1897, align 4
  store i32 %14543, ptr %1808, align 4
  %14544 = load i32, ptr %1808, align 4
  %14545 = lshr i32 %14544, 23
  %14546 = and i32 %14545, 255
  store i32 %14546, ptr %1902, align 4
  %14547 = load i32, ptr %1897, align 4
  store i32 %14547, ptr %1809, align 4
  %14548 = load i32, ptr %1809, align 4
  %14549 = lshr i32 %14548, 31
  store i32 %14549, ptr %1899, align 4
  %14550 = load i32, ptr %1898, align 4
  store i32 %14550, ptr %1810, align 4
  %14551 = load i32, ptr %1810, align 4
  %14552 = and i32 %14551, 8388607
  store i32 %14552, ptr %1906, align 4
  %14553 = load i32, ptr %1898, align 4
  store i32 %14553, ptr %1811, align 4
  %14554 = load i32, ptr %1811, align 4
  %14555 = lshr i32 %14554, 23
  %14556 = and i32 %14555, 255
  store i32 %14556, ptr %1903, align 4
  %14557 = load i32, ptr %1898, align 4
  store i32 %14557, ptr %1812, align 4
  %14558 = load i32, ptr %1812, align 4
  %14559 = lshr i32 %14558, 31
  store i32 %14559, ptr %1900, align 4
  %14560 = load i32, ptr %1899, align 4
  %14561 = load i32, ptr %1900, align 4
  %14562 = xor i32 %14560, %14561
  store i32 %14562, ptr %1901, align 4
  %14563 = load i32, ptr %1902, align 4
  %14564 = icmp eq i32 %14563, 255
  br i1 %14564, label %14565, label %14698

14565:                                            ; preds = %float32_add.exit
  %14566 = load i32, ptr %1905, align 4
  %14567 = icmp ne i32 %14566, 0
  br i1 %14567, label %14574, label %14568

14568:                                            ; preds = %14565
  %14569 = load i32, ptr %1903, align 4
  %14570 = icmp eq i32 %14569, 255
  br i1 %14570, label %14571, label %14680

14571:                                            ; preds = %14568
  %14572 = load i32, ptr %1906, align 4
  %14573 = icmp ne i32 %14572, 0
  br i1 %14573, label %14574, label %14680

14574:                                            ; preds = %14571, %14565
  %14575 = load i32, ptr %1897, align 4
  %14576 = load i32, ptr %1898, align 4
  store i32 %14575, ptr %1819, align 4
  store i32 %14576, ptr %1820, align 4
  %14577 = load i32, ptr %1819, align 4
  store i32 %14577, ptr %1813, align 4
  %14578 = load i32, ptr %1813, align 4
  %14579 = shl i32 %14578, 1
  %14580 = icmp ult i32 -16777216, %14579
  %14581 = zext i1 %14580 to i32
  store i32 %14581, ptr %1821, align 4
  %14582 = load i32, ptr %1819, align 4
  store i32 %14582, ptr %1814, align 4
  %14583 = load i32, ptr %1814, align 4
  %14584 = lshr i32 %14583, 22
  %14585 = and i32 %14584, 511
  %14586 = icmp eq i32 %14585, 510
  br i1 %14586, label %14587, label %float32_is_signaling_nan.exit16

14587:                                            ; preds = %14574
  %14588 = load i32, ptr %1814, align 4
  %14589 = and i32 %14588, 4194303
  %14590 = icmp ne i32 %14589, 0
  br label %float32_is_signaling_nan.exit16

float32_is_signaling_nan.exit16:                  ; preds = %14574, %14587
  %14591 = phi i1 [ false, %14574 ], [ %14590, %14587 ]
  %14592 = zext i1 %14591 to i32
  store i32 %14592, ptr %1822, align 4
  %14593 = load i32, ptr %1820, align 4
  store i32 %14593, ptr %1815, align 4
  %14594 = load i32, ptr %1815, align 4
  %14595 = shl i32 %14594, 1
  %14596 = icmp ult i32 -16777216, %14595
  %14597 = zext i1 %14596 to i32
  store i32 %14597, ptr %1823, align 4
  %14598 = load i32, ptr %1820, align 4
  store i32 %14598, ptr %1816, align 4
  %14599 = load i32, ptr %1816, align 4
  %14600 = lshr i32 %14599, 22
  %14601 = and i32 %14600, 511
  %14602 = icmp eq i32 %14601, 510
  br i1 %14602, label %14603, label %float32_is_signaling_nan.exit15

14603:                                            ; preds = %float32_is_signaling_nan.exit16
  %14604 = load i32, ptr %1816, align 4
  %14605 = and i32 %14604, 4194303
  %14606 = icmp ne i32 %14605, 0
  br label %float32_is_signaling_nan.exit15

float32_is_signaling_nan.exit15:                  ; preds = %float32_is_signaling_nan.exit16, %14603
  %14607 = phi i1 [ false, %float32_is_signaling_nan.exit16 ], [ %14606, %14603 ]
  %14608 = zext i1 %14607 to i32
  store i32 %14608, ptr %1824, align 4
  %14609 = load i32, ptr %1819, align 4
  %14610 = or i32 %14609, 4194304
  store i32 %14610, ptr %1819, align 4
  %14611 = load i32, ptr %1820, align 4
  %14612 = or i32 %14611, 4194304
  store i32 %14612, ptr %1820, align 4
  %14613 = load i32, ptr %1822, align 4
  %14614 = load i32, ptr %1824, align 4
  %14615 = or i32 %14613, %14614
  %14616 = icmp ne i32 %14615, 0
  br i1 %14616, label %14617, label %14621

14617:                                            ; preds = %float32_is_signaling_nan.exit15
  store i32 16, ptr %1817, align 4
  %14618 = load i32, ptr %1817, align 4
  %14619 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %14620 = or i32 %14619, %14618
  store i32 %14620, ptr @movlite_inline_float_exception_flags, align 4
  br label %14621

14621:                                            ; preds = %14617, %float32_is_signaling_nan.exit15
  %14622 = load i32, ptr %1822, align 4
  %14623 = icmp ne i32 %14622, 0
  br i1 %14623, label %14624, label %14637

14624:                                            ; preds = %14621
  %14625 = load i32, ptr %1824, align 4
  %14626 = icmp ne i32 %14625, 0
  br i1 %14626, label %14627, label %14628

14627:                                            ; preds = %14624
  br label %14651

14628:                                            ; preds = %14624
  %14629 = load i32, ptr %1823, align 4
  %14630 = icmp ne i32 %14629, 0
  br i1 %14630, label %14631, label %14633

14631:                                            ; preds = %14628
  %14632 = load i32, ptr %1820, align 4
  br label %14635

14633:                                            ; preds = %14628
  %14634 = load i32, ptr %1819, align 4
  br label %14635

14635:                                            ; preds = %14633, %14631
  %14636 = phi i32 [ %14632, %14631 ], [ %14634, %14633 ]
  store i32 %14636, ptr %1818, align 4
  br label %propagateFloat32NaN.exit14

14637:                                            ; preds = %14621
  %14638 = load i32, ptr %1821, align 4
  %14639 = icmp ne i32 %14638, 0
  br i1 %14639, label %14640, label %14677

14640:                                            ; preds = %14637
  %14641 = load i32, ptr %1824, align 4
  %14642 = load i32, ptr %1823, align 4
  %14643 = icmp ne i32 %14642, 0
  %14644 = xor i1 %14643, true
  %14645 = zext i1 %14644 to i32
  %14646 = or i32 %14641, %14645
  %14647 = icmp ne i32 %14646, 0
  br i1 %14647, label %14648, label %14650

14648:                                            ; preds = %14640
  %14649 = load i32, ptr %1819, align 4
  store i32 %14649, ptr %1818, align 4
  br label %propagateFloat32NaN.exit14

14650:                                            ; preds = %14640
  br label %14651

14651:                                            ; preds = %14650, %14627
  %14652 = load i32, ptr %1819, align 4
  %14653 = shl i32 %14652, 1
  %14654 = load i32, ptr %1820, align 4
  %14655 = shl i32 %14654, 1
  %14656 = icmp ult i32 %14653, %14655
  br i1 %14656, label %14657, label %14659

14657:                                            ; preds = %14651
  %14658 = load i32, ptr %1820, align 4
  store i32 %14658, ptr %1818, align 4
  br label %propagateFloat32NaN.exit14

14659:                                            ; preds = %14651
  %14660 = load i32, ptr %1820, align 4
  %14661 = shl i32 %14660, 1
  %14662 = load i32, ptr %1819, align 4
  %14663 = shl i32 %14662, 1
  %14664 = icmp ult i32 %14661, %14663
  br i1 %14664, label %14665, label %14667

14665:                                            ; preds = %14659
  %14666 = load i32, ptr %1819, align 4
  store i32 %14666, ptr %1818, align 4
  br label %propagateFloat32NaN.exit14

14667:                                            ; preds = %14659
  %14668 = load i32, ptr %1819, align 4
  %14669 = load i32, ptr %1820, align 4
  %14670 = icmp ult i32 %14668, %14669
  br i1 %14670, label %14671, label %14673

14671:                                            ; preds = %14667
  %14672 = load i32, ptr %1819, align 4
  br label %14675

14673:                                            ; preds = %14667
  %14674 = load i32, ptr %1820, align 4
  br label %14675

14675:                                            ; preds = %14673, %14671
  %14676 = phi i32 [ %14672, %14671 ], [ %14674, %14673 ]
  store i32 %14676, ptr %1818, align 4
  br label %propagateFloat32NaN.exit14

14677:                                            ; preds = %14637
  %14678 = load i32, ptr %1820, align 4
  store i32 %14678, ptr %1818, align 4
  br label %propagateFloat32NaN.exit14

propagateFloat32NaN.exit14:                       ; preds = %14635, %14648, %14657, %14665, %14675, %14677
  %14679 = load i32, ptr %1818, align 4
  store i32 %14679, ptr %1896, align 4
  br label %float32_mul.exit6

14680:                                            ; preds = %14571, %14568
  %14681 = load i32, ptr %1903, align 4
  %14682 = load i32, ptr %1906, align 4
  %14683 = or i32 %14681, %14682
  %14684 = icmp eq i32 %14683, 0
  br i1 %14684, label %14685, label %14689

14685:                                            ; preds = %14680
  store i32 16, ptr %1825, align 4
  %14686 = load i32, ptr %1825, align 4
  %14687 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %14688 = or i32 %14687, %14686
  store i32 %14688, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1896, align 4
  br label %float32_mul.exit6

14689:                                            ; preds = %14680
  %14690 = load i32, ptr %1901, align 4
  store i32 %14690, ptr %1826, align 4
  store i32 255, ptr %1827, align 4
  store i32 0, ptr %1828, align 4
  %14691 = load i32, ptr %1826, align 4
  %14692 = shl i32 %14691, 31
  %14693 = load i32, ptr %1827, align 4
  %14694 = shl i32 %14693, 23
  %14695 = add i32 %14692, %14694
  %14696 = load i32, ptr %1828, align 4
  %14697 = add i32 %14695, %14696
  store i32 %14697, ptr %1896, align 4
  br label %float32_mul.exit6

14698:                                            ; preds = %float32_add.exit
  %14699 = load i32, ptr %1903, align 4
  %14700 = icmp eq i32 %14699, 255
  br i1 %14700, label %14701, label %14828

14701:                                            ; preds = %14698
  %14702 = load i32, ptr %1906, align 4
  %14703 = icmp ne i32 %14702, 0
  br i1 %14703, label %14704, label %14810

14704:                                            ; preds = %14701
  %14705 = load i32, ptr %1897, align 4
  %14706 = load i32, ptr %1898, align 4
  store i32 %14705, ptr %1835, align 4
  store i32 %14706, ptr %1836, align 4
  %14707 = load i32, ptr %1835, align 4
  store i32 %14707, ptr %1829, align 4
  %14708 = load i32, ptr %1829, align 4
  %14709 = shl i32 %14708, 1
  %14710 = icmp ult i32 -16777216, %14709
  %14711 = zext i1 %14710 to i32
  store i32 %14711, ptr %1837, align 4
  %14712 = load i32, ptr %1835, align 4
  store i32 %14712, ptr %1830, align 4
  %14713 = load i32, ptr %1830, align 4
  %14714 = lshr i32 %14713, 22
  %14715 = and i32 %14714, 511
  %14716 = icmp eq i32 %14715, 510
  br i1 %14716, label %14717, label %float32_is_signaling_nan.exit13

14717:                                            ; preds = %14704
  %14718 = load i32, ptr %1830, align 4
  %14719 = and i32 %14718, 4194303
  %14720 = icmp ne i32 %14719, 0
  br label %float32_is_signaling_nan.exit13

float32_is_signaling_nan.exit13:                  ; preds = %14704, %14717
  %14721 = phi i1 [ false, %14704 ], [ %14720, %14717 ]
  %14722 = zext i1 %14721 to i32
  store i32 %14722, ptr %1838, align 4
  %14723 = load i32, ptr %1836, align 4
  store i32 %14723, ptr %1831, align 4
  %14724 = load i32, ptr %1831, align 4
  %14725 = shl i32 %14724, 1
  %14726 = icmp ult i32 -16777216, %14725
  %14727 = zext i1 %14726 to i32
  store i32 %14727, ptr %1839, align 4
  %14728 = load i32, ptr %1836, align 4
  store i32 %14728, ptr %1832, align 4
  %14729 = load i32, ptr %1832, align 4
  %14730 = lshr i32 %14729, 22
  %14731 = and i32 %14730, 511
  %14732 = icmp eq i32 %14731, 510
  br i1 %14732, label %14733, label %float32_is_signaling_nan.exit12

14733:                                            ; preds = %float32_is_signaling_nan.exit13
  %14734 = load i32, ptr %1832, align 4
  %14735 = and i32 %14734, 4194303
  %14736 = icmp ne i32 %14735, 0
  br label %float32_is_signaling_nan.exit12

float32_is_signaling_nan.exit12:                  ; preds = %float32_is_signaling_nan.exit13, %14733
  %14737 = phi i1 [ false, %float32_is_signaling_nan.exit13 ], [ %14736, %14733 ]
  %14738 = zext i1 %14737 to i32
  store i32 %14738, ptr %1840, align 4
  %14739 = load i32, ptr %1835, align 4
  %14740 = or i32 %14739, 4194304
  store i32 %14740, ptr %1835, align 4
  %14741 = load i32, ptr %1836, align 4
  %14742 = or i32 %14741, 4194304
  store i32 %14742, ptr %1836, align 4
  %14743 = load i32, ptr %1838, align 4
  %14744 = load i32, ptr %1840, align 4
  %14745 = or i32 %14743, %14744
  %14746 = icmp ne i32 %14745, 0
  br i1 %14746, label %14747, label %14751

14747:                                            ; preds = %float32_is_signaling_nan.exit12
  store i32 16, ptr %1833, align 4
  %14748 = load i32, ptr %1833, align 4
  %14749 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %14750 = or i32 %14749, %14748
  store i32 %14750, ptr @movlite_inline_float_exception_flags, align 4
  br label %14751

14751:                                            ; preds = %14747, %float32_is_signaling_nan.exit12
  %14752 = load i32, ptr %1838, align 4
  %14753 = icmp ne i32 %14752, 0
  br i1 %14753, label %14754, label %14767

14754:                                            ; preds = %14751
  %14755 = load i32, ptr %1840, align 4
  %14756 = icmp ne i32 %14755, 0
  br i1 %14756, label %14757, label %14758

14757:                                            ; preds = %14754
  br label %14781

14758:                                            ; preds = %14754
  %14759 = load i32, ptr %1839, align 4
  %14760 = icmp ne i32 %14759, 0
  br i1 %14760, label %14761, label %14763

14761:                                            ; preds = %14758
  %14762 = load i32, ptr %1836, align 4
  br label %14765

14763:                                            ; preds = %14758
  %14764 = load i32, ptr %1835, align 4
  br label %14765

14765:                                            ; preds = %14763, %14761
  %14766 = phi i32 [ %14762, %14761 ], [ %14764, %14763 ]
  store i32 %14766, ptr %1834, align 4
  br label %propagateFloat32NaN.exit11

14767:                                            ; preds = %14751
  %14768 = load i32, ptr %1837, align 4
  %14769 = icmp ne i32 %14768, 0
  br i1 %14769, label %14770, label %14807

14770:                                            ; preds = %14767
  %14771 = load i32, ptr %1840, align 4
  %14772 = load i32, ptr %1839, align 4
  %14773 = icmp ne i32 %14772, 0
  %14774 = xor i1 %14773, true
  %14775 = zext i1 %14774 to i32
  %14776 = or i32 %14771, %14775
  %14777 = icmp ne i32 %14776, 0
  br i1 %14777, label %14778, label %14780

14778:                                            ; preds = %14770
  %14779 = load i32, ptr %1835, align 4
  store i32 %14779, ptr %1834, align 4
  br label %propagateFloat32NaN.exit11

14780:                                            ; preds = %14770
  br label %14781

14781:                                            ; preds = %14780, %14757
  %14782 = load i32, ptr %1835, align 4
  %14783 = shl i32 %14782, 1
  %14784 = load i32, ptr %1836, align 4
  %14785 = shl i32 %14784, 1
  %14786 = icmp ult i32 %14783, %14785
  br i1 %14786, label %14787, label %14789

14787:                                            ; preds = %14781
  %14788 = load i32, ptr %1836, align 4
  store i32 %14788, ptr %1834, align 4
  br label %propagateFloat32NaN.exit11

14789:                                            ; preds = %14781
  %14790 = load i32, ptr %1836, align 4
  %14791 = shl i32 %14790, 1
  %14792 = load i32, ptr %1835, align 4
  %14793 = shl i32 %14792, 1
  %14794 = icmp ult i32 %14791, %14793
  br i1 %14794, label %14795, label %14797

14795:                                            ; preds = %14789
  %14796 = load i32, ptr %1835, align 4
  store i32 %14796, ptr %1834, align 4
  br label %propagateFloat32NaN.exit11

14797:                                            ; preds = %14789
  %14798 = load i32, ptr %1835, align 4
  %14799 = load i32, ptr %1836, align 4
  %14800 = icmp ult i32 %14798, %14799
  br i1 %14800, label %14801, label %14803

14801:                                            ; preds = %14797
  %14802 = load i32, ptr %1835, align 4
  br label %14805

14803:                                            ; preds = %14797
  %14804 = load i32, ptr %1836, align 4
  br label %14805

14805:                                            ; preds = %14803, %14801
  %14806 = phi i32 [ %14802, %14801 ], [ %14804, %14803 ]
  store i32 %14806, ptr %1834, align 4
  br label %propagateFloat32NaN.exit11

14807:                                            ; preds = %14767
  %14808 = load i32, ptr %1836, align 4
  store i32 %14808, ptr %1834, align 4
  br label %propagateFloat32NaN.exit11

propagateFloat32NaN.exit11:                       ; preds = %14765, %14778, %14787, %14795, %14805, %14807
  %14809 = load i32, ptr %1834, align 4
  store i32 %14809, ptr %1896, align 4
  br label %float32_mul.exit6

14810:                                            ; preds = %14701
  %14811 = load i32, ptr %1902, align 4
  %14812 = load i32, ptr %1905, align 4
  %14813 = or i32 %14811, %14812
  %14814 = icmp eq i32 %14813, 0
  br i1 %14814, label %14815, label %14819

14815:                                            ; preds = %14810
  store i32 16, ptr %1841, align 4
  %14816 = load i32, ptr %1841, align 4
  %14817 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %14818 = or i32 %14817, %14816
  store i32 %14818, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1896, align 4
  br label %float32_mul.exit6

14819:                                            ; preds = %14810
  %14820 = load i32, ptr %1901, align 4
  store i32 %14820, ptr %1842, align 4
  store i32 255, ptr %1843, align 4
  store i32 0, ptr %1844, align 4
  %14821 = load i32, ptr %1842, align 4
  %14822 = shl i32 %14821, 31
  %14823 = load i32, ptr %1843, align 4
  %14824 = shl i32 %14823, 23
  %14825 = add i32 %14822, %14824
  %14826 = load i32, ptr %1844, align 4
  %14827 = add i32 %14825, %14826
  store i32 %14827, ptr %1896, align 4
  br label %float32_mul.exit6

14828:                                            ; preds = %14698
  %14829 = load i32, ptr %1902, align 4
  %14830 = icmp eq i32 %14829, 0
  br i1 %14830, label %14831, label %14877

14831:                                            ; preds = %14828
  %14832 = load i32, ptr %1905, align 4
  %14833 = icmp eq i32 %14832, 0
  br i1 %14833, label %14834, label %14843

14834:                                            ; preds = %14831
  %14835 = load i32, ptr %1901, align 4
  store i32 %14835, ptr %1845, align 4
  store i32 0, ptr %1846, align 4
  store i32 0, ptr %1847, align 4
  %14836 = load i32, ptr %1845, align 4
  %14837 = shl i32 %14836, 31
  %14838 = load i32, ptr %1846, align 4
  %14839 = shl i32 %14838, 23
  %14840 = add i32 %14837, %14839
  %14841 = load i32, ptr %1847, align 4
  %14842 = add i32 %14840, %14841
  store i32 %14842, ptr %1896, align 4
  br label %float32_mul.exit6

14843:                                            ; preds = %14831
  %14844 = load i32, ptr %1905, align 4
  store i32 %14844, ptr %1850, align 4
  store ptr %1902, ptr %1851, align 8
  store ptr %1905, ptr %1852, align 8
  %14845 = load i32, ptr %1850, align 4
  store i32 %14845, ptr %1848, align 4
  store i32 0, ptr %1849, align 4
  %14846 = load i32, ptr %1848, align 4
  %14847 = icmp ult i32 %14846, 65536
  br i1 %14847, label %14848, label %14853

14848:                                            ; preds = %14843
  %14849 = load i32, ptr %1849, align 4
  %14850 = add nsw i32 %14849, 16
  store i32 %14850, ptr %1849, align 4
  %14851 = load i32, ptr %1848, align 4
  %14852 = shl i32 %14851, 16
  store i32 %14852, ptr %1848, align 4
  br label %14853

14853:                                            ; preds = %14848, %14843
  %14854 = load i32, ptr %1848, align 4
  %14855 = icmp ult i32 %14854, 16777216
  br i1 %14855, label %14856, label %countLeadingZeros32.exit10

14856:                                            ; preds = %14853
  %14857 = load i32, ptr %1849, align 4
  %14858 = add nsw i32 %14857, 8
  store i32 %14858, ptr %1849, align 4
  %14859 = load i32, ptr %1848, align 4
  %14860 = shl i32 %14859, 8
  store i32 %14860, ptr %1848, align 4
  br label %countLeadingZeros32.exit10

countLeadingZeros32.exit10:                       ; preds = %14853, %14856
  %14861 = load i32, ptr %1848, align 4
  %14862 = lshr i32 %14861, 24
  %14863 = zext i32 %14862 to i64
  %14864 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %14863
  %14865 = load i32, ptr %14864, align 4
  %14866 = load i32, ptr %1849, align 4
  %14867 = add nsw i32 %14866, %14865
  store i32 %14867, ptr %1849, align 4
  %14868 = load i32, ptr %1849, align 4
  %14869 = sub nsw i32 %14868, 8
  store i32 %14869, ptr %1853, align 4
  %14870 = load i32, ptr %1850, align 4
  %14871 = load i32, ptr %1853, align 4
  %14872 = shl i32 %14870, %14871
  %14873 = load ptr, ptr %1852, align 8
  store i32 %14872, ptr %14873, align 4
  %14874 = load i32, ptr %1853, align 4
  %14875 = sub nsw i32 1, %14874
  %14876 = load ptr, ptr %1851, align 8
  store i32 %14875, ptr %14876, align 4
  br label %14877

14877:                                            ; preds = %countLeadingZeros32.exit10, %14828
  %14878 = load i32, ptr %1903, align 4
  %14879 = icmp eq i32 %14878, 0
  br i1 %14879, label %14880, label %14926

14880:                                            ; preds = %14877
  %14881 = load i32, ptr %1906, align 4
  %14882 = icmp eq i32 %14881, 0
  br i1 %14882, label %14883, label %14892

14883:                                            ; preds = %14880
  %14884 = load i32, ptr %1901, align 4
  store i32 %14884, ptr %1854, align 4
  store i32 0, ptr %1855, align 4
  store i32 0, ptr %1856, align 4
  %14885 = load i32, ptr %1854, align 4
  %14886 = shl i32 %14885, 31
  %14887 = load i32, ptr %1855, align 4
  %14888 = shl i32 %14887, 23
  %14889 = add i32 %14886, %14888
  %14890 = load i32, ptr %1856, align 4
  %14891 = add i32 %14889, %14890
  store i32 %14891, ptr %1896, align 4
  br label %float32_mul.exit6

14892:                                            ; preds = %14880
  %14893 = load i32, ptr %1906, align 4
  store i32 %14893, ptr %1859, align 4
  store ptr %1903, ptr %1860, align 8
  store ptr %1906, ptr %1861, align 8
  %14894 = load i32, ptr %1859, align 4
  store i32 %14894, ptr %1857, align 4
  store i32 0, ptr %1858, align 4
  %14895 = load i32, ptr %1857, align 4
  %14896 = icmp ult i32 %14895, 65536
  br i1 %14896, label %14897, label %14902

14897:                                            ; preds = %14892
  %14898 = load i32, ptr %1858, align 4
  %14899 = add nsw i32 %14898, 16
  store i32 %14899, ptr %1858, align 4
  %14900 = load i32, ptr %1857, align 4
  %14901 = shl i32 %14900, 16
  store i32 %14901, ptr %1857, align 4
  br label %14902

14902:                                            ; preds = %14897, %14892
  %14903 = load i32, ptr %1857, align 4
  %14904 = icmp ult i32 %14903, 16777216
  br i1 %14904, label %14905, label %countLeadingZeros32.exit9

14905:                                            ; preds = %14902
  %14906 = load i32, ptr %1858, align 4
  %14907 = add nsw i32 %14906, 8
  store i32 %14907, ptr %1858, align 4
  %14908 = load i32, ptr %1857, align 4
  %14909 = shl i32 %14908, 8
  store i32 %14909, ptr %1857, align 4
  br label %countLeadingZeros32.exit9

countLeadingZeros32.exit9:                        ; preds = %14902, %14905
  %14910 = load i32, ptr %1857, align 4
  %14911 = lshr i32 %14910, 24
  %14912 = zext i32 %14911 to i64
  %14913 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %14912
  %14914 = load i32, ptr %14913, align 4
  %14915 = load i32, ptr %1858, align 4
  %14916 = add nsw i32 %14915, %14914
  store i32 %14916, ptr %1858, align 4
  %14917 = load i32, ptr %1858, align 4
  %14918 = sub nsw i32 %14917, 8
  store i32 %14918, ptr %1862, align 4
  %14919 = load i32, ptr %1859, align 4
  %14920 = load i32, ptr %1862, align 4
  %14921 = shl i32 %14919, %14920
  %14922 = load ptr, ptr %1861, align 8
  store i32 %14921, ptr %14922, align 4
  %14923 = load i32, ptr %1862, align 4
  %14924 = sub nsw i32 1, %14923
  %14925 = load ptr, ptr %1860, align 8
  store i32 %14924, ptr %14925, align 4
  br label %14926

14926:                                            ; preds = %countLeadingZeros32.exit9, %14877
  %14927 = load i32, ptr %1902, align 4
  %14928 = load i32, ptr %1903, align 4
  %14929 = add nsw i32 %14927, %14928
  %14930 = sub nsw i32 %14929, 127
  store i32 %14930, ptr %1904, align 4
  %14931 = load i32, ptr %1905, align 4
  %14932 = or i32 %14931, 8388608
  %14933 = shl i32 %14932, 7
  store i32 %14933, ptr %1905, align 4
  %14934 = load i32, ptr %1906, align 4
  %14935 = or i32 %14934, 8388608
  %14936 = shl i32 %14935, 8
  store i32 %14936, ptr %1906, align 4
  %14937 = load i32, ptr %1905, align 4
  %14938 = load i32, ptr %1906, align 4
  store i32 %14937, ptr %1863, align 4
  store i32 %14938, ptr %1864, align 4
  store ptr %1907, ptr %1865, align 8
  store ptr %1908, ptr %1866, align 8
  %14939 = load i32, ptr %1863, align 4
  %14940 = trunc i32 %14939 to i16
  store i16 %14940, ptr %1868, align 2
  %14941 = load i32, ptr %1863, align 4
  %14942 = lshr i32 %14941, 16
  %14943 = trunc i32 %14942 to i16
  store i16 %14943, ptr %1867, align 2
  %14944 = load i32, ptr %1864, align 4
  %14945 = trunc i32 %14944 to i16
  store i16 %14945, ptr %1870, align 2
  %14946 = load i32, ptr %1864, align 4
  %14947 = lshr i32 %14946, 16
  %14948 = trunc i32 %14947 to i16
  store i16 %14948, ptr %1869, align 2
  %14949 = load i16, ptr %1868, align 2
  %14950 = zext i16 %14949 to i32
  %14951 = load i16, ptr %1870, align 2
  %14952 = zext i16 %14951 to i32
  %14953 = mul i32 %14950, %14952
  store i32 %14953, ptr %1874, align 4
  %14954 = load i16, ptr %1868, align 2
  %14955 = zext i16 %14954 to i32
  %14956 = load i16, ptr %1869, align 2
  %14957 = zext i16 %14956 to i32
  %14958 = mul i32 %14955, %14957
  store i32 %14958, ptr %1872, align 4
  %14959 = load i16, ptr %1867, align 2
  %14960 = zext i16 %14959 to i32
  %14961 = load i16, ptr %1870, align 2
  %14962 = zext i16 %14961 to i32
  %14963 = mul i32 %14960, %14962
  store i32 %14963, ptr %1873, align 4
  %14964 = load i16, ptr %1867, align 2
  %14965 = zext i16 %14964 to i32
  %14966 = load i16, ptr %1869, align 2
  %14967 = zext i16 %14966 to i32
  %14968 = mul i32 %14965, %14967
  store i32 %14968, ptr %1871, align 4
  %14969 = load i32, ptr %1873, align 4
  %14970 = load i32, ptr %1872, align 4
  %14971 = add i32 %14970, %14969
  store i32 %14971, ptr %1872, align 4
  %14972 = load i32, ptr %1872, align 4
  %14973 = load i32, ptr %1873, align 4
  %14974 = icmp ult i32 %14972, %14973
  %14975 = zext i1 %14974 to i32
  %14976 = shl i32 %14975, 16
  %14977 = load i32, ptr %1872, align 4
  %14978 = lshr i32 %14977, 16
  %14979 = add i32 %14976, %14978
  %14980 = load i32, ptr %1871, align 4
  %14981 = add i32 %14980, %14979
  store i32 %14981, ptr %1871, align 4
  %14982 = load i32, ptr %1872, align 4
  %14983 = shl i32 %14982, 16
  store i32 %14983, ptr %1872, align 4
  %14984 = load i32, ptr %1872, align 4
  %14985 = load i32, ptr %1874, align 4
  %14986 = add i32 %14985, %14984
  store i32 %14986, ptr %1874, align 4
  %14987 = load i32, ptr %1874, align 4
  %14988 = load i32, ptr %1872, align 4
  %14989 = icmp ult i32 %14987, %14988
  %14990 = zext i1 %14989 to i32
  %14991 = load i32, ptr %1871, align 4
  %14992 = add i32 %14991, %14990
  store i32 %14992, ptr %1871, align 4
  %14993 = load i32, ptr %1874, align 4
  %14994 = load ptr, ptr %1866, align 8
  store i32 %14993, ptr %14994, align 4
  %14995 = load i32, ptr %1871, align 4
  %14996 = load ptr, ptr %1865, align 8
  store i32 %14995, ptr %14996, align 4
  %14997 = load i32, ptr %1908, align 4
  %14998 = icmp ne i32 %14997, 0
  %14999 = zext i1 %14998 to i32
  %15000 = load i32, ptr %1907, align 4
  %15001 = or i32 %15000, %14999
  store i32 %15001, ptr %1907, align 4
  %15002 = load i32, ptr %1907, align 4
  %15003 = shl i32 %15002, 1
  %15004 = icmp sle i32 0, %15003
  br i1 %15004, label %15005, label %15010

15005:                                            ; preds = %14926
  %15006 = load i32, ptr %1907, align 4
  %15007 = shl i32 %15006, 1
  store i32 %15007, ptr %1907, align 4
  %15008 = load i32, ptr %1904, align 4
  %15009 = add nsw i32 %15008, -1
  store i32 %15009, ptr %1904, align 4
  br label %15010

15010:                                            ; preds = %15005, %14926
  %15011 = load i32, ptr %1901, align 4
  %15012 = load i32, ptr %1904, align 4
  %15013 = load i32, ptr %1907, align 4
  store i32 %15011, ptr %1888, align 4
  store i32 %15012, ptr %1889, align 4
  store i32 %15013, ptr %1890, align 4
  %15014 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %15014, ptr %1891, align 4
  %15015 = load i32, ptr %1891, align 4
  %15016 = icmp eq i32 %15015, 0
  %15017 = zext i1 %15016 to i32
  store i32 %15017, ptr %1892, align 4
  store i32 64, ptr %1893, align 4
  %15018 = load i32, ptr %1892, align 4
  %15019 = icmp ne i32 %15018, 0
  br i1 %15019, label %15039, label %15020

15020:                                            ; preds = %15010
  %15021 = load i32, ptr %1891, align 4
  %15022 = icmp eq i32 %15021, 1
  br i1 %15022, label %15023, label %15024

15023:                                            ; preds = %15020
  store i32 0, ptr %1893, align 4
  br label %15038

15024:                                            ; preds = %15020
  store i32 127, ptr %1893, align 4
  %15025 = load i32, ptr %1888, align 4
  %15026 = icmp ne i32 %15025, 0
  br i1 %15026, label %15027, label %15032

15027:                                            ; preds = %15024
  %15028 = load i32, ptr %1891, align 4
  %15029 = icmp eq i32 %15028, 3
  br i1 %15029, label %15030, label %15031

15030:                                            ; preds = %15027
  store i32 0, ptr %1893, align 4
  br label %15031

15031:                                            ; preds = %15030, %15027
  br label %15037

15032:                                            ; preds = %15024
  %15033 = load i32, ptr %1891, align 4
  %15034 = icmp eq i32 %15033, 2
  br i1 %15034, label %15035, label %15036

15035:                                            ; preds = %15032
  store i32 0, ptr %1893, align 4
  br label %15036

15036:                                            ; preds = %15035, %15032
  br label %15037

15037:                                            ; preds = %15036, %15031
  br label %15038

15038:                                            ; preds = %15037, %15023
  br label %15039

15039:                                            ; preds = %15038, %15010
  %15040 = load i32, ptr %1890, align 4
  %15041 = and i32 %15040, 127
  store i32 %15041, ptr %1894, align 4
  %15042 = load i32, ptr %1889, align 4
  %15043 = trunc i32 %15042 to i16
  %15044 = zext i16 %15043 to i32
  %15045 = icmp sle i32 253, %15044
  br i1 %15045, label %15046, label %15132

15046:                                            ; preds = %15039
  %15047 = load i32, ptr %1889, align 4
  %15048 = icmp slt i32 253, %15047
  br i1 %15048, label %15057, label %15049

15049:                                            ; preds = %15046
  %15050 = load i32, ptr %1889, align 4
  %15051 = icmp eq i32 %15050, 253
  br i1 %15051, label %15052, label %15073

15052:                                            ; preds = %15049
  %15053 = load i32, ptr %1890, align 4
  %15054 = load i32, ptr %1893, align 4
  %15055 = add i32 %15053, %15054
  %15056 = icmp slt i32 %15055, 0
  br i1 %15056, label %15057, label %15073

15057:                                            ; preds = %15052, %15046
  store i32 5, ptr %1875, align 4
  %15058 = load i32, ptr %1875, align 4
  %15059 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15060 = or i32 %15059, %15058
  store i32 %15060, ptr @movlite_inline_float_exception_flags, align 4
  %15061 = load i32, ptr %1888, align 4
  store i32 %15061, ptr %1876, align 4
  store i32 255, ptr %1877, align 4
  store i32 0, ptr %1878, align 4
  %15062 = load i32, ptr %1876, align 4
  %15063 = shl i32 %15062, 31
  %15064 = load i32, ptr %1877, align 4
  %15065 = shl i32 %15064, 23
  %15066 = add i32 %15063, %15065
  %15067 = load i32, ptr %1878, align 4
  %15068 = add i32 %15066, %15067
  %15069 = load i32, ptr %1893, align 4
  %15070 = icmp eq i32 %15069, 0
  %15071 = zext i1 %15070 to i32
  %15072 = sub i32 %15068, %15071
  store i32 %15072, ptr %1887, align 4
  br label %roundAndPackFloat32.exit7

15073:                                            ; preds = %15052, %15049
  %15074 = load i32, ptr %1889, align 4
  %15075 = icmp slt i32 %15074, 0
  br i1 %15075, label %15076, label %15131

15076:                                            ; preds = %15073
  %15077 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %15078 = icmp eq i32 %15077, 1
  br i1 %15078, label %15087, label %15079

15079:                                            ; preds = %15076
  %15080 = load i32, ptr %1889, align 4
  %15081 = icmp slt i32 %15080, -1
  br i1 %15081, label %15087, label %15082

15082:                                            ; preds = %15079
  %15083 = load i32, ptr %1890, align 4
  %15084 = load i32, ptr %1893, align 4
  %15085 = add i32 %15083, %15084
  %15086 = icmp ult i32 %15085, -2147483648
  br label %15087

15087:                                            ; preds = %15082, %15079, %15076
  %15088 = phi i1 [ true, %15079 ], [ true, %15076 ], [ %15086, %15082 ]
  %15089 = zext i1 %15088 to i32
  store i32 %15089, ptr %1895, align 4
  %15090 = load i32, ptr %1890, align 4
  %15091 = load i32, ptr %1889, align 4
  %15092 = sub nsw i32 0, %15091
  store i32 %15090, ptr %1879, align 4
  store i32 %15092, ptr %1880, align 4
  store ptr %1890, ptr %1881, align 8
  %15093 = load i32, ptr %1880, align 4
  %15094 = icmp eq i32 %15093, 0
  br i1 %15094, label %15095, label %15097

15095:                                            ; preds = %15087
  %15096 = load i32, ptr %1879, align 4
  store i32 %15096, ptr %1882, align 4
  br label %shift32RightJamming.exit8

15097:                                            ; preds = %15087
  %15098 = load i32, ptr %1880, align 4
  %15099 = icmp slt i32 %15098, 32
  br i1 %15099, label %15100, label %15112

15100:                                            ; preds = %15097
  %15101 = load i32, ptr %1879, align 4
  %15102 = load i32, ptr %1880, align 4
  %15103 = lshr i32 %15101, %15102
  %15104 = load i32, ptr %1879, align 4
  %15105 = load i32, ptr %1880, align 4
  %15106 = sub nsw i32 0, %15105
  %15107 = and i32 %15106, 31
  %15108 = shl i32 %15104, %15107
  %15109 = icmp ne i32 %15108, 0
  %15110 = zext i1 %15109 to i32
  %15111 = or i32 %15103, %15110
  store i32 %15111, ptr %1882, align 4
  br label %15116

15112:                                            ; preds = %15097
  %15113 = load i32, ptr %1879, align 4
  %15114 = icmp ne i32 %15113, 0
  %15115 = zext i1 %15114 to i32
  store i32 %15115, ptr %1882, align 4
  br label %15116

15116:                                            ; preds = %15112, %15100
  br label %shift32RightJamming.exit8

shift32RightJamming.exit8:                        ; preds = %15095, %15116
  %15117 = load i32, ptr %1882, align 4
  %15118 = load ptr, ptr %1881, align 8
  store i32 %15117, ptr %15118, align 4
  store i32 0, ptr %1889, align 4
  %15119 = load i32, ptr %1890, align 4
  %15120 = and i32 %15119, 127
  store i32 %15120, ptr %1894, align 4
  %15121 = load i32, ptr %1895, align 4
  %15122 = icmp ne i32 %15121, 0
  br i1 %15122, label %15123, label %15130

15123:                                            ; preds = %shift32RightJamming.exit8
  %15124 = load i32, ptr %1894, align 4
  %15125 = icmp ne i32 %15124, 0
  br i1 %15125, label %15126, label %15130

15126:                                            ; preds = %15123
  store i32 2, ptr %1883, align 4
  %15127 = load i32, ptr %1883, align 4
  %15128 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15129 = or i32 %15128, %15127
  store i32 %15129, ptr @movlite_inline_float_exception_flags, align 4
  br label %15130

15130:                                            ; preds = %15126, %15123, %shift32RightJamming.exit8
  br label %15131

15131:                                            ; preds = %15130, %15073
  br label %15132

15132:                                            ; preds = %15131, %15039
  %15133 = load i32, ptr %1894, align 4
  %15134 = icmp ne i32 %15133, 0
  br i1 %15134, label %15135, label %15138

15135:                                            ; preds = %15132
  %15136 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15137 = or i32 %15136, 1
  store i32 %15137, ptr @movlite_inline_float_exception_flags, align 4
  br label %15138

15138:                                            ; preds = %15135, %15132
  %15139 = load i32, ptr %1890, align 4
  %15140 = load i32, ptr %1893, align 4
  %15141 = add i32 %15139, %15140
  %15142 = lshr i32 %15141, 7
  store i32 %15142, ptr %1890, align 4
  %15143 = load i32, ptr %1894, align 4
  %15144 = xor i32 %15143, 64
  %15145 = icmp eq i32 %15144, 0
  %15146 = zext i1 %15145 to i32
  %15147 = load i32, ptr %1892, align 4
  %15148 = and i32 %15146, %15147
  %15149 = xor i32 %15148, -1
  %15150 = load i32, ptr %1890, align 4
  %15151 = and i32 %15150, %15149
  store i32 %15151, ptr %1890, align 4
  %15152 = load i32, ptr %1890, align 4
  %15153 = icmp eq i32 %15152, 0
  br i1 %15153, label %15154, label %15155

15154:                                            ; preds = %15138
  store i32 0, ptr %1889, align 4
  br label %15155

15155:                                            ; preds = %15154, %15138
  %15156 = load i32, ptr %1888, align 4
  %15157 = load i32, ptr %1889, align 4
  %15158 = load i32, ptr %1890, align 4
  store i32 %15156, ptr %1884, align 4
  store i32 %15157, ptr %1885, align 4
  store i32 %15158, ptr %1886, align 4
  %15159 = load i32, ptr %1884, align 4
  %15160 = shl i32 %15159, 31
  %15161 = load i32, ptr %1885, align 4
  %15162 = shl i32 %15161, 23
  %15163 = add i32 %15160, %15162
  %15164 = load i32, ptr %1886, align 4
  %15165 = add i32 %15163, %15164
  store i32 %15165, ptr %1887, align 4
  br label %roundAndPackFloat32.exit7

roundAndPackFloat32.exit7:                        ; preds = %15057, %15155
  %15166 = load i32, ptr %1887, align 4
  store i32 %15166, ptr %1896, align 4
  br label %float32_mul.exit6

float32_mul.exit6:                                ; preds = %propagateFloat32NaN.exit14, %14685, %14689, %propagateFloat32NaN.exit11, %14815, %14819, %14834, %14883, %roundAndPackFloat32.exit7
  %15167 = load i32, ptr %1896, align 4
  %15168 = bitcast i32 %15167 to float
  store float %15168, ptr %2026, align 4
  %15169 = load float, ptr %2025, align 4
  %15170 = load float, ptr %2025, align 4
  %15171 = bitcast float %15169 to i32
  %15172 = bitcast float %15170 to i32
  store i32 %15171, ptr %1999, align 4
  store i32 %15172, ptr %2000, align 4
  %15173 = load i32, ptr %1999, align 4
  store i32 %15173, ptr %1909, align 4
  %15174 = load i32, ptr %1909, align 4
  %15175 = and i32 %15174, 8388607
  store i32 %15175, ptr %2007, align 4
  %15176 = load i32, ptr %1999, align 4
  store i32 %15176, ptr %1910, align 4
  %15177 = load i32, ptr %1910, align 4
  %15178 = lshr i32 %15177, 23
  %15179 = and i32 %15178, 255
  store i32 %15179, ptr %2004, align 4
  %15180 = load i32, ptr %1999, align 4
  store i32 %15180, ptr %1911, align 4
  %15181 = load i32, ptr %1911, align 4
  %15182 = lshr i32 %15181, 31
  store i32 %15182, ptr %2001, align 4
  %15183 = load i32, ptr %2000, align 4
  store i32 %15183, ptr %1912, align 4
  %15184 = load i32, ptr %1912, align 4
  %15185 = and i32 %15184, 8388607
  store i32 %15185, ptr %2008, align 4
  %15186 = load i32, ptr %2000, align 4
  store i32 %15186, ptr %1913, align 4
  %15187 = load i32, ptr %1913, align 4
  %15188 = lshr i32 %15187, 23
  %15189 = and i32 %15188, 255
  store i32 %15189, ptr %2005, align 4
  %15190 = load i32, ptr %2000, align 4
  store i32 %15190, ptr %1914, align 4
  %15191 = load i32, ptr %1914, align 4
  %15192 = lshr i32 %15191, 31
  store i32 %15192, ptr %2002, align 4
  %15193 = load i32, ptr %2001, align 4
  %15194 = load i32, ptr %2002, align 4
  %15195 = xor i32 %15193, %15194
  store i32 %15195, ptr %2003, align 4
  %15196 = load i32, ptr %2004, align 4
  %15197 = icmp eq i32 %15196, 255
  br i1 %15197, label %15198, label %15331

15198:                                            ; preds = %float32_mul.exit6
  %15199 = load i32, ptr %2007, align 4
  %15200 = icmp ne i32 %15199, 0
  br i1 %15200, label %15207, label %15201

15201:                                            ; preds = %15198
  %15202 = load i32, ptr %2005, align 4
  %15203 = icmp eq i32 %15202, 255
  br i1 %15203, label %15204, label %15313

15204:                                            ; preds = %15201
  %15205 = load i32, ptr %2008, align 4
  %15206 = icmp ne i32 %15205, 0
  br i1 %15206, label %15207, label %15313

15207:                                            ; preds = %15204, %15198
  %15208 = load i32, ptr %1999, align 4
  %15209 = load i32, ptr %2000, align 4
  store i32 %15208, ptr %1921, align 4
  store i32 %15209, ptr %1922, align 4
  %15210 = load i32, ptr %1921, align 4
  store i32 %15210, ptr %1915, align 4
  %15211 = load i32, ptr %1915, align 4
  %15212 = shl i32 %15211, 1
  %15213 = icmp ult i32 -16777216, %15212
  %15214 = zext i1 %15213 to i32
  store i32 %15214, ptr %1923, align 4
  %15215 = load i32, ptr %1921, align 4
  store i32 %15215, ptr %1916, align 4
  %15216 = load i32, ptr %1916, align 4
  %15217 = lshr i32 %15216, 22
  %15218 = and i32 %15217, 511
  %15219 = icmp eq i32 %15218, 510
  br i1 %15219, label %15220, label %float32_is_signaling_nan.exit5

15220:                                            ; preds = %15207
  %15221 = load i32, ptr %1916, align 4
  %15222 = and i32 %15221, 4194303
  %15223 = icmp ne i32 %15222, 0
  br label %float32_is_signaling_nan.exit5

float32_is_signaling_nan.exit5:                   ; preds = %15207, %15220
  %15224 = phi i1 [ false, %15207 ], [ %15223, %15220 ]
  %15225 = zext i1 %15224 to i32
  store i32 %15225, ptr %1924, align 4
  %15226 = load i32, ptr %1922, align 4
  store i32 %15226, ptr %1917, align 4
  %15227 = load i32, ptr %1917, align 4
  %15228 = shl i32 %15227, 1
  %15229 = icmp ult i32 -16777216, %15228
  %15230 = zext i1 %15229 to i32
  store i32 %15230, ptr %1925, align 4
  %15231 = load i32, ptr %1922, align 4
  store i32 %15231, ptr %1918, align 4
  %15232 = load i32, ptr %1918, align 4
  %15233 = lshr i32 %15232, 22
  %15234 = and i32 %15233, 511
  %15235 = icmp eq i32 %15234, 510
  br i1 %15235, label %15236, label %float32_is_signaling_nan.exit4

15236:                                            ; preds = %float32_is_signaling_nan.exit5
  %15237 = load i32, ptr %1918, align 4
  %15238 = and i32 %15237, 4194303
  %15239 = icmp ne i32 %15238, 0
  br label %float32_is_signaling_nan.exit4

float32_is_signaling_nan.exit4:                   ; preds = %float32_is_signaling_nan.exit5, %15236
  %15240 = phi i1 [ false, %float32_is_signaling_nan.exit5 ], [ %15239, %15236 ]
  %15241 = zext i1 %15240 to i32
  store i32 %15241, ptr %1926, align 4
  %15242 = load i32, ptr %1921, align 4
  %15243 = or i32 %15242, 4194304
  store i32 %15243, ptr %1921, align 4
  %15244 = load i32, ptr %1922, align 4
  %15245 = or i32 %15244, 4194304
  store i32 %15245, ptr %1922, align 4
  %15246 = load i32, ptr %1924, align 4
  %15247 = load i32, ptr %1926, align 4
  %15248 = or i32 %15246, %15247
  %15249 = icmp ne i32 %15248, 0
  br i1 %15249, label %15250, label %15254

15250:                                            ; preds = %float32_is_signaling_nan.exit4
  store i32 16, ptr %1919, align 4
  %15251 = load i32, ptr %1919, align 4
  %15252 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15253 = or i32 %15252, %15251
  store i32 %15253, ptr @movlite_inline_float_exception_flags, align 4
  br label %15254

15254:                                            ; preds = %15250, %float32_is_signaling_nan.exit4
  %15255 = load i32, ptr %1924, align 4
  %15256 = icmp ne i32 %15255, 0
  br i1 %15256, label %15257, label %15270

15257:                                            ; preds = %15254
  %15258 = load i32, ptr %1926, align 4
  %15259 = icmp ne i32 %15258, 0
  br i1 %15259, label %15260, label %15261

15260:                                            ; preds = %15257
  br label %15284

15261:                                            ; preds = %15257
  %15262 = load i32, ptr %1925, align 4
  %15263 = icmp ne i32 %15262, 0
  br i1 %15263, label %15264, label %15266

15264:                                            ; preds = %15261
  %15265 = load i32, ptr %1922, align 4
  br label %15268

15266:                                            ; preds = %15261
  %15267 = load i32, ptr %1921, align 4
  br label %15268

15268:                                            ; preds = %15266, %15264
  %15269 = phi i32 [ %15265, %15264 ], [ %15267, %15266 ]
  store i32 %15269, ptr %1920, align 4
  br label %propagateFloat32NaN.exit3

15270:                                            ; preds = %15254
  %15271 = load i32, ptr %1923, align 4
  %15272 = icmp ne i32 %15271, 0
  br i1 %15272, label %15273, label %15310

15273:                                            ; preds = %15270
  %15274 = load i32, ptr %1926, align 4
  %15275 = load i32, ptr %1925, align 4
  %15276 = icmp ne i32 %15275, 0
  %15277 = xor i1 %15276, true
  %15278 = zext i1 %15277 to i32
  %15279 = or i32 %15274, %15278
  %15280 = icmp ne i32 %15279, 0
  br i1 %15280, label %15281, label %15283

15281:                                            ; preds = %15273
  %15282 = load i32, ptr %1921, align 4
  store i32 %15282, ptr %1920, align 4
  br label %propagateFloat32NaN.exit3

15283:                                            ; preds = %15273
  br label %15284

15284:                                            ; preds = %15283, %15260
  %15285 = load i32, ptr %1921, align 4
  %15286 = shl i32 %15285, 1
  %15287 = load i32, ptr %1922, align 4
  %15288 = shl i32 %15287, 1
  %15289 = icmp ult i32 %15286, %15288
  br i1 %15289, label %15290, label %15292

15290:                                            ; preds = %15284
  %15291 = load i32, ptr %1922, align 4
  store i32 %15291, ptr %1920, align 4
  br label %propagateFloat32NaN.exit3

15292:                                            ; preds = %15284
  %15293 = load i32, ptr %1922, align 4
  %15294 = shl i32 %15293, 1
  %15295 = load i32, ptr %1921, align 4
  %15296 = shl i32 %15295, 1
  %15297 = icmp ult i32 %15294, %15296
  br i1 %15297, label %15298, label %15300

15298:                                            ; preds = %15292
  %15299 = load i32, ptr %1921, align 4
  store i32 %15299, ptr %1920, align 4
  br label %propagateFloat32NaN.exit3

15300:                                            ; preds = %15292
  %15301 = load i32, ptr %1921, align 4
  %15302 = load i32, ptr %1922, align 4
  %15303 = icmp ult i32 %15301, %15302
  br i1 %15303, label %15304, label %15306

15304:                                            ; preds = %15300
  %15305 = load i32, ptr %1921, align 4
  br label %15308

15306:                                            ; preds = %15300
  %15307 = load i32, ptr %1922, align 4
  br label %15308

15308:                                            ; preds = %15306, %15304
  %15309 = phi i32 [ %15305, %15304 ], [ %15307, %15306 ]
  store i32 %15309, ptr %1920, align 4
  br label %propagateFloat32NaN.exit3

15310:                                            ; preds = %15270
  %15311 = load i32, ptr %1922, align 4
  store i32 %15311, ptr %1920, align 4
  br label %propagateFloat32NaN.exit3

propagateFloat32NaN.exit3:                        ; preds = %15268, %15281, %15290, %15298, %15308, %15310
  %15312 = load i32, ptr %1920, align 4
  store i32 %15312, ptr %1998, align 4
  br label %float32_mul.exit

15313:                                            ; preds = %15204, %15201
  %15314 = load i32, ptr %2005, align 4
  %15315 = load i32, ptr %2008, align 4
  %15316 = or i32 %15314, %15315
  %15317 = icmp eq i32 %15316, 0
  br i1 %15317, label %15318, label %15322

15318:                                            ; preds = %15313
  store i32 16, ptr %1927, align 4
  %15319 = load i32, ptr %1927, align 4
  %15320 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15321 = or i32 %15320, %15319
  store i32 %15321, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1998, align 4
  br label %float32_mul.exit

15322:                                            ; preds = %15313
  %15323 = load i32, ptr %2003, align 4
  store i32 %15323, ptr %1928, align 4
  store i32 255, ptr %1929, align 4
  store i32 0, ptr %1930, align 4
  %15324 = load i32, ptr %1928, align 4
  %15325 = shl i32 %15324, 31
  %15326 = load i32, ptr %1929, align 4
  %15327 = shl i32 %15326, 23
  %15328 = add i32 %15325, %15327
  %15329 = load i32, ptr %1930, align 4
  %15330 = add i32 %15328, %15329
  store i32 %15330, ptr %1998, align 4
  br label %float32_mul.exit

15331:                                            ; preds = %float32_mul.exit6
  %15332 = load i32, ptr %2005, align 4
  %15333 = icmp eq i32 %15332, 255
  br i1 %15333, label %15334, label %15461

15334:                                            ; preds = %15331
  %15335 = load i32, ptr %2008, align 4
  %15336 = icmp ne i32 %15335, 0
  br i1 %15336, label %15337, label %15443

15337:                                            ; preds = %15334
  %15338 = load i32, ptr %1999, align 4
  %15339 = load i32, ptr %2000, align 4
  store i32 %15338, ptr %1937, align 4
  store i32 %15339, ptr %1938, align 4
  %15340 = load i32, ptr %1937, align 4
  store i32 %15340, ptr %1931, align 4
  %15341 = load i32, ptr %1931, align 4
  %15342 = shl i32 %15341, 1
  %15343 = icmp ult i32 -16777216, %15342
  %15344 = zext i1 %15343 to i32
  store i32 %15344, ptr %1939, align 4
  %15345 = load i32, ptr %1937, align 4
  store i32 %15345, ptr %1932, align 4
  %15346 = load i32, ptr %1932, align 4
  %15347 = lshr i32 %15346, 22
  %15348 = and i32 %15347, 511
  %15349 = icmp eq i32 %15348, 510
  br i1 %15349, label %15350, label %float32_is_signaling_nan.exit2

15350:                                            ; preds = %15337
  %15351 = load i32, ptr %1932, align 4
  %15352 = and i32 %15351, 4194303
  %15353 = icmp ne i32 %15352, 0
  br label %float32_is_signaling_nan.exit2

float32_is_signaling_nan.exit2:                   ; preds = %15337, %15350
  %15354 = phi i1 [ false, %15337 ], [ %15353, %15350 ]
  %15355 = zext i1 %15354 to i32
  store i32 %15355, ptr %1940, align 4
  %15356 = load i32, ptr %1938, align 4
  store i32 %15356, ptr %1933, align 4
  %15357 = load i32, ptr %1933, align 4
  %15358 = shl i32 %15357, 1
  %15359 = icmp ult i32 -16777216, %15358
  %15360 = zext i1 %15359 to i32
  store i32 %15360, ptr %1941, align 4
  %15361 = load i32, ptr %1938, align 4
  store i32 %15361, ptr %1934, align 4
  %15362 = load i32, ptr %1934, align 4
  %15363 = lshr i32 %15362, 22
  %15364 = and i32 %15363, 511
  %15365 = icmp eq i32 %15364, 510
  br i1 %15365, label %15366, label %float32_is_signaling_nan.exit

15366:                                            ; preds = %float32_is_signaling_nan.exit2
  %15367 = load i32, ptr %1934, align 4
  %15368 = and i32 %15367, 4194303
  %15369 = icmp ne i32 %15368, 0
  br label %float32_is_signaling_nan.exit

float32_is_signaling_nan.exit:                    ; preds = %float32_is_signaling_nan.exit2, %15366
  %15370 = phi i1 [ false, %float32_is_signaling_nan.exit2 ], [ %15369, %15366 ]
  %15371 = zext i1 %15370 to i32
  store i32 %15371, ptr %1942, align 4
  %15372 = load i32, ptr %1937, align 4
  %15373 = or i32 %15372, 4194304
  store i32 %15373, ptr %1937, align 4
  %15374 = load i32, ptr %1938, align 4
  %15375 = or i32 %15374, 4194304
  store i32 %15375, ptr %1938, align 4
  %15376 = load i32, ptr %1940, align 4
  %15377 = load i32, ptr %1942, align 4
  %15378 = or i32 %15376, %15377
  %15379 = icmp ne i32 %15378, 0
  br i1 %15379, label %15380, label %15384

15380:                                            ; preds = %float32_is_signaling_nan.exit
  store i32 16, ptr %1935, align 4
  %15381 = load i32, ptr %1935, align 4
  %15382 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15383 = or i32 %15382, %15381
  store i32 %15383, ptr @movlite_inline_float_exception_flags, align 4
  br label %15384

15384:                                            ; preds = %15380, %float32_is_signaling_nan.exit
  %15385 = load i32, ptr %1940, align 4
  %15386 = icmp ne i32 %15385, 0
  br i1 %15386, label %15387, label %15400

15387:                                            ; preds = %15384
  %15388 = load i32, ptr %1942, align 4
  %15389 = icmp ne i32 %15388, 0
  br i1 %15389, label %15390, label %15391

15390:                                            ; preds = %15387
  br label %15414

15391:                                            ; preds = %15387
  %15392 = load i32, ptr %1941, align 4
  %15393 = icmp ne i32 %15392, 0
  br i1 %15393, label %15394, label %15396

15394:                                            ; preds = %15391
  %15395 = load i32, ptr %1938, align 4
  br label %15398

15396:                                            ; preds = %15391
  %15397 = load i32, ptr %1937, align 4
  br label %15398

15398:                                            ; preds = %15396, %15394
  %15399 = phi i32 [ %15395, %15394 ], [ %15397, %15396 ]
  store i32 %15399, ptr %1936, align 4
  br label %propagateFloat32NaN.exit

15400:                                            ; preds = %15384
  %15401 = load i32, ptr %1939, align 4
  %15402 = icmp ne i32 %15401, 0
  br i1 %15402, label %15403, label %15440

15403:                                            ; preds = %15400
  %15404 = load i32, ptr %1942, align 4
  %15405 = load i32, ptr %1941, align 4
  %15406 = icmp ne i32 %15405, 0
  %15407 = xor i1 %15406, true
  %15408 = zext i1 %15407 to i32
  %15409 = or i32 %15404, %15408
  %15410 = icmp ne i32 %15409, 0
  br i1 %15410, label %15411, label %15413

15411:                                            ; preds = %15403
  %15412 = load i32, ptr %1937, align 4
  store i32 %15412, ptr %1936, align 4
  br label %propagateFloat32NaN.exit

15413:                                            ; preds = %15403
  br label %15414

15414:                                            ; preds = %15413, %15390
  %15415 = load i32, ptr %1937, align 4
  %15416 = shl i32 %15415, 1
  %15417 = load i32, ptr %1938, align 4
  %15418 = shl i32 %15417, 1
  %15419 = icmp ult i32 %15416, %15418
  br i1 %15419, label %15420, label %15422

15420:                                            ; preds = %15414
  %15421 = load i32, ptr %1938, align 4
  store i32 %15421, ptr %1936, align 4
  br label %propagateFloat32NaN.exit

15422:                                            ; preds = %15414
  %15423 = load i32, ptr %1938, align 4
  %15424 = shl i32 %15423, 1
  %15425 = load i32, ptr %1937, align 4
  %15426 = shl i32 %15425, 1
  %15427 = icmp ult i32 %15424, %15426
  br i1 %15427, label %15428, label %15430

15428:                                            ; preds = %15422
  %15429 = load i32, ptr %1937, align 4
  store i32 %15429, ptr %1936, align 4
  br label %propagateFloat32NaN.exit

15430:                                            ; preds = %15422
  %15431 = load i32, ptr %1937, align 4
  %15432 = load i32, ptr %1938, align 4
  %15433 = icmp ult i32 %15431, %15432
  br i1 %15433, label %15434, label %15436

15434:                                            ; preds = %15430
  %15435 = load i32, ptr %1937, align 4
  br label %15438

15436:                                            ; preds = %15430
  %15437 = load i32, ptr %1938, align 4
  br label %15438

15438:                                            ; preds = %15436, %15434
  %15439 = phi i32 [ %15435, %15434 ], [ %15437, %15436 ]
  store i32 %15439, ptr %1936, align 4
  br label %propagateFloat32NaN.exit

15440:                                            ; preds = %15400
  %15441 = load i32, ptr %1938, align 4
  store i32 %15441, ptr %1936, align 4
  br label %propagateFloat32NaN.exit

propagateFloat32NaN.exit:                         ; preds = %15398, %15411, %15420, %15428, %15438, %15440
  %15442 = load i32, ptr %1936, align 4
  store i32 %15442, ptr %1998, align 4
  br label %float32_mul.exit

15443:                                            ; preds = %15334
  %15444 = load i32, ptr %2004, align 4
  %15445 = load i32, ptr %2007, align 4
  %15446 = or i32 %15444, %15445
  %15447 = icmp eq i32 %15446, 0
  br i1 %15447, label %15448, label %15452

15448:                                            ; preds = %15443
  store i32 16, ptr %1943, align 4
  %15449 = load i32, ptr %1943, align 4
  %15450 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15451 = or i32 %15450, %15449
  store i32 %15451, ptr @movlite_inline_float_exception_flags, align 4
  store i32 -4194304, ptr %1998, align 4
  br label %float32_mul.exit

15452:                                            ; preds = %15443
  %15453 = load i32, ptr %2003, align 4
  store i32 %15453, ptr %1944, align 4
  store i32 255, ptr %1945, align 4
  store i32 0, ptr %1946, align 4
  %15454 = load i32, ptr %1944, align 4
  %15455 = shl i32 %15454, 31
  %15456 = load i32, ptr %1945, align 4
  %15457 = shl i32 %15456, 23
  %15458 = add i32 %15455, %15457
  %15459 = load i32, ptr %1946, align 4
  %15460 = add i32 %15458, %15459
  store i32 %15460, ptr %1998, align 4
  br label %float32_mul.exit

15461:                                            ; preds = %15331
  %15462 = load i32, ptr %2004, align 4
  %15463 = icmp eq i32 %15462, 0
  br i1 %15463, label %15464, label %15510

15464:                                            ; preds = %15461
  %15465 = load i32, ptr %2007, align 4
  %15466 = icmp eq i32 %15465, 0
  br i1 %15466, label %15467, label %15476

15467:                                            ; preds = %15464
  %15468 = load i32, ptr %2003, align 4
  store i32 %15468, ptr %1947, align 4
  store i32 0, ptr %1948, align 4
  store i32 0, ptr %1949, align 4
  %15469 = load i32, ptr %1947, align 4
  %15470 = shl i32 %15469, 31
  %15471 = load i32, ptr %1948, align 4
  %15472 = shl i32 %15471, 23
  %15473 = add i32 %15470, %15472
  %15474 = load i32, ptr %1949, align 4
  %15475 = add i32 %15473, %15474
  store i32 %15475, ptr %1998, align 4
  br label %float32_mul.exit

15476:                                            ; preds = %15464
  %15477 = load i32, ptr %2007, align 4
  store i32 %15477, ptr %1952, align 4
  store ptr %2004, ptr %1953, align 8
  store ptr %2007, ptr %1954, align 8
  %15478 = load i32, ptr %1952, align 4
  store i32 %15478, ptr %1950, align 4
  store i32 0, ptr %1951, align 4
  %15479 = load i32, ptr %1950, align 4
  %15480 = icmp ult i32 %15479, 65536
  br i1 %15480, label %15481, label %15486

15481:                                            ; preds = %15476
  %15482 = load i32, ptr %1951, align 4
  %15483 = add nsw i32 %15482, 16
  store i32 %15483, ptr %1951, align 4
  %15484 = load i32, ptr %1950, align 4
  %15485 = shl i32 %15484, 16
  store i32 %15485, ptr %1950, align 4
  br label %15486

15486:                                            ; preds = %15481, %15476
  %15487 = load i32, ptr %1950, align 4
  %15488 = icmp ult i32 %15487, 16777216
  br i1 %15488, label %15489, label %countLeadingZeros32.exit1

15489:                                            ; preds = %15486
  %15490 = load i32, ptr %1951, align 4
  %15491 = add nsw i32 %15490, 8
  store i32 %15491, ptr %1951, align 4
  %15492 = load i32, ptr %1950, align 4
  %15493 = shl i32 %15492, 8
  store i32 %15493, ptr %1950, align 4
  br label %countLeadingZeros32.exit1

countLeadingZeros32.exit1:                        ; preds = %15486, %15489
  %15494 = load i32, ptr %1950, align 4
  %15495 = lshr i32 %15494, 24
  %15496 = zext i32 %15495 to i64
  %15497 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %15496
  %15498 = load i32, ptr %15497, align 4
  %15499 = load i32, ptr %1951, align 4
  %15500 = add nsw i32 %15499, %15498
  store i32 %15500, ptr %1951, align 4
  %15501 = load i32, ptr %1951, align 4
  %15502 = sub nsw i32 %15501, 8
  store i32 %15502, ptr %1955, align 4
  %15503 = load i32, ptr %1952, align 4
  %15504 = load i32, ptr %1955, align 4
  %15505 = shl i32 %15503, %15504
  %15506 = load ptr, ptr %1954, align 8
  store i32 %15505, ptr %15506, align 4
  %15507 = load i32, ptr %1955, align 4
  %15508 = sub nsw i32 1, %15507
  %15509 = load ptr, ptr %1953, align 8
  store i32 %15508, ptr %15509, align 4
  br label %15510

15510:                                            ; preds = %countLeadingZeros32.exit1, %15461
  %15511 = load i32, ptr %2005, align 4
  %15512 = icmp eq i32 %15511, 0
  br i1 %15512, label %15513, label %15559

15513:                                            ; preds = %15510
  %15514 = load i32, ptr %2008, align 4
  %15515 = icmp eq i32 %15514, 0
  br i1 %15515, label %15516, label %15525

15516:                                            ; preds = %15513
  %15517 = load i32, ptr %2003, align 4
  store i32 %15517, ptr %1956, align 4
  store i32 0, ptr %1957, align 4
  store i32 0, ptr %1958, align 4
  %15518 = load i32, ptr %1956, align 4
  %15519 = shl i32 %15518, 31
  %15520 = load i32, ptr %1957, align 4
  %15521 = shl i32 %15520, 23
  %15522 = add i32 %15519, %15521
  %15523 = load i32, ptr %1958, align 4
  %15524 = add i32 %15522, %15523
  store i32 %15524, ptr %1998, align 4
  br label %float32_mul.exit

15525:                                            ; preds = %15513
  %15526 = load i32, ptr %2008, align 4
  store i32 %15526, ptr %1961, align 4
  store ptr %2005, ptr %1962, align 8
  store ptr %2008, ptr %1963, align 8
  %15527 = load i32, ptr %1961, align 4
  store i32 %15527, ptr %1959, align 4
  store i32 0, ptr %1960, align 4
  %15528 = load i32, ptr %1959, align 4
  %15529 = icmp ult i32 %15528, 65536
  br i1 %15529, label %15530, label %15535

15530:                                            ; preds = %15525
  %15531 = load i32, ptr %1960, align 4
  %15532 = add nsw i32 %15531, 16
  store i32 %15532, ptr %1960, align 4
  %15533 = load i32, ptr %1959, align 4
  %15534 = shl i32 %15533, 16
  store i32 %15534, ptr %1959, align 4
  br label %15535

15535:                                            ; preds = %15530, %15525
  %15536 = load i32, ptr %1959, align 4
  %15537 = icmp ult i32 %15536, 16777216
  br i1 %15537, label %15538, label %countLeadingZeros32.exit

15538:                                            ; preds = %15535
  %15539 = load i32, ptr %1960, align 4
  %15540 = add nsw i32 %15539, 8
  store i32 %15540, ptr %1960, align 4
  %15541 = load i32, ptr %1959, align 4
  %15542 = shl i32 %15541, 8
  store i32 %15542, ptr %1959, align 4
  br label %countLeadingZeros32.exit

countLeadingZeros32.exit:                         ; preds = %15535, %15538
  %15543 = load i32, ptr %1959, align 4
  %15544 = lshr i32 %15543, 24
  %15545 = zext i32 %15544 to i64
  %15546 = getelementptr inbounds nuw [256 x i32], ptr @movlite_inline_countLeadingZeros32.countLeadingZerosHigh, i64 0, i64 %15545
  %15547 = load i32, ptr %15546, align 4
  %15548 = load i32, ptr %1960, align 4
  %15549 = add nsw i32 %15548, %15547
  store i32 %15549, ptr %1960, align 4
  %15550 = load i32, ptr %1960, align 4
  %15551 = sub nsw i32 %15550, 8
  store i32 %15551, ptr %1964, align 4
  %15552 = load i32, ptr %1961, align 4
  %15553 = load i32, ptr %1964, align 4
  %15554 = shl i32 %15552, %15553
  %15555 = load ptr, ptr %1963, align 8
  store i32 %15554, ptr %15555, align 4
  %15556 = load i32, ptr %1964, align 4
  %15557 = sub nsw i32 1, %15556
  %15558 = load ptr, ptr %1962, align 8
  store i32 %15557, ptr %15558, align 4
  br label %15559

15559:                                            ; preds = %countLeadingZeros32.exit, %15510
  %15560 = load i32, ptr %2004, align 4
  %15561 = load i32, ptr %2005, align 4
  %15562 = add nsw i32 %15560, %15561
  %15563 = sub nsw i32 %15562, 127
  store i32 %15563, ptr %2006, align 4
  %15564 = load i32, ptr %2007, align 4
  %15565 = or i32 %15564, 8388608
  %15566 = shl i32 %15565, 7
  store i32 %15566, ptr %2007, align 4
  %15567 = load i32, ptr %2008, align 4
  %15568 = or i32 %15567, 8388608
  %15569 = shl i32 %15568, 8
  store i32 %15569, ptr %2008, align 4
  %15570 = load i32, ptr %2007, align 4
  %15571 = load i32, ptr %2008, align 4
  store i32 %15570, ptr %1965, align 4
  store i32 %15571, ptr %1966, align 4
  store ptr %2009, ptr %1967, align 8
  store ptr %2010, ptr %1968, align 8
  %15572 = load i32, ptr %1965, align 4
  %15573 = trunc i32 %15572 to i16
  store i16 %15573, ptr %1970, align 2
  %15574 = load i32, ptr %1965, align 4
  %15575 = lshr i32 %15574, 16
  %15576 = trunc i32 %15575 to i16
  store i16 %15576, ptr %1969, align 2
  %15577 = load i32, ptr %1966, align 4
  %15578 = trunc i32 %15577 to i16
  store i16 %15578, ptr %1972, align 2
  %15579 = load i32, ptr %1966, align 4
  %15580 = lshr i32 %15579, 16
  %15581 = trunc i32 %15580 to i16
  store i16 %15581, ptr %1971, align 2
  %15582 = load i16, ptr %1970, align 2
  %15583 = zext i16 %15582 to i32
  %15584 = load i16, ptr %1972, align 2
  %15585 = zext i16 %15584 to i32
  %15586 = mul i32 %15583, %15585
  store i32 %15586, ptr %1976, align 4
  %15587 = load i16, ptr %1970, align 2
  %15588 = zext i16 %15587 to i32
  %15589 = load i16, ptr %1971, align 2
  %15590 = zext i16 %15589 to i32
  %15591 = mul i32 %15588, %15590
  store i32 %15591, ptr %1974, align 4
  %15592 = load i16, ptr %1969, align 2
  %15593 = zext i16 %15592 to i32
  %15594 = load i16, ptr %1972, align 2
  %15595 = zext i16 %15594 to i32
  %15596 = mul i32 %15593, %15595
  store i32 %15596, ptr %1975, align 4
  %15597 = load i16, ptr %1969, align 2
  %15598 = zext i16 %15597 to i32
  %15599 = load i16, ptr %1971, align 2
  %15600 = zext i16 %15599 to i32
  %15601 = mul i32 %15598, %15600
  store i32 %15601, ptr %1973, align 4
  %15602 = load i32, ptr %1975, align 4
  %15603 = load i32, ptr %1974, align 4
  %15604 = add i32 %15603, %15602
  store i32 %15604, ptr %1974, align 4
  %15605 = load i32, ptr %1974, align 4
  %15606 = load i32, ptr %1975, align 4
  %15607 = icmp ult i32 %15605, %15606
  %15608 = zext i1 %15607 to i32
  %15609 = shl i32 %15608, 16
  %15610 = load i32, ptr %1974, align 4
  %15611 = lshr i32 %15610, 16
  %15612 = add i32 %15609, %15611
  %15613 = load i32, ptr %1973, align 4
  %15614 = add i32 %15613, %15612
  store i32 %15614, ptr %1973, align 4
  %15615 = load i32, ptr %1974, align 4
  %15616 = shl i32 %15615, 16
  store i32 %15616, ptr %1974, align 4
  %15617 = load i32, ptr %1974, align 4
  %15618 = load i32, ptr %1976, align 4
  %15619 = add i32 %15618, %15617
  store i32 %15619, ptr %1976, align 4
  %15620 = load i32, ptr %1976, align 4
  %15621 = load i32, ptr %1974, align 4
  %15622 = icmp ult i32 %15620, %15621
  %15623 = zext i1 %15622 to i32
  %15624 = load i32, ptr %1973, align 4
  %15625 = add i32 %15624, %15623
  store i32 %15625, ptr %1973, align 4
  %15626 = load i32, ptr %1976, align 4
  %15627 = load ptr, ptr %1968, align 8
  store i32 %15626, ptr %15627, align 4
  %15628 = load i32, ptr %1973, align 4
  %15629 = load ptr, ptr %1967, align 8
  store i32 %15628, ptr %15629, align 4
  %15630 = load i32, ptr %2010, align 4
  %15631 = icmp ne i32 %15630, 0
  %15632 = zext i1 %15631 to i32
  %15633 = load i32, ptr %2009, align 4
  %15634 = or i32 %15633, %15632
  store i32 %15634, ptr %2009, align 4
  %15635 = load i32, ptr %2009, align 4
  %15636 = shl i32 %15635, 1
  %15637 = icmp sle i32 0, %15636
  br i1 %15637, label %15638, label %15643

15638:                                            ; preds = %15559
  %15639 = load i32, ptr %2009, align 4
  %15640 = shl i32 %15639, 1
  store i32 %15640, ptr %2009, align 4
  %15641 = load i32, ptr %2006, align 4
  %15642 = add nsw i32 %15641, -1
  store i32 %15642, ptr %2006, align 4
  br label %15643

15643:                                            ; preds = %15638, %15559
  %15644 = load i32, ptr %2003, align 4
  %15645 = load i32, ptr %2006, align 4
  %15646 = load i32, ptr %2009, align 4
  store i32 %15644, ptr %1990, align 4
  store i32 %15645, ptr %1991, align 4
  store i32 %15646, ptr %1992, align 4
  %15647 = load i32, ptr @movlite_inline_float_rounding_mode, align 4
  store i32 %15647, ptr %1993, align 4
  %15648 = load i32, ptr %1993, align 4
  %15649 = icmp eq i32 %15648, 0
  %15650 = zext i1 %15649 to i32
  store i32 %15650, ptr %1994, align 4
  store i32 64, ptr %1995, align 4
  %15651 = load i32, ptr %1994, align 4
  %15652 = icmp ne i32 %15651, 0
  br i1 %15652, label %15672, label %15653

15653:                                            ; preds = %15643
  %15654 = load i32, ptr %1993, align 4
  %15655 = icmp eq i32 %15654, 1
  br i1 %15655, label %15656, label %15657

15656:                                            ; preds = %15653
  store i32 0, ptr %1995, align 4
  br label %15671

15657:                                            ; preds = %15653
  store i32 127, ptr %1995, align 4
  %15658 = load i32, ptr %1990, align 4
  %15659 = icmp ne i32 %15658, 0
  br i1 %15659, label %15660, label %15665

15660:                                            ; preds = %15657
  %15661 = load i32, ptr %1993, align 4
  %15662 = icmp eq i32 %15661, 3
  br i1 %15662, label %15663, label %15664

15663:                                            ; preds = %15660
  store i32 0, ptr %1995, align 4
  br label %15664

15664:                                            ; preds = %15663, %15660
  br label %15670

15665:                                            ; preds = %15657
  %15666 = load i32, ptr %1993, align 4
  %15667 = icmp eq i32 %15666, 2
  br i1 %15667, label %15668, label %15669

15668:                                            ; preds = %15665
  store i32 0, ptr %1995, align 4
  br label %15669

15669:                                            ; preds = %15668, %15665
  br label %15670

15670:                                            ; preds = %15669, %15664
  br label %15671

15671:                                            ; preds = %15670, %15656
  br label %15672

15672:                                            ; preds = %15671, %15643
  %15673 = load i32, ptr %1992, align 4
  %15674 = and i32 %15673, 127
  store i32 %15674, ptr %1996, align 4
  %15675 = load i32, ptr %1991, align 4
  %15676 = trunc i32 %15675 to i16
  %15677 = zext i16 %15676 to i32
  %15678 = icmp sle i32 253, %15677
  br i1 %15678, label %15679, label %15765

15679:                                            ; preds = %15672
  %15680 = load i32, ptr %1991, align 4
  %15681 = icmp slt i32 253, %15680
  br i1 %15681, label %15690, label %15682

15682:                                            ; preds = %15679
  %15683 = load i32, ptr %1991, align 4
  %15684 = icmp eq i32 %15683, 253
  br i1 %15684, label %15685, label %15706

15685:                                            ; preds = %15682
  %15686 = load i32, ptr %1992, align 4
  %15687 = load i32, ptr %1995, align 4
  %15688 = add i32 %15686, %15687
  %15689 = icmp slt i32 %15688, 0
  br i1 %15689, label %15690, label %15706

15690:                                            ; preds = %15685, %15679
  store i32 5, ptr %1977, align 4
  %15691 = load i32, ptr %1977, align 4
  %15692 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15693 = or i32 %15692, %15691
  store i32 %15693, ptr @movlite_inline_float_exception_flags, align 4
  %15694 = load i32, ptr %1990, align 4
  store i32 %15694, ptr %1978, align 4
  store i32 255, ptr %1979, align 4
  store i32 0, ptr %1980, align 4
  %15695 = load i32, ptr %1978, align 4
  %15696 = shl i32 %15695, 31
  %15697 = load i32, ptr %1979, align 4
  %15698 = shl i32 %15697, 23
  %15699 = add i32 %15696, %15698
  %15700 = load i32, ptr %1980, align 4
  %15701 = add i32 %15699, %15700
  %15702 = load i32, ptr %1995, align 4
  %15703 = icmp eq i32 %15702, 0
  %15704 = zext i1 %15703 to i32
  %15705 = sub i32 %15701, %15704
  store i32 %15705, ptr %1989, align 4
  br label %roundAndPackFloat32.exit

15706:                                            ; preds = %15685, %15682
  %15707 = load i32, ptr %1991, align 4
  %15708 = icmp slt i32 %15707, 0
  br i1 %15708, label %15709, label %15764

15709:                                            ; preds = %15706
  %15710 = load i32, ptr @movlite_inline_float_detect_tininess, align 4
  %15711 = icmp eq i32 %15710, 1
  br i1 %15711, label %15720, label %15712

15712:                                            ; preds = %15709
  %15713 = load i32, ptr %1991, align 4
  %15714 = icmp slt i32 %15713, -1
  br i1 %15714, label %15720, label %15715

15715:                                            ; preds = %15712
  %15716 = load i32, ptr %1992, align 4
  %15717 = load i32, ptr %1995, align 4
  %15718 = add i32 %15716, %15717
  %15719 = icmp ult i32 %15718, -2147483648
  br label %15720

15720:                                            ; preds = %15715, %15712, %15709
  %15721 = phi i1 [ true, %15712 ], [ true, %15709 ], [ %15719, %15715 ]
  %15722 = zext i1 %15721 to i32
  store i32 %15722, ptr %1997, align 4
  %15723 = load i32, ptr %1992, align 4
  %15724 = load i32, ptr %1991, align 4
  %15725 = sub nsw i32 0, %15724
  store i32 %15723, ptr %1981, align 4
  store i32 %15725, ptr %1982, align 4
  store ptr %1992, ptr %1983, align 8
  %15726 = load i32, ptr %1982, align 4
  %15727 = icmp eq i32 %15726, 0
  br i1 %15727, label %15728, label %15730

15728:                                            ; preds = %15720
  %15729 = load i32, ptr %1981, align 4
  store i32 %15729, ptr %1984, align 4
  br label %shift32RightJamming.exit

15730:                                            ; preds = %15720
  %15731 = load i32, ptr %1982, align 4
  %15732 = icmp slt i32 %15731, 32
  br i1 %15732, label %15733, label %15745

15733:                                            ; preds = %15730
  %15734 = load i32, ptr %1981, align 4
  %15735 = load i32, ptr %1982, align 4
  %15736 = lshr i32 %15734, %15735
  %15737 = load i32, ptr %1981, align 4
  %15738 = load i32, ptr %1982, align 4
  %15739 = sub nsw i32 0, %15738
  %15740 = and i32 %15739, 31
  %15741 = shl i32 %15737, %15740
  %15742 = icmp ne i32 %15741, 0
  %15743 = zext i1 %15742 to i32
  %15744 = or i32 %15736, %15743
  store i32 %15744, ptr %1984, align 4
  br label %15749

15745:                                            ; preds = %15730
  %15746 = load i32, ptr %1981, align 4
  %15747 = icmp ne i32 %15746, 0
  %15748 = zext i1 %15747 to i32
  store i32 %15748, ptr %1984, align 4
  br label %15749

15749:                                            ; preds = %15745, %15733
  br label %shift32RightJamming.exit

shift32RightJamming.exit:                         ; preds = %15728, %15749
  %15750 = load i32, ptr %1984, align 4
  %15751 = load ptr, ptr %1983, align 8
  store i32 %15750, ptr %15751, align 4
  store i32 0, ptr %1991, align 4
  %15752 = load i32, ptr %1992, align 4
  %15753 = and i32 %15752, 127
  store i32 %15753, ptr %1996, align 4
  %15754 = load i32, ptr %1997, align 4
  %15755 = icmp ne i32 %15754, 0
  br i1 %15755, label %15756, label %15763

15756:                                            ; preds = %shift32RightJamming.exit
  %15757 = load i32, ptr %1996, align 4
  %15758 = icmp ne i32 %15757, 0
  br i1 %15758, label %15759, label %15763

15759:                                            ; preds = %15756
  store i32 2, ptr %1985, align 4
  %15760 = load i32, ptr %1985, align 4
  %15761 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15762 = or i32 %15761, %15760
  store i32 %15762, ptr @movlite_inline_float_exception_flags, align 4
  br label %15763

15763:                                            ; preds = %15759, %15756, %shift32RightJamming.exit
  br label %15764

15764:                                            ; preds = %15763, %15706
  br label %15765

15765:                                            ; preds = %15764, %15672
  %15766 = load i32, ptr %1996, align 4
  %15767 = icmp ne i32 %15766, 0
  br i1 %15767, label %15768, label %15771

15768:                                            ; preds = %15765
  %15769 = load i32, ptr @movlite_inline_float_exception_flags, align 4
  %15770 = or i32 %15769, 1
  store i32 %15770, ptr @movlite_inline_float_exception_flags, align 4
  br label %15771

15771:                                            ; preds = %15768, %15765
  %15772 = load i32, ptr %1992, align 4
  %15773 = load i32, ptr %1995, align 4
  %15774 = add i32 %15772, %15773
  %15775 = lshr i32 %15774, 7
  store i32 %15775, ptr %1992, align 4
  %15776 = load i32, ptr %1996, align 4
  %15777 = xor i32 %15776, 64
  %15778 = icmp eq i32 %15777, 0
  %15779 = zext i1 %15778 to i32
  %15780 = load i32, ptr %1994, align 4
  %15781 = and i32 %15779, %15780
  %15782 = xor i32 %15781, -1
  %15783 = load i32, ptr %1992, align 4
  %15784 = and i32 %15783, %15782
  store i32 %15784, ptr %1992, align 4
  %15785 = load i32, ptr %1992, align 4
  %15786 = icmp eq i32 %15785, 0
  br i1 %15786, label %15787, label %15788

15787:                                            ; preds = %15771
  store i32 0, ptr %1991, align 4
  br label %15788

15788:                                            ; preds = %15787, %15771
  %15789 = load i32, ptr %1990, align 4
  %15790 = load i32, ptr %1991, align 4
  %15791 = load i32, ptr %1992, align 4
  store i32 %15789, ptr %1986, align 4
  store i32 %15790, ptr %1987, align 4
  store i32 %15791, ptr %1988, align 4
  %15792 = load i32, ptr %1986, align 4
  %15793 = shl i32 %15792, 31
  %15794 = load i32, ptr %1987, align 4
  %15795 = shl i32 %15794, 23
  %15796 = add i32 %15793, %15795
  %15797 = load i32, ptr %1988, align 4
  %15798 = add i32 %15796, %15797
  store i32 %15798, ptr %1989, align 4
  br label %roundAndPackFloat32.exit

roundAndPackFloat32.exit:                         ; preds = %15690, %15788
  %15799 = load i32, ptr %1989, align 4
  store i32 %15799, ptr %1998, align 4
  br label %float32_mul.exit

float32_mul.exit:                                 ; preds = %propagateFloat32NaN.exit3, %15318, %15322, %propagateFloat32NaN.exit, %15448, %15452, %15467, %15516, %roundAndPackFloat32.exit
  %15800 = load i32, ptr %1998, align 4
  %15801 = bitcast i32 %15800 to float
  store float %15801, ptr %2027, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 9) #3
  br label %15802

15802:                                            ; preds = %float32_mul.exit
  %15803 = load i32, ptr %2028, align 4
  %15804 = add i32 %15803, 1
  store i32 %15804, ptr %2028, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 5) #3
  br label %7732

15805:                                            ; preds = %9171
  %15806 = load i32, ptr %2028, align 4
  %15807 = icmp eq i32 %15806, 50
  %15808 = zext i1 %15807 to i32
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Acmp ${1:w}, #0\0Ab.eq Lmovlite_false_${:uid}\0Astr ${3:w}, [x9]\0Ab Lmovlite_done_${:uid}\0ALmovlite_false_${:uid}:\0Astr ${2:w}, [x9]\0ALmovlite_done_${:uid}:\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 %15808, i32 12, i32 11) #3
  br i1 %15807, label %15809, label %15811

15809:                                            ; preds = %15805
  %15810 = call i32 (ptr, ...) @printf(ptr noundef @.str)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 13) #3
  br label %15813

15811:                                            ; preds = %15805
  %15812 = call i32 (ptr, ...) @printf(ptr noundef @.str.1)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 13) #3
  br label %15813

15813:                                            ; preds = %15811, %15809
  %15814 = load ptr, ptr @__stdoutp, align 8
  %15815 = call i32 @fflush(ptr noundef %15814)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 14) #3
  br label %15816

15816:                                            ; preds = %15813
  %15817 = load i32, ptr %2012, align 4
  %15818 = add i32 %15817, 1
  store i32 %15818, ptr %2012, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 3) #3
  br label %4249

15819:                                            ; preds = %4249
  %15820 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 16) #3
  br label %15821

15821:                                            ; preds = %15819
  %15822 = load i32, ptr %2013, align 4
  %15823 = add i32 %15822, 1
  store i32 %15823, ptr %2013, align 4
  call void asm sideeffect "adrp x9, ___dispatch_target@PAGE\0Aadd x9, x9, ___dispatch_target@PAGEOFF\0Astr ${1:w}, [x9]\0Aldr w10, [x9]\0Aldr x11, [$0, w10, uxtw #3]\0Abr x11", "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}"(ptr @arm_lite_block_table_main, i32 1) #3
  br label %2032

15824:                                            ; preds = %2032
  ret i32 0
}

declare i32 @printf(ptr noundef, ...) #1

declare i32 @fflush(ptr noundef) #1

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
