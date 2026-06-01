// MovOnlyPass — x86 兼容路径保留 @__mov_* helper；ARM 目标直接展开算术/比较并使用 arm-lite 调度循环模型
// 设计见仓库顶层 docs/DESIGN.md

#include "ArmLiteISA.h"
#include "llvm/ADT/ArrayRef.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/TargetParser/Triple.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/DataLayout.h"
#include "llvm/IR/DerivedTypes.h"
#include "llvm/IR/InstIterator.h"
#include "llvm/IR/InlineAsm.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/ErrorHandling.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Transforms/Utils/Local.h"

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

static bool hasUnsupportedType(Type *T) {
  if (T->isFloatingPointTy() || T->isVectorTy())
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

    for (Function &F : M) {
      if (F.isDeclaration())
        continue;

      for (Instruction &I : instructions(F)) {
        if (hasUnsupportedType(I.getType()))
          failUnsupported(I, "floating-point and vector values are outside v1");
        for (Value *Op : I.operands())
          if (hasUnsupportedType(Op->getType()))
            failUnsupported(I, "floating-point and vector operands are outside v1");
        if (isa<AtomicRMWInst>(I) || isa<AtomicCmpXchgInst>(I) || isa<FenceInst>(I))
          failUnsupported(I, "atomic operations are outside v1");
        if (auto *CB = dyn_cast<CallBase>(&I)) {
          if (isa<InlineAsm>(CB->getCalledOperand()))
            failUnsupported(I, "inline asm is outside v1");
          if (!CB->getCalledFunction() && !isa<InlineAsm>(CB->getCalledOperand()))
            failUnsupported(I, "indirect calls/function pointers are outside v1");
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

          if (BinaryOperator *BO = dyn_cast<BinaryOperator>(&I)) {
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
