// MovOnlyPass — x86 兼容路径保留 @__mov_* helper；ARM 目标直接展开算术/比较并使用 arm-lite 调度循环模型
// 设计见仓库顶层 docs/DESIGN.md

#include "ArmLiteISA.h"
#include "llvm/ADT/ArrayRef.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/StringSwitch.h"
#include "llvm/ADT/StringSet.h"
#include "llvm/TargetParser/Triple.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/DataLayout.h"
#include "llvm/IR/DerivedTypes.h"
#include "llvm/IR/InstIterator.h"
#include "llvm/IR/InlineAsm.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/PassManager.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Linker/Linker.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/ErrorHandling.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Transforms/Utils/Cloning.h"
#include "llvm/Transforms/Utils/Local.h"
#include <cstdlib>

#ifndef MOVLITE_DEFAULT_SOFTFLOAT_BC
#define MOVLITE_DEFAULT_SOFTFLOAT_BC ""
#endif

using namespace llvm;

namespace {

static bool isArmLiteTarget(const Triple &T) {
  return T.isARM() || T.isAArch64() || T.getArchName() == "aarch64movlite";
}

static bool useAArch64InlineDispatch(const Triple &T) {
  return (T.isAArch64() || T.getArchName() == "aarch64movlite") &&
         T.isOSDarwin();
}

static void failUnsupported(Instruction &I, StringRef Reason) {
  std::string Message;
  raw_string_ostream OS(Message);
  OS << "aarch64-movlite-prepare unsupported IR: " << Reason << "\n  ";
  I.print(OS);
  report_fatal_error(StringRef(OS.str()), false);
}

static void failUnsupportedModule(StringRef Reason) {
  std::string Message;
  raw_string_ostream OS(Message);
  OS << "aarch64-movlite-prepare unsupported IR: " << Reason;
  report_fatal_error(StringRef(OS.str()), false);
}

static bool isSoftFloatApiFunctionName(StringRef Name) {
  return StringSwitch<bool>(Name)
      .Case("float_raise", true)
      .Case("int32_to_float32", true)
      .Case("int32_to_float64", true)
      .Case("float32_to_int32", true)
      .Case("float32_to_int32_round_to_zero", true)
      .Case("float32_to_float64", true)
      .Case("float32_round_to_int", true)
      .Case("float32_add", true)
      .Case("float32_sub", true)
      .Case("float32_mul", true)
      .Case("float32_div", true)
      .Case("float32_rem", true)
      .Case("float32_sqrt", true)
      .Case("float32_eq", true)
      .Case("float32_le", true)
      .Case("float32_lt", true)
      .Case("float32_eq_signaling", true)
      .Case("float32_le_quiet", true)
      .Case("float32_lt_quiet", true)
      .Case("float32_is_nan", true)
      .Case("float32_is_signaling_nan", true)
      .Case("float64_to_int32", true)
      .Case("float64_to_int32_round_to_zero", true)
      .Case("float64_to_float32", true)
      .Case("float64_round_to_int", true)
      .Case("float64_add", true)
      .Case("float64_sub", true)
      .Case("float64_mul", true)
      .Case("float64_div", true)
      .Case("float64_rem", true)
      .Case("float64_sqrt", true)
      .Case("float64_eq", true)
      .Case("float64_le", true)
      .Case("float64_lt", true)
      .Case("float64_eq_signaling", true)
      .Case("float64_le_quiet", true)
      .Case("float64_lt_quiet", true)
      .Case("float64_is_nan", true)
      .Case("float64_is_signaling_nan", true)
      .Default(false);
}

static void rejectPreexistingSoftFloatReferences(Module &M) {
  for (Function &F : M) {
    if (!isSoftFloatApiFunctionName(F.getName()) || F.use_empty())
      continue;
    std::string Reason;
    raw_string_ostream OS(Reason);
    OS << "direct or address-taken SoftFloat helper cannot be strictly inlined: @"
       << F.getName();
    failUnsupportedModule(OS.str());
  }
}

static bool hasUnsupportedType(Type *T) {
  if (T->isVectorTy())
    return true;
  if (T->isFloatingPointTy() && !T->isFloatTy() && !T->isDoubleTy())
    return true;
  if (auto *ArrayTy = dyn_cast<ArrayType>(T))
    return hasUnsupportedType(ArrayTy->getElementType());
  if (auto *StructTy = dyn_cast<StructType>(T)) {
    for (Type *Elt : StructTy->elements())
      if (hasUnsupportedType(Elt))
        return true;
  }
  return false;
}

static Type *fpBitsType(Type *Ty) {
  if (Ty->isFloatTy())
    return Type::getInt32Ty(Ty->getContext());
  if (Ty->isDoubleTy())
    return Type::getInt64Ty(Ty->getContext());
  return nullptr;
}

static Value *asFpBits(IRBuilder<> &Builder, Value *V) {
  Type *BitsTy = fpBitsType(V->getType());
  if (!BitsTy)
    return V;
  if (auto *CFP = dyn_cast<ConstantFP>(V)) {
    APFloat APF = CFP->getValueAPF();
    bool LosesInfo = false;
    if (V->getType()->isFloatTy())
      APF.convert(APFloat::IEEEsingle(), APFloat::rmNearestTiesToEven,
                  &LosesInfo);
    else if (V->getType()->isDoubleTy())
      APF.convert(APFloat::IEEEdouble(), APFloat::rmNearestTiesToEven,
                  &LosesInfo);
    APInt Bits = APF.bitcastToAPInt();
    unsigned TargetBits = cast<IntegerType>(BitsTy)->getBitWidth();
    if (Bits.getBitWidth() > TargetBits)
      Bits = Bits.trunc(TargetBits);
    else if (Bits.getBitWidth() < TargetBits)
      Bits = Bits.zext(TargetBits);
    return ConstantInt::get(BitsTy, Bits);
  }
  return Builder.CreateBitCast(V, BitsTy);
}

static Value *fromFpBits(IRBuilder<> &Builder, Value *V, Type *FpTy) {
  Type *BitsTy = fpBitsType(FpTy);
  if (!BitsTy)
    return V;
  if (V->getType() != BitsTy)
    V = Builder.CreateIntCast(V, BitsTy, false);
  return Builder.CreateBitCast(V, FpTy);
}

static Value *swapI64Words(IRBuilder<> &Builder, Value *V) {
  Type *I64 = Type::getInt64Ty(Builder.getContext());
  if (V->getType() != I64)
    V = Builder.CreateIntCast(V, I64, false);
  Value *LoToHi = Builder.CreateShl(V, ConstantInt::get(I64, 32));
  Value *HiToLo = Builder.CreateLShr(V, ConstantInt::get(I64, 32));
  return Builder.CreateOr(LoToHi, HiToLo);
}

static Value *asSoftFpBits(IRBuilder<> &Builder, Value *V) {
  Value *Bits = asFpBits(Builder, V);
  return V->getType()->isDoubleTy() ? swapI64Words(Builder, Bits) : Bits;
}

static Value *softBitsToFpBits(IRBuilder<> &Builder, Value *V, Type *FpTy) {
  return FpTy->isDoubleTy() ? swapI64Words(Builder, V) : V;
}

static Value *fromSoftFpBits(IRBuilder<> &Builder, Value *V, Type *FpTy) {
  return fromFpBits(Builder, softBitsToFpBits(Builder, V, FpTy), FpTy);
}

static bool hasSoftFloatApiUses(Module &M) {
  for (Function &F : M)
    if (isSoftFloatApiFunctionName(F.getName()) && !F.use_empty())
      return true;
  return false;
}

static std::string getSoftFloatBitcodePath() {
  if (const char *Env = std::getenv("MOVLITE_SOFTFLOAT_BC"))
    if (*Env)
      return Env;
  return MOVLITE_DEFAULT_SOFTFLOAT_BC;
}

static void failSoftFloatInlining(StringRef Reason) {
  std::string Message;
  raw_string_ostream OS(Message);
  OS << "aarch64-movlite-prepare failed to strictly inline SoftFloat: "
     << Reason;
  report_fatal_error(StringRef(OS.str()), false);
}

static void collectSoftFloatDefinitions(Module &SoftM,
                                        StringSet<> &FunctionNames,
                                        StringSet<> &GlobalNames) {
  for (Function &F : SoftM)
    if (!F.isDeclaration() && F.hasName())
      FunctionNames.insert(F.getName());
  for (GlobalVariable &G : SoftM.globals())
    if (!G.isDeclaration() && G.hasName())
      GlobalNames.insert(G.getName());
}

static void markImportedSoftFloatForInlining(Module &M,
                                             const StringSet<> &FunctionNames,
                                             const StringSet<> &GlobalNames) {
  for (const auto &Entry : FunctionNames) {
    Function *F = M.getFunction(Entry.getKey());
    if (!F || F->isDeclaration())
      continue;
    F->removeFnAttr(Attribute::NoInline);
    F->removeFnAttr(Attribute::OptimizeNone);
    F->addFnAttr(Attribute::AlwaysInline);
    F->setLinkage(GlobalValue::InternalLinkage);
    F->setVisibility(GlobalValue::DefaultVisibility);
    F->setDSOLocal(true);
  }

  for (const auto &Entry : GlobalNames) {
    GlobalVariable *G = M.getNamedGlobal(Entry.getKey());
    if (!G || G->isDeclaration())
      continue;
    G->setLinkage(GlobalValue::PrivateLinkage);
    G->setVisibility(GlobalValue::DefaultVisibility);
    G->setDSOLocal(true);
    G->setName(Twine("movlite_inline_") + G->getName());
  }
}

static bool isImportedSoftFloatCall(CallBase *CB,
                                    const StringSet<> &FunctionNames) {
  Function *Callee = CB->getCalledFunction();
  return Callee && !Callee->isDeclaration() &&
         FunctionNames.contains(Callee->getName());
}

static void collectInitialSoftFloatCalls(Module &M,
                                         const StringSet<> &FunctionNames,
                                         SmallVectorImpl<CallBase *> &Worklist) {
  for (Function &F : M) {
    if (F.isDeclaration() || FunctionNames.contains(F.getName()))
      continue;
    for (Instruction &I : instructions(F)) {
      auto *CB = dyn_cast<CallBase>(&I);
      if (CB && isImportedSoftFloatCall(CB, FunctionNames))
        Worklist.push_back(CB);
    }
  }
}

static void inlineSoftFloatCalls(Module &M, const StringSet<> &FunctionNames) {
  SmallVector<CallBase *, 256> Worklist;
  collectInitialSoftFloatCalls(M, FunctionNames, Worklist);

  unsigned InlineCount = 0;
  while (!Worklist.empty()) {
    CallBase *CB = Worklist.pop_back_val();
    if (!CB || !CB->getParent() || !isImportedSoftFloatCall(CB, FunctionNames))
      continue;

    Function *Callee = CB->getCalledFunction();
    InlineFunctionInfo IFI;
    InlineResult Result =
        InlineFunction(*CB, IFI, /*MergeAttributes=*/false,
                       /*CalleeAAR=*/nullptr, /*InsertLifetime=*/false);
    if (!Result.isSuccess()) {
      std::string Reason;
      raw_string_ostream OS(Reason);
      OS << "could not inline @" << Callee->getName() << ": "
         << Result.getFailureReason();
      failSoftFloatInlining(OS.str());
    }

    for (CallBase *InlinedCB : IFI.InlinedCallSites)
      if (InlinedCB && isImportedSoftFloatCall(InlinedCB, FunctionNames))
        Worklist.push_back(InlinedCB);

    ++InlineCount;
    if (InlineCount > 100000)
      failSoftFloatInlining("softfloat inlining exceeded 100000 call sites");
  }
}

static void eraseUnusedSoftFloatFunctions(Module &M,
                                          const StringSet<> &FunctionNames) {
  bool Changed = true;
  while (Changed) {
    Changed = false;
    SmallVector<Function *, 16> ToErase;
    for (const auto &Entry : FunctionNames) {
      Function *F = M.getFunction(Entry.getKey());
      if (F && F->use_empty())
        ToErase.push_back(F);
    }
    for (Function *F : ToErase) {
      F->eraseFromParent();
      Changed = true;
    }
  }
}

static void verifySoftFloatFunctionsRemoved(Module &M,
                                            const StringSet<> &FunctionNames) {
  for (const auto &Entry : FunctionNames) {
    StringRef Name = Entry.getKey();
    Function *F = M.getFunction(Name);
    if (!F)
      continue;

    std::string Reason;
    raw_string_ostream OS(Reason);
    if (!F->isDeclaration())
      OS << "SoftFloat function definition remains after inlining: @";
    else if (!F->use_empty())
      OS << "SoftFloat function use remains after inlining: @";
    else
      OS << "SoftFloat function declaration remains after inlining: @";
    OS << Name;
    failSoftFloatInlining(OS.str());
  }
}

static void linkAndInlineSoftFloat(Module &M) {
  std::string BitcodePath = getSoftFloatBitcodePath();
  if (BitcodePath.empty())
    failSoftFloatInlining(
        "missing softfloat bitcode path; set MOVLITE_SOFTFLOAT_BC");

  SMDiagnostic Err;
  std::unique_ptr<Module> SoftM = parseIRFile(BitcodePath, Err, M.getContext());
  if (!SoftM) {
    std::string Message;
    raw_string_ostream OS(Message);
    OS << "could not parse " << BitcodePath << "\n";
    Err.print("MovOnlyPass", OS);
    failSoftFloatInlining(OS.str());
  }

  SoftM->setTargetTriple(M.getTargetTriple());
  SoftM->setDataLayout(M.getDataLayout());

  StringSet<> FunctionNames;
  StringSet<> GlobalNames;
  collectSoftFloatDefinitions(*SoftM, FunctionNames, GlobalNames);

  if (Linker::linkModules(M, std::move(SoftM)))
    failSoftFloatInlining("LLVM linker failed while importing softfloat bitcode");

  markImportedSoftFloatForInlining(M, FunctionNames, GlobalNames);
  inlineSoftFloatCalls(M, FunctionNames);
  eraseUnusedSoftFloatFunctions(M, FunctionNames);
  verifySoftFloatFunctionsRemoved(M, FunctionNames);
}

// 在 Module 中声明或获取 mov-only 运行时函数
static Function *getOrDeclareMovAdd(Module &M) {
  const char *Name = "__mov_add";
  if (Function *F = M.getFunction(Name))
    return F;
  return Function::Create(
      FunctionType::get(Type::getInt32Ty(M.getContext()),
                       {Type::getInt32Ty(M.getContext()),
                        Type::getInt32Ty(M.getContext())},
                       false),
      GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareMovSub(Module &M) {
  const char *Name = "__mov_sub";
  if (Function *F = M.getFunction(Name))
    return F;
  return Function::Create(
      FunctionType::get(Type::getInt32Ty(M.getContext()),
                       {Type::getInt32Ty(M.getContext()),
                        Type::getInt32Ty(M.getContext())},
                       false),
      GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareMovMul(Module &M) {
  const char *Name = "__mov_mul";
  if (Function *F = M.getFunction(Name))
    return F;
  return Function::Create(
      FunctionType::get(Type::getInt32Ty(M.getContext()),
                       {Type::getInt32Ty(M.getContext()),
                        Type::getInt32Ty(M.getContext())},
                       false),
      GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareMovUdiv(Module &M) {
  const char *Name = "__mov_udiv";
  if (Function *F = M.getFunction(Name))
    return F;
  return Function::Create(
      FunctionType::get(Type::getInt32Ty(M.getContext()),
                       {Type::getInt32Ty(M.getContext()),
                        Type::getInt32Ty(M.getContext())},
                       false),
      GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareMovUrem(Module &M) {
  const char *Name = "__mov_urem";
  if (Function *F = M.getFunction(Name))
    return F;
  return Function::Create(
      FunctionType::get(Type::getInt32Ty(M.getContext()),
                       {Type::getInt32Ty(M.getContext()),
                        Type::getInt32Ty(M.getContext())},
                       false),
      GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareMovSdiv(Module &M) {
  const char *Name = "__mov_sdiv";
  if (Function *F = M.getFunction(Name))
    return F;
  return Function::Create(
      FunctionType::get(Type::getInt32Ty(M.getContext()),
                       {Type::getInt32Ty(M.getContext()),
                        Type::getInt32Ty(M.getContext())},
                       false),
      GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareMovSrem(Module &M) {
  const char *Name = "__mov_srem";
  if (Function *F = M.getFunction(Name))
    return F;
  return Function::Create(
      FunctionType::get(Type::getInt32Ty(M.getContext()),
                       {Type::getInt32Ty(M.getContext()),
                        Type::getInt32Ty(M.getContext())},
                       false),
      GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareSoftBinary(Module &M, Type *FpTy,
                                        Instruction::BinaryOps Opcode) {
  const char *Name = nullptr;
  if (FpTy->isFloatTy()) {
    switch (Opcode) {
    case Instruction::FAdd: Name = "float32_add"; break;
    case Instruction::FSub: Name = "float32_sub"; break;
    case Instruction::FMul: Name = "float32_mul"; break;
    case Instruction::FDiv: Name = "float32_div"; break;
    default: return nullptr;
    }
  } else if (FpTy->isDoubleTy()) {
    switch (Opcode) {
    case Instruction::FAdd: Name = "float64_add"; break;
    case Instruction::FSub: Name = "float64_sub"; break;
    case Instruction::FMul: Name = "float64_mul"; break;
    case Instruction::FDiv: Name = "float64_div"; break;
    default: return nullptr;
    }
  } else {
    return nullptr;
  }
  if (Function *F = M.getFunction(Name))
    return F;
  Type *BitsTy = fpBitsType(FpTy);
  return Function::Create(FunctionType::get(BitsTy, {BitsTy, BitsTy}, false),
                          GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareSoftFpCast(Module &M, StringRef Name,
                                        Type *RetTy, ArrayRef<Type *> ArgTys) {
  if (Function *F = M.getFunction(Name))
    return F;
  return Function::Create(FunctionType::get(RetTy, ArgTys, false),
                          GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareSoftCmpOp(Module &M, Type *FpTy,
                                       StringRef Suffix) {
  std::string Name;
  if (FpTy->isFloatTy())
    Name = std::string("float32_") + Suffix.str();
  else if (FpTy->isDoubleTy())
    Name = std::string("float64_") + Suffix.str();
  else
    return nullptr;
  if (Function *F = M.getFunction(Name))
    return F;
  LLVMContext &C = M.getContext();
  Type *BitsTy = fpBitsType(FpTy);
  Type *I32 = Type::getInt32Ty(C);
  return Function::Create(FunctionType::get(I32, {BitsTy, BitsTy}, false),
                          GlobalValue::ExternalLinkage, Name, &M);
}

static Value *emitSoftCmpCall(IRBuilder<> &Builder, Module &M, Type *FpTy,
                              StringRef Suffix, Value *L, Value *R) {
  Function *Callee = getOrDeclareSoftCmpOp(M, FpTy, Suffix);
  Value *Call = Builder.CreateCall(Callee,
                                   {asSoftFpBits(Builder, L),
                                    asSoftFpBits(Builder, R)});
  return Builder.CreateICmpNE(Call,
                              ConstantInt::get(Type::getInt32Ty(M.getContext()),
                                               0));
}

static Value *emitSoftFcmp(IRBuilder<> &Builder, Module &M, FCmpInst *FC) {
  Type *FpTy = FC->getOperand(0)->getType();
  Value *L = FC->getOperand(0);
  Value *R = FC->getOperand(1);
  switch (FC->getPredicate()) {
  case CmpInst::FCMP_OEQ:
    return emitSoftCmpCall(Builder, M, FpTy, "eq", L, R);
  case CmpInst::FCMP_UNE: {
    Value *Eq = emitSoftCmpCall(Builder, M, FpTy, "eq", L, R);
    return Builder.CreateNot(Eq);
  }
  case CmpInst::FCMP_OLT:
    return emitSoftCmpCall(Builder, M, FpTy, "lt", L, R);
  case CmpInst::FCMP_OLE:
    return emitSoftCmpCall(Builder, M, FpTy, "le", L, R);
  case CmpInst::FCMP_OGT:
    return emitSoftCmpCall(Builder, M, FpTy, "lt", R, L);
  case CmpInst::FCMP_OGE:
    return emitSoftCmpCall(Builder, M, FpTy, "le", R, L);
  default:
    return nullptr;
  }
}

static Value *emitFpNegBits(IRBuilder<> &Builder, Value *V) {
  Type *BitsTy = fpBitsType(V->getType());
  auto *IntTy = cast<IntegerType>(BitsTy);
  APInt SignMask(IntTy->getBitWidth(), 0);
  SignMask.setBit(IntTy->getBitWidth() - 1);
  return Builder.CreateXor(asFpBits(Builder, V),
                           ConstantInt::get(BitsTy, SignMask));
}

static Function *getOrDeclareMovIcmp(Module &M, CmpInst::Predicate Pred) {
  const char *Name = nullptr;
  switch (Pred) {
  case CmpInst::ICMP_EQ:  Name = "__mov_icmp_eq";  break;
  case CmpInst::ICMP_NE:  Name = "__mov_icmp_ne";  break;
  case CmpInst::ICMP_UGT: Name = "__mov_icmp_ugt"; break;
  case CmpInst::ICMP_UGE: Name = "__mov_icmp_uge"; break;
  case CmpInst::ICMP_ULT: Name = "__mov_icmp_ult"; break;
  case CmpInst::ICMP_ULE: Name = "__mov_icmp_ule"; break;
  case CmpInst::ICMP_SGT: Name = "__mov_icmp_sgt"; break;
  case CmpInst::ICMP_SGE: Name = "__mov_icmp_sge"; break;
  case CmpInst::ICMP_SLT: Name = "__mov_icmp_slt"; break;
  case CmpInst::ICMP_SLE: Name = "__mov_icmp_sle"; break;
  default: return nullptr;
  }
  if (Function *F = M.getFunction(Name))
    return F;
  auto *I32 = Type::getInt32Ty(M.getContext());
  return Function::Create(
      FunctionType::get(I32, {I32, I32}, false),
      GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareMovPtrIcmp(Module &M, CmpInst::Predicate Pred) {
  const char *Name = nullptr;
  switch (Pred) {
  case CmpInst::ICMP_EQ: Name = "__mov_icmp_ptr_eq"; break;
  case CmpInst::ICMP_NE: Name = "__mov_icmp_ptr_ne"; break;
  default: return nullptr;
  }
  if (Function *F = M.getFunction(Name))
    return F;
  LLVMContext &Ctx = M.getContext();
  auto *I32 = Type::getInt32Ty(Ctx);
  auto *Ptr = PointerType::get(Ctx, 0);
  return Function::Create(FunctionType::get(I32, {Ptr, Ptr}, false),
                          GlobalValue::ExternalLinkage, Name, &M);
}

// x86: 跳转目标通过全局变量传递
static GlobalVariable *getOrCreateMovBrTarget(Module &M) {
  const char *Name = "__mov_br_target";
  if (GlobalVariable *G = M.getNamedGlobal(Name))
    return G;
  LLVMContext &C = M.getContext();
  return new GlobalVariable(M, PointerType::get(C, 0), false,
                            GlobalValue::ExternalLinkage, nullptr, Name);
}

static GlobalVariable *getOrCreateMovCondBrTrueTarget(Module &M) {
  const char *Name = "__mov_cond_br_true_target";
  if (GlobalVariable *G = M.getNamedGlobal(Name))
    return G;
  LLVMContext &C = M.getContext();
  return new GlobalVariable(M, PointerType::get(C, 0), false,
                            GlobalValue::ExternalLinkage, nullptr, Name);
}

static GlobalVariable *getOrCreateMovCondBrFalseTarget(Module &M) {
  const char *Name = "__mov_cond_br_false_target";
  if (GlobalVariable *G = M.getNamedGlobal(Name))
    return G;
  LLVMContext &C = M.getContext();
  return new GlobalVariable(M, PointerType::get(C, 0), false,
                            GlobalValue::ExternalLinkage, nullptr, Name);
}

static Function *getOrDeclareMovBr(Module &M) {
  const char *Name = "__mov_br";
  if (Function *F = M.getFunction(Name))
    return F;
  LLVMContext &C = M.getContext();
  return Function::Create(FunctionType::get(Type::getVoidTy(C), false),
                          GlobalValue::ExternalLinkage, Name, &M);
}

static Function *getOrDeclareMovCondBr(Module &M) {
  const char *Name = "__mov_cond_br";
  if (Function *F = M.getFunction(Name))
    return F;
  LLVMContext &C = M.getContext();
  return Function::Create(
      FunctionType::get(Type::getVoidTy(C), {Type::getInt1Ty(C)}, false),
      GlobalValue::ExternalLinkage, Name, &M);
}

// ARM arm-lite: 调度目标 (block ID)
static GlobalVariable *getOrCreateDispatchTarget(Module &M) {
  if (GlobalVariable *G = M.getNamedGlobal(arm_lite::DISPATCH_TARGET))
    return G;
  LLVMContext &C = M.getContext();
  return new GlobalVariable(M, Type::getInt32Ty(C), false,
                            GlobalValue::ExternalLinkage,
                            nullptr, arm_lite::DISPATCH_TARGET);
}

// ARM: __arm_lite_dispatch_return(block_table) — 读 __dispatch_target，跳转到 block_table[id]
static Function *getOrDeclareArmLiteDispatchReturn(Module &M) {
  if (Function *F = M.getFunction(arm_lite::DISPATCH_RETURN)) {
    F->addFnAttr(Attribute::NoReturn);
    return F;
  }
  LLVMContext &C = M.getContext();
  auto *PtrPtr = PointerType::get(C, 0);
  Function *F = Function::Create(
      FunctionType::get(Type::getVoidTy(C), {PtrPtr}, false),
      GlobalValue::ExternalLinkage, arm_lite::DISPATCH_RETURN, &M);
  F->addFnAttr(Attribute::NoReturn);
  return F;
}

// ARM: __arm_lite_cond_dispatch(block_table, cond, false_id, true_id)
static Function *getOrDeclareArmLiteCondDispatch(Module &M) {
  const char *Name = "__arm_lite_cond_dispatch";
  if (Function *F = M.getFunction(Name)) {
    F->addFnAttr(Attribute::NoReturn);
    return F;
  }
  LLVMContext &C = M.getContext();
  auto *PtrPtr = PointerType::get(C, 0);
  auto *I32 = Type::getInt32Ty(C);
  Function *F = Function::Create(
      FunctionType::get(Type::getVoidTy(C), {PtrPtr, Type::getInt1Ty(C), I32, I32}, false),
      GlobalValue::ExternalLinkage, Name, &M);
  F->addFnAttr(Attribute::NoReturn);
  return F;
}

// ARM: __arm_lite_switch_dispatch(block_table, value, default_id, values, ids, count)
static Function *getOrDeclareArmLiteSwitchDispatch(Module &M) {
  const char *Name = "__arm_lite_switch_dispatch";
  if (Function *F = M.getFunction(Name)) {
    F->addFnAttr(Attribute::NoReturn);
    return F;
  }
  LLVMContext &C = M.getContext();
  auto *Ptr = PointerType::get(C, 0);
  auto *I32 = Type::getInt32Ty(C);
  Function *F = Function::Create(
      FunctionType::get(Type::getVoidTy(C), {Ptr, I32, I32, Ptr, Ptr, I32},
                        false),
      GlobalValue::ExternalLinkage, Name, &M);
  F->addFnAttr(Attribute::NoReturn);
  return F;
}

static GlobalVariable *createPrivateI32Array(Module &M, ArrayRef<int32_t> Values,
                                             Twine Name) {
  LLVMContext &C = M.getContext();
  auto *I32 = Type::getInt32Ty(C);
  SmallVector<Constant *, 16> Constants;
  for (int32_t Value : Values)
    Constants.push_back(ConstantInt::get(I32, Value));
  auto *ArrTy = ArrayType::get(I32, Constants.size());
  return new GlobalVariable(M, ArrTy, true, GlobalValue::PrivateLinkage,
                            ConstantArray::get(ArrTy, Constants), Name);
}

// 通过内联 asm 将块地址写入全局，避免 ARM64 上 store BlockAddress 被错误 lowering（仅 x86 使用）
static void emitAsmStoreBlockAddress(Module &M, IRBuilder<> &Builder,
                                     Value *BlockAddrPtr, GlobalVariable *Target) {
  LLVMContext &Ctx = M.getContext();
  auto *PtrTy = PointerType::get(Ctx, 0);
  Triple T(M.getTargetTriple());
  StringRef AsmStr, Constraints = "r,r,~{memory}";
  if (T.isX86() && T.isArch64Bit())
    AsmStr = "movq $0, ($1)";
  else if (T.isX86())
    AsmStr = "movl $0, ($1)";
  else
    AsmStr = "";
  if (!AsmStr.empty()) {
    auto *FT = FunctionType::get(Type::getVoidTy(Ctx), {PtrTy, PtrTy}, false);
    InlineAsm *IA = InlineAsm::get(FT, AsmStr, Constraints, true);
    Builder.CreateCall(IA, {BlockAddrPtr, Target});
  } else {
    Builder.CreateStore(BlockAddrPtr, Target, true);
  }
}

// ARM：用内联 asm 将 BlockAddress 写入指针，避免后端把 store 错误 lowering 成复用其它寄存器（如 x8=1）
static void storeBlockAddressViaAsm(Module &M, IRBuilder<> &Builder,
                                   Value *BlockAddr, Value *Ptr) {
  LLVMContext &Ctx = M.getContext();
  auto *PtrTy = PointerType::get(Ctx, 0);
  Triple T(M.getTargetTriple());
  if (T.isAArch64()) {
    InlineAsm *IA = InlineAsm::get(
        FunctionType::get(Type::getVoidTy(Ctx), {PtrTy, PtrTy}, false),
        "str $0, [$1]", "r,r,~{memory}", true);
    Builder.CreateCall(IA, {BlockAddr, Ptr});
  } else if (T.isARM() && !T.isAArch64()) {
    InlineAsm *IA = InlineAsm::get(
        FunctionType::get(Type::getVoidTy(Ctx), {PtrTy, PtrTy}, false),
        "str $0, [$1]", "r,r,~{memory}", true);
    Builder.CreateCall(IA, {BlockAddr, Ptr});
  } else {
    Builder.CreateStore(BlockAddr, Ptr, true);
  }
}

static CallInst *emitAArch64DispatchAsm(Module &M, IRBuilder<> &Builder,
                                        StringRef AsmStr, StringRef Constraints,
                                        ArrayRef<Value *> Args) {
  LLVMContext &Ctx = M.getContext();
  SmallVector<Type *, 8> ArgTypes;
  for (Value *Arg : Args)
    ArgTypes.push_back(Arg->getType());
  InlineAsm *IA = InlineAsm::get(
      FunctionType::get(Type::getVoidTy(Ctx), ArgTypes, false),
      AsmStr, Constraints, true);
  CallInst *Call = Builder.CreateCall(IA, Args);
  Call->setDoesNotThrow();
  return Call;
}

static void emitAArch64UncondDispatch(Module &M, IRBuilder<> &Builder,
                                      Value *BlockTablePtr, Value *DestId) {
  emitAArch64DispatchAsm(
      M, Builder,
      "adrp x9, ___dispatch_target@PAGE\n"
      "add x9, x9, ___dispatch_target@PAGEOFF\n"
      "str ${1:w}, [x9]\n"
      "ldr w10, [x9]\n"
      "ldr x11, [$0, w10, uxtw #3]\n"
      "br x11",
      "r,r,~{x9},~{x10},~{x11},~{memory},~{cc}",
      {BlockTablePtr, DestId});
}

static void emitAArch64CondDispatch(Module &M, IRBuilder<> &Builder,
                                    Value *BlockTablePtr, Value *Cond,
                                    Value *FalseId, Value *TrueId) {
  emitAArch64DispatchAsm(
      M, Builder,
      "adrp x9, ___dispatch_target@PAGE\n"
      "add x9, x9, ___dispatch_target@PAGEOFF\n"
      "cmp ${1:w}, #0\n"
      "b.eq Lmovlite_false_${:uid}\n"
      "str ${3:w}, [x9]\n"
      "b Lmovlite_done_${:uid}\n"
      "Lmovlite_false_${:uid}:\n"
      "str ${2:w}, [x9]\n"
      "Lmovlite_done_${:uid}:\n"
      "ldr w10, [x9]\n"
      "ldr x11, [$0, w10, uxtw #3]\n"
      "br x11",
      "r,r,r,r,~{x9},~{x10},~{x11},~{memory},~{cc}",
      {BlockTablePtr, Cond, FalseId, TrueId});
}

static void emitAArch64SwitchDispatch(Module &M, IRBuilder<> &Builder,
                                      Value *BlockTablePtr, Value *SwitchValue,
                                      Value *DefaultId, Value *CaseValuesPtr,
                                      Value *CaseIdsPtr, Value *Count) {
  emitAArch64DispatchAsm(
      M, Builder,
      "adrp x9, ___dispatch_target@PAGE\n"
      "add x9, x9, ___dispatch_target@PAGEOFF\n"
      "mov w10, ${2:w}\n"
      "mov w11, wzr\n"
      "cmp ${5:w}, #0\n"
      "b.le Lmovlite_switch_done_${:uid}\n"
      "Lmovlite_switch_loop_${:uid}:\n"
      "ldr w12, [$3, w11, uxtw #2]\n"
      "cmp ${1:w}, w12\n"
      "b.ne Lmovlite_switch_next_${:uid}\n"
      "ldr w10, [$4, w11, uxtw #2]\n"
      "b Lmovlite_switch_done_${:uid}\n"
      "Lmovlite_switch_next_${:uid}:\n"
      "add w11, w11, #1\n"
      "cmp w11, ${5:w}\n"
      "b.lt Lmovlite_switch_loop_${:uid}\n"
      "Lmovlite_switch_done_${:uid}:\n"
      "str w10, [x9]\n"
      "ldr x11, [$0, w10, uxtw #3]\n"
      "br x11",
      "r,r,r,r,r,r,~{x9},~{x10},~{x11},~{x12},~{memory},~{cc}",
      {BlockTablePtr, SwitchValue, DefaultId, CaseValuesPtr, CaseIdsPtr, Count});
}

struct MovOnlyPass : public PassInfoMixin<MovOnlyPass> {
  PreservedAnalyses run(Module &M, ModuleAnalysisManager &) {
    bool Changed = false;
    LLVMContext &Ctx = M.getContext();
    auto *I32 = Type::getInt32Ty(Ctx);
    auto *I8Ptr = PointerType::get(Ctx, 0);
    const Triple TargetTriple(M.getTargetTriple());
    const bool UseArmLite = isArmLiteTarget(TargetTriple);
    const bool UseInlineDispatch = useAArch64InlineDispatch(TargetTriple);

    if (UseArmLite)
      rejectPreexistingSoftFloatReferences(M);

    for (Function &F : M) {
      if (F.isDeclaration())
        continue;

      for (Instruction &I : instructions(F)) {
        if (hasUnsupportedType(I.getType()))
          failUnsupported(I, "SIMD vectors or unsupported floating-point widths are outside v2");
        for (Value *Op : I.operands())
          if (hasUnsupportedType(Op->getType()))
            failUnsupported(I, "SIMD vectors or unsupported floating-point widths are outside v2");
        if (isa<AtomicRMWInst>(I) || isa<AtomicCmpXchgInst>(I) || isa<FenceInst>(I))
          failUnsupported(I, "atomic operations are outside v1");
        if (auto *CB = dyn_cast<CallBase>(&I)) {
          if (isa<InlineAsm>(CB->getCalledOperand()))
            failUnsupported(I, "inline asm is outside v1");
        }
      }

      // ARM: 建立 BB -> block_id 映射
      DenseMap<BasicBlock *, unsigned> BlockToId;
      if (UseArmLite) {
        unsigned Id = 0;
        for (BasicBlock &BB : F)
          BlockToId[&BB] = Id++;
      }

      if (UseArmLite) {
        Instruction *AllocaPoint = &*F.getEntryBlock().getFirstInsertionPt();
        for (BasicBlock &BB : F) {
          for (Instruction &I : make_early_inc_range(BB)) {
            if (auto *PN = dyn_cast<PHINode>(&I)) {
              DemotePHIToStack(PN, AllocaPoint->getIterator());
              Changed = true;
            }
          }
        }
      }

      // ARM: 创建 block_table 全局变量（含单块，以支持 br label %self 等）。
      // AArch64MovLite v1 依赖 llc 生成常量表重定位；运行时调度只读取 block ID。
      GlobalVariable *BlockTableGV = nullptr;
      if (UseArmLite && !BlockToId.empty()) {
        const unsigned N = BlockToId.size();
        SmallVector<Constant *, 32> Addrs;
        Addrs.push_back(ConstantExpr::getPointerCast(&F, I8Ptr));
        for (unsigned I = 1; I < N; ++I) {
          BasicBlock *BB = nullptr;
          for (BasicBlock &B : F)
            if (BlockToId[&B] == I) {
              BB = &B;
              break;
            }
          Addrs.push_back(BB ? ConstantExpr::getPointerCast(BlockAddress::get(&F, BB), I8Ptr)
                             : ConstantPointerNull::get(I8Ptr));
        }
        if (!Addrs.empty()) {
          auto *ArrTy = ArrayType::get(I8Ptr, Addrs.size());
          BlockTableGV = new GlobalVariable(
              M, ArrTy, false, GlobalValue::PrivateLinkage,
              ConstantArray::get(ArrTy, Addrs),
              "arm_lite_block_table_" + F.getName());
        }
      }

      for (BasicBlock &BB : make_early_inc_range(F)) {
        for (Instruction &I : make_early_inc_range(BB)) {
          IRBuilder<> Builder(&I);

          if (auto *CB = dyn_cast<CallBase>(&I)) {
            Function *Called = CB->getCalledFunction();
            if (UseArmLite && Called &&
                Called->getName().starts_with("llvm.fmuladd.") &&
                (CB->getType()->isFloatTy() || CB->getType()->isDoubleTy())) {
              Type *FpTy = CB->getType();
              Function *Mul = getOrDeclareSoftBinary(M, FpTy, Instruction::FMul);
              Function *Add = getOrDeclareSoftBinary(M, FpTy, Instruction::FAdd);
              Value *MulBits = Builder.CreateCall(
                  Mul, {asSoftFpBits(Builder, CB->getArgOperand(0)),
                        asSoftFpBits(Builder, CB->getArgOperand(1))});
              Value *AddBits = Builder.CreateCall(
                  Add, {MulBits, asSoftFpBits(Builder, CB->getArgOperand(2))});
              Value *Result = fromSoftFpBits(Builder, AddBits, FpTy);
              CB->replaceAllUsesWith(Result);
              CB->eraseFromParent();
              Changed = true;
              continue;
            }
          }

          if (auto *UO = dyn_cast<UnaryOperator>(&I)) {
            if (UseArmLite && UO->getOpcode() == Instruction::FNeg &&
                (UO->getType()->isFloatTy() || UO->getType()->isDoubleTy())) {
              Type *FpTy = UO->getType();
              Value *Bits = emitFpNegBits(Builder, UO->getOperand(0));
              Value *Result = fromFpBits(Builder, Bits, FpTy);
              UO->replaceAllUsesWith(Result);
              UO->eraseFromParent();
              Changed = true;
              continue;
            }
          }

          if (BinaryOperator *BO = dyn_cast<BinaryOperator>(&I)) {
            if (UseArmLite &&
                (BO->getType()->isFloatTy() || BO->getType()->isDoubleTy())) {
              Function *Callee =
                  getOrDeclareSoftBinary(M, BO->getType(), BO->getOpcode());
              if (!Callee)
                failUnsupported(I, "unsupported floating-point binary operator");
              Value *Call = Builder.CreateCall(
                  Callee, {asSoftFpBits(Builder, BO->getOperand(0)),
                           asSoftFpBits(Builder, BO->getOperand(1))});
              Value *Result = fromSoftFpBits(Builder, Call, BO->getType());
              BO->replaceAllUsesWith(Result);
              BO->eraseFromParent();
              Changed = true;
              continue;
            }
            if (BO->getType() != I32)
              continue;
            Value *L = BO->getOperand(0), *R = BO->getOperand(1);
            if (L->getType() != I32 || R->getType() != I32) {
              L = Builder.CreateIntCast(L, I32, true);
              R = Builder.CreateIntCast(R, I32, true);
            }
            if (UseArmLite) {
              Value *Result = nullptr;
              switch (BO->getOpcode()) {
              case Instruction::Add:
              case Instruction::Sub:
              case Instruction::Mul:
                Result = Builder.CreateBinOp(BO->getOpcode(), L, R);
                break;
              case Instruction::UDiv:
              case Instruction::URem:
              case Instruction::SDiv:
              case Instruction::SRem: {
                Value *Zero = ConstantInt::get(I32, 0);
                Value *One = ConstantInt::get(I32, 1);
                Value *DivisorIsZero = Builder.CreateICmpEQ(R, Zero);
                Value *SafeDivisor = Builder.CreateSelect(DivisorIsZero, One, R);
                Value *Raw = Builder.CreateBinOp(BO->getOpcode(), L, SafeDivisor);
                Result = Builder.CreateSelect(DivisorIsZero, Zero, Raw);
                break;
              }
              default:
                break;
              }
              if (Result) {
                BO->replaceAllUsesWith(Result);
                BO->eraseFromParent();
                Changed = true;
              }
              continue;
            }
            Function *Callee = nullptr;
            switch (BO->getOpcode()) {
            case Instruction::Add:  Callee = getOrDeclareMovAdd(M);  break;
            case Instruction::Sub:  Callee = getOrDeclareMovSub(M);  break;
            case Instruction::Mul:  Callee = getOrDeclareMovMul(M);  break;
            case Instruction::UDiv: Callee = getOrDeclareMovUdiv(M); break;
            case Instruction::URem: Callee = getOrDeclareMovUrem(M); break;
            case Instruction::SDiv: Callee = getOrDeclareMovSdiv(M); break;
            case Instruction::SRem: Callee = getOrDeclareMovSrem(M); break;
            default: break;
            }
            if (Callee) {
              Value *Call = Builder.CreateCall(Callee, {L, R});
              BO->replaceAllUsesWith(Call);
              BO->eraseFromParent();
              Changed = true;
            }
            continue;
          }

          if (auto *FC = dyn_cast<FCmpInst>(&I)) {
            if (!UseArmLite)
              continue;
            Type *FpTy = FC->getOperand(0)->getType();
            if (!FpTy->isFloatTy() && !FpTy->isDoubleTy())
              failUnsupported(I, "unsupported floating-point comparison type");
            Value *Cond = emitSoftFcmp(Builder, M, FC);
            if (!Cond)
              failUnsupported(I, "unsupported floating-point comparison predicate");
            FC->replaceAllUsesWith(Cond);
            FC->eraseFromParent();
            Changed = true;
            continue;
          }

          if (auto *CI = dyn_cast<CastInst>(&I)) {
            if (UseArmLite) {
              Type *SrcTy = CI->getSrcTy();
              Type *DstTy = CI->getDestTy();
              Type *I64 = Type::getInt64Ty(Ctx);
              Value *Op = CI->getOperand(0);
              Value *Result = nullptr;
              switch (CI->getOpcode()) {
              case Instruction::SIToFP:
              case Instruction::UIToFP:
                if (DstTy->isFloatTy() || DstTy->isDoubleTy()) {
                  bool IsSigned = CI->getOpcode() == Instruction::SIToFP;
                  unsigned SrcBits = SrcTy->getIntegerBitWidth();
                  if (SrcBits > 64)
                    failUnsupported(I, "integer-to-float source wider than 64 bits");
                  if (!IsSigned && SrcBits > 32)
                    failUnsupported(I, "unsigned integer-to-float source wider than 32 bits");
                  StringRef Name = DstTy->isFloatTy() ? "int32_to_float32"
                                                      : "int32_to_float64";
                  Function *Callee = getOrDeclareSoftFpCast(
                      M, Name, fpBitsType(DstTy), {I32});
                  Value *Arg = Builder.CreateIntCast(Op, I32, IsSigned);
                  Value *Bits = nullptr;
                  if (IsSigned) {
                    Bits = Builder.CreateCall(Callee, {Arg});
                  } else {
                    Value *Low31 = Builder.CreateAnd(
                        Arg, ConstantInt::get(I32, 0x7fffffffU));
                    Value *LowBits = Builder.CreateCall(Callee, {Low31});
                    Value *HighBit = Builder.CreateICmpNE(
                        Builder.CreateAnd(Arg, ConstantInt::get(I32, 0x80000000U)),
                        ConstantInt::get(I32, 0));
                    Value *Two31Bits = asSoftFpBits(
                        Builder, ConstantFP::get(DstTy, 2147483648.0));
                    Function *Add =
                        getOrDeclareSoftBinary(M, DstTy, Instruction::FAdd);
                    Value *HighBits =
                        Builder.CreateCall(Add, {LowBits, Two31Bits});
                    Bits = Builder.CreateSelect(HighBit, HighBits, LowBits);
                  }
                  Result = fromSoftFpBits(Builder, Bits, DstTy);
                }
                break;
              case Instruction::FPToSI:
              case Instruction::FPToUI:
                if (SrcTy->isFloatTy() || SrcTy->isDoubleTy()) {
                  if (!DstTy->isIntegerTy() ||
                      DstTy->getIntegerBitWidth() > 32)
                    failUnsupported(I, "float-to-integer destination wider than 32 bits");
                  bool IsSigned = CI->getOpcode() == Instruction::FPToSI;
                  StringRef Name = SrcTy->isFloatTy()
                                       ? "float32_to_int32_round_to_zero"
                                       : "float64_to_int32_round_to_zero";
                  Function *Callee = getOrDeclareSoftFpCast(
                      M, Name, I32, {fpBitsType(SrcTy)});
                  Value *Call =
                      Builder.CreateCall(Callee, {asSoftFpBits(Builder, Op)});
                  Result = Builder.CreateIntCast(Call, DstTy, IsSigned);
                }
                break;
              case Instruction::FPExt:
                if (SrcTy->isFloatTy() && DstTy->isDoubleTy()) {
                  Function *Callee = getOrDeclareSoftFpCast(
                      M, "float32_to_float64", I64, {I32});
                  Result = fromSoftFpBits(
                      Builder,
                      Builder.CreateCall(Callee, {asSoftFpBits(Builder, Op)}),
                      DstTy);
                }
                break;
              case Instruction::FPTrunc:
                if (SrcTy->isDoubleTy() && DstTy->isFloatTy()) {
                  Function *Callee = getOrDeclareSoftFpCast(
                      M, "float64_to_float32", I32, {I64});
                  Result = fromSoftFpBits(
                      Builder,
                      Builder.CreateCall(Callee, {asSoftFpBits(Builder, Op)}),
                      DstTy);
                }
                break;
              default:
                break;
              }
              if (Result) {
                CI->replaceAllUsesWith(Result);
                CI->eraseFromParent();
                Changed = true;
                continue;
              }
            }
          }

          if (ICmpInst *IC = dyn_cast<ICmpInst>(&I)) {
            if (!IC->isIntPredicate())
              continue;
            Value *L = IC->getOperand(0), *R = IC->getOperand(1);
            if (L->getType()->isPointerTy() || R->getType()->isPointerTy()) {
              if (!L->getType()->isPointerTy() || !R->getType()->isPointerTy())
                failUnsupported(I, "mixed pointer/integer comparisons are outside v1");
              if (UseArmLite) {
                switch (IC->getPredicate()) {
                case CmpInst::ICMP_EQ:
                case CmpInst::ICMP_NE: {
                  Value *Cond = Builder.CreateICmp(IC->getPredicate(), L, R);
                  IC->replaceAllUsesWith(Cond);
                  IC->eraseFromParent();
                  Changed = true;
                  break;
                }
                case CmpInst::ICMP_ULT:
                case CmpInst::ICMP_ULE:
                case CmpInst::ICMP_UGT:
                case CmpInst::ICMP_UGE: {
                  const DataLayout &DL = M.getDataLayout();
                  if (DL.isNonIntegralPointerType(L->getType()))
                    failUnsupported(I, "ordered non-integral pointer comparisons are outside v1");
                  auto *IntPtrTy = DL.getIntPtrType(
                      Ctx, L->getType()->getPointerAddressSpace());
                  Value *LI = Builder.CreatePtrToInt(L, IntPtrTy);
                  Value *RI = Builder.CreatePtrToInt(R, IntPtrTy);
                  Value *Cond = Builder.CreateICmp(IC->getPredicate(), LI, RI);
                  IC->replaceAllUsesWith(Cond);
                  IC->eraseFromParent();
                  Changed = true;
                  break;
                }
                default:
                  failUnsupported(I, "ordered pointer comparisons are outside v1");
                }
                continue;
              }
              Function *Callee = getOrDeclareMovPtrIcmp(M, IC->getPredicate());
              if (!Callee)
                failUnsupported(I, "ordered pointer comparisons are outside v1");
              Value *Call = Builder.CreateCall(Callee, {L, R});
              Value *Cond = Builder.CreateICmpNE(Call, ConstantInt::get(I32, 0));
              IC->replaceAllUsesWith(Cond);
              IC->eraseFromParent();
              Changed = true;
              continue;
            }
            if (L->getType() != I32 || R->getType() != I32) {
              L = Builder.CreateIntCast(L, I32, IC->isSigned());
              R = Builder.CreateIntCast(R, I32, IC->isSigned());
            }
            if (UseArmLite) {
              Value *Cond = Builder.CreateICmp(IC->getPredicate(), L, R);
              IC->replaceAllUsesWith(Cond);
              IC->eraseFromParent();
              Changed = true;
              continue;
            }
            Function *Callee = getOrDeclareMovIcmp(M, IC->getPredicate());
            if (!Callee)
              continue;
            Value *Call = Builder.CreateCall(Callee, {L, R});
            Value *Cond = Builder.CreateICmpNE(Call, ConstantInt::get(I32, 0));
            IC->replaceAllUsesWith(Cond);
            IC->eraseFromParent();
            Changed = true;
            continue;
          }

          if (SwitchInst *SW = dyn_cast<SwitchInst>(&I)) {
            if (UseArmLite && BlockTableGV) {
              if (!SW->getCondition()->getType()->isIntegerTy() ||
                  SW->getCondition()->getType()->getIntegerBitWidth() > 32)
                failUnsupported(I, "switch condition must be an integer up to 32 bits");

              Value *BlockTablePtr = Builder.CreatePointerCast(
                  BlockTableGV, PointerType::get(Ctx, 0));
              Value *Cond = SW->getCondition();
              if (Cond->getType() != I32)
                Cond = Builder.CreateIntCast(Cond, I32, true);

              SmallVector<int32_t, 16> CaseValues;
              SmallVector<int32_t, 16> CaseIds;
              for (auto Case : SW->cases()) {
                ConstantInt *CaseValue = Case.getCaseValue();
                CaseValues.push_back(static_cast<int32_t>(CaseValue->getSExtValue()));
                CaseIds.push_back(static_cast<int32_t>(BlockToId[Case.getCaseSuccessor()]));
              }

              GlobalVariable *ValuesGV =
                  createPrivateI32Array(M, CaseValues,
                                        "arm_lite_switch_values_" + F.getName());
              GlobalVariable *IdsGV =
                  createPrivateI32Array(M, CaseIds,
                                        "arm_lite_switch_ids_" + F.getName());

              if (UseInlineDispatch) {
                emitAArch64SwitchDispatch(
                    M, Builder, BlockTablePtr, Cond,
                    ConstantInt::get(I32, BlockToId[SW->getDefaultDest()]),
                    Builder.CreatePointerCast(ValuesGV, PointerType::get(Ctx, 0)),
                    Builder.CreatePointerCast(IdsGV, PointerType::get(Ctx, 0)),
                    ConstantInt::get(I32, CaseValues.size()));
              } else {
                Builder.CreateCall(
                    getOrDeclareArmLiteSwitchDispatch(M),
                    {BlockTablePtr, Cond,
                     ConstantInt::get(I32, BlockToId[SW->getDefaultDest()]),
                     Builder.CreatePointerCast(ValuesGV, PointerType::get(Ctx, 0)),
                     Builder.CreatePointerCast(IdsGV, PointerType::get(Ctx, 0)),
                     ConstantInt::get(I32, CaseValues.size())});
              }
              Changed = true;
              break;
            }
          }

          if (BranchInst *BR = dyn_cast<BranchInst>(&I)) {
            if (UseArmLite && BlockTableGV) {
              // ARM arm-lite: 使用调度循环
              Value *BlockTablePtr = Builder.CreatePointerCast(
                  BlockTableGV, PointerType::get(Ctx, 0));

              if (BR->isUnconditional()) {
                BasicBlock *Dest = BR->getSuccessor(0);
                unsigned DestId = BlockToId[Dest];
                Value *DestIdValue = ConstantInt::get(I32, DestId);
                if (UseInlineDispatch) {
                  emitAArch64UncondDispatch(M, Builder, BlockTablePtr, DestIdValue);
                } else {
                  Builder.CreateStore(DestIdValue, getOrCreateDispatchTarget(M), true);
                  Builder.CreateCall(getOrDeclareArmLiteDispatchReturn(M),
                                    {BlockTablePtr});
                }
                Changed = true;
                break;
              } else {
                Value *Cond = BR->getCondition();
                BasicBlock *TrueBB = BR->getSuccessor(0), *FalseBB = BR->getSuccessor(1);
                unsigned TrueId = BlockToId[TrueBB], FalseId = BlockToId[FalseBB];
                Value *FalseIdValue = ConstantInt::get(I32, FalseId);
                Value *TrueIdValue = ConstantInt::get(I32, TrueId);
                if (UseInlineDispatch) {
                  Value *CondI32 = Cond;
                  if (CondI32->getType() != I32)
                    CondI32 = Builder.CreateIntCast(CondI32, I32, false);
                  emitAArch64CondDispatch(M, Builder, BlockTablePtr, CondI32,
                                          FalseIdValue, TrueIdValue);
                } else {
                  Builder.CreateCall(
                      getOrDeclareArmLiteCondDispatch(M),
                      {BlockTablePtr, Cond, FalseIdValue, TrueIdValue});
                }
                Changed = true;
                break;
              }
            }

            // x86: 原有 BlockAddress 方案
            if (BR->isUnconditional()) {
              BasicBlock *Dest = BR->getSuccessor(0);
              Value *BlockAddr = BlockAddress::get(const_cast<Function *>(&F), Dest);
              Value *Cast = Builder.CreatePointerCast(BlockAddr, I8Ptr);
              emitAsmStoreBlockAddress(M, Builder, Cast, getOrCreateMovBrTarget(M));
              Builder.CreateCall(getOrDeclareMovBr(M));
              Builder.CreateUnreachable();
              BR->eraseFromParent();
              Changed = true;
              break;
            } else {
              Value *Cond = BR->getCondition();
              BasicBlock *TrueBB = BR->getSuccessor(0), *FalseBB = BR->getSuccessor(1);
              Value *TrueAddr = BlockAddress::get(const_cast<Function *>(&F), TrueBB);
              Value *FalseAddr = BlockAddress::get(const_cast<Function *>(&F), FalseBB);
              Value *TrueCast = Builder.CreatePointerCast(TrueAddr, I8Ptr);
              Value *FalseCast = Builder.CreatePointerCast(FalseAddr, I8Ptr);
              emitAsmStoreBlockAddress(M, Builder, TrueCast, getOrCreateMovCondBrTrueTarget(M));
              emitAsmStoreBlockAddress(M, Builder, FalseCast, getOrCreateMovCondBrFalseTarget(M));
              Builder.CreateCall(getOrDeclareMovCondBr(M), {Cond});
              Builder.CreateUnreachable();
              BR->eraseFromParent();
              Changed = true;
              break;
            }
          }
        }
      }
    }

    if (UseArmLite && hasSoftFloatApiUses(M)) {
      linkAndInlineSoftFloat(M);
      Changed = true;
    }

    return Changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
  }
};

} // namespace

extern "C" ::llvm::PassPluginLibraryInfo LLVM_ATTRIBUTE_WEAK llvmGetPassPluginInfo() {
  return {
    LLVM_PLUGIN_API_VERSION, "MovOnlyPass", "v0.1",
    [](PassBuilder &PB) {
      PB.registerPipelineParsingCallback(
          [](StringRef Name, ModulePassManager &MPM,
             ArrayRef<PassBuilder::PipelineElement>) {
            if (Name == "mov-only" || Name == "aarch64-movlite-prepare") {
              MPM.addPass(MovOnlyPass());
              return true;
            }
            return false;
          });
    }
  };
}
