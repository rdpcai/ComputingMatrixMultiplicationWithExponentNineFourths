import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing

def prependTable (_v1_Element : Type) (_v2_tailCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_head : _v1_Element)
    (_v4_tail : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_Element _v2_tailCount)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_Element (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_tailCount)) :=
  (fun (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_tailCount))) => (xmlSumElim% ((fun (_v6_zeroCase : Unit) => _v3_head)) ((fun (_v7_successorCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_tailCount)) => (_v4_tail _v7_successorCase)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_tailCount)
    _v5_index))))

abbrev RegisterFrame (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_oldCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_outputs : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v5_registers : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v5_registers)) => (PSigma (fun
    (_v7_oldMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_registers) _v3_oldCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registers) _v4_outputs)))))))

abbrev RegisterGenerator (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_oldCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_size
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (∀ (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_size)), (∀ (_v6_currentCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v7_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v6_currentCount)), (∀
    (_v8_embed : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_currentCount) _v3_oldCount)), (RegisterFrame _v1_constants _v2_inputs _v6_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))

def makeFrame (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_oldCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_outputs : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_registers :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v5_registers)) (_v7_oldMap :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registers)
    _v3_oldCount)) (_v8_localMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registers) _v4_outputs)) : (RegisterFrame _v1_constants _v2_inputs
    _v3_oldCount _v4_outputs) :=
  (PSigma.mk _v5_registers (PSigma.mk _v6_program (PSigma.mk _v7_oldMap _v8_localMap)))

def weightedAdd (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_host
    : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v3_hostCount))
    (_v5_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) (_v6_operand :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) (_v7_accumulator :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) : (RegisterFrame _v1_constants _v2_inputs _v3_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_hostCount)) (PSigma.mk ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v1_constants
    _v2_inputs) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_hostCount)
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v1_constants _v2_inputs) _v3_hostCount _v4_host
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v1_constants _v2_inputs _v3_hostCount) _v5_coefficient
    _v6_operand)) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v1_constants _v2_inputs
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_hostCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v3_hostCount) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_hostCount _v7_accumulator))) (PSigma.mk (fun
    (_v8_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_hostCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v3_hostCount _v8_oldIndex))) (fun (_v9_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_hostCount))))))

def linearForm (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_terms : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_host :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v3_hostCount))
    (_v6_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_hostCount) _v4_terms)) (_v7_operands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v4_terms)) (_v8_zeroRegister :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) : (RegisterFrame _v1_constants _v2_inputs _v3_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v10_coefficientArray : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v9_bound)), (∀ (_v11_operandArray :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    _v9_bound)), (RegisterFrame _v1_constants _v2_inputs _v3_hostCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v12_coefficientArray :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v13_operandArray :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk _v3_hostCount (PSigma.mk _v5_host (PSigma.mk (fun
    (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) => _v14_index) (fun (_v15_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v8_zeroRegister)))))) (fun (_v16_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v19_tailAction : (∀ (_v17_coefficientArray :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    _v16_previous)), (∀ (_v18_operandArray : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v16_previous)), (RegisterFrame _v1_constants _v2_inputs
    _v3_hostCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v20_coefficientArray :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))) => (fun (_v21_operandArray :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))) => ((fun (_v22_tailFrame : (RegisterFrame
    _v1_constants _v2_inputs _v3_hostCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((fun (_v23_headFrame : (RegisterFrame _v1_constants _v2_inputs
    (PSigma.fst _v22_tailFrame) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (makeFrame _v1_constants _v2_inputs _v3_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v23_headFrame) (PSigma.fst (PSigma.snd _v23_headFrame)) (fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_hostCount)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v23_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v22_tailFrame))) _v24_index))) (PSigma.snd (PSigma.snd (PSigma.snd _v23_headFrame))))) (weightedAdd _v1_constants _v2_inputs
    (PSigma.fst _v22_tailFrame) (PSigma.fst (PSigma.snd _v22_tailFrame)) ((PSigma.fst (PSigma.snd (PSigma.snd _v22_tailFrame)))
    (_v20_coefficientArray (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v22_tailFrame))) (_v21_operandArray (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v22_tailFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v19_tailAction (fun (_v25_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v20_coefficientArray
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v25_tailIndex))) (fun (_v26_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v21_operandArray
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v26_tailIndex))))))))) _v4_terms) _v6_coefficients
    _v7_operands)

def startFrame (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_host
    : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v3_hostCount)) :
    (RegisterFrame _v1_constants _v2_inputs _v3_hostCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) :=
  (PSigma.mk _v3_hostCount (PSigma.mk _v4_host (PSigma.mk (fun (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_hostCount)) => _v5_index) (fun (_v6_empty : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v6_empty)))))

def collectRegisters (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_size
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_host :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v3_hostCount)) (_v6_generate :
    (RegisterGenerator _v1_constants _v2_inputs _v3_hostCount _v4_size)) : (RegisterFrame _v1_constants _v2_inputs _v3_hostCount
    _v4_size) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v8_rowGenerator : (RegisterGenerator _v1_constants _v2_inputs _v3_hostCount _v7_bound)), (RegisterFrame _v1_constants
    _v2_inputs _v3_hostCount _v7_bound))) (fun (_v9_rowGenerator : (RegisterGenerator _v1_constants _v2_inputs _v3_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (startFrame _v1_constants _v2_inputs _v3_hostCount _v5_host)) (fun
    (_v10_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_tailAction : (∀ (_v11_rowGenerator :
    (RegisterGenerator _v1_constants _v2_inputs _v3_hostCount _v10_previous)), (RegisterFrame _v1_constants _v2_inputs
    _v3_hostCount _v10_previous))) => (fun (_v13_rowGenerator : (RegisterGenerator _v1_constants _v2_inputs _v3_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous))) => ((fun (_v14_tailFrame : (RegisterFrame
    _v1_constants _v2_inputs _v3_hostCount _v10_previous)) => ((fun (_v15_headFrame : (RegisterFrame _v1_constants _v2_inputs
    (PSigma.fst _v14_tailFrame) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (makeFrame _v1_constants _v2_inputs _v3_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previous) (PSigma.fst _v15_headFrame) (PSigma.fst (PSigma.snd
    _v15_headFrame)) (fun (_v16_oldSlot : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v15_headFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v14_tailFrame))) _v16_oldSlot))) (prependTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v15_headFrame)) _v10_previous ((PSigma.snd (PSigma.snd
    (PSigma.snd _v15_headFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v17_tailSlot :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v15_headFrame)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v14_tailFrame))) _v17_tailSlot)))))) (_v13_rowGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v10_previous) (PSigma.fst _v14_tailFrame) (PSigma.fst (PSigma.snd
    _v14_tailFrame)) (PSigma.fst (PSigma.snd (PSigma.snd _v14_tailFrame)))))) (_v12_tailAction (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previous)) => (_v13_rowGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previous _v18_index)))))))) _v4_size) _v6_generate)

def aliasRegister (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_oldCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_outputs : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_frame : (RegisterFrame _v1_constants _v2_inputs
    _v3_oldCount _v4_outputs)) (_v6_alias : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v5_frame))) :
    (RegisterFrame _v1_constants _v2_inputs _v3_oldCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_outputs)) :=
  (PSigma.mk (PSigma.fst _v5_frame) (PSigma.mk (PSigma.fst (PSigma.snd _v5_frame)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    _v5_frame))) (prependTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v5_frame)) _v4_outputs _v6_alias
    (PSigma.snd (PSigma.snd (PSigma.snd _v5_frame)))))))

def emitRegister (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_oldCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_outputs : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_frame : (RegisterFrame _v1_constants _v2_inputs
    _v3_oldCount _v4_outputs)) (_v6_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v1_constants _v2_inputs
    (PSigma.fst _v5_frame))) : (RegisterFrame _v1_constants _v2_inputs _v3_oldCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_outputs)) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v5_frame)) (PSigma.mk
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v1_constants _v2_inputs) (PSigma.fst _v5_frame)
    (PSigma.fst (PSigma.snd _v5_frame)) _v6_gate) (PSigma.mk (fun (_v7_oldIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_oldCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (PSigma.fst _v5_frame) ((PSigma.fst (PSigma.snd (PSigma.snd _v5_frame))) _v7_oldIndex))) (prependTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v5_frame))) _v4_outputs (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v5_frame)) (fun (_v8_localIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_outputs)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (PSigma.fst _v5_frame) ((PSigma.snd (PSigma.snd (PSigma.snd _v5_frame))) _v8_localIndex)))))))

def spliceGate (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_templateConstants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_templateInputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_templateCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_constantMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_hostCount) _v4_templateConstants)) (_v8_inputMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v5_templateInputs)) (_v9_frame : (RegisterFrame
    _v1_constants _v2_inputs _v3_hostCount _v6_templateCount)) (_v10_templateGate :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v4_templateConstants _v5_templateInputs _v6_templateCount)) :
    (RegisterFrame _v1_constants _v2_inputs _v3_hostCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_templateCount)) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.dttRec_Gate _v4_templateConstants _v5_templateInputs _v6_templateCount
    (fun (_v11_caseGate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v4_templateConstants _v5_templateInputs
    _v6_templateCount)) => (RegisterFrame _v1_constants _v2_inputs _v3_hostCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_templateCount))) (fun (_v12_literal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_templateConstants)) => (aliasRegister _v1_constants _v2_inputs
    _v3_hostCount _v6_templateCount _v9_frame ((PSigma.fst (PSigma.snd (PSigma.snd _v9_frame))) (_v7_constantMap _v12_literal))))
    (fun (_v13_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_templateInputs)) => (aliasRegister _v1_constants
    _v2_inputs _v3_hostCount _v6_templateCount _v9_frame ((PSigma.fst (PSigma.snd (PSigma.snd _v9_frame))) (_v8_inputMap
    _v13_input)))) (fun (_v14_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => (fun (_v15_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => (emitRegister _v1_constants _v2_inputs _v3_hostCount
    _v6_templateCount _v9_frame ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.add _v1_constants _v2_inputs
    (PSigma.fst _v9_frame)) ((PSigma.snd (PSigma.snd (PSigma.snd _v9_frame))) _v14_left) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_frame))) _v15_right))))) (fun (_v16_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => (fun
    (_v17_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) => (emitRegister _v1_constants _v2_inputs
    _v3_hostCount _v6_templateCount _v9_frame ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.sub _v1_constants
    _v2_inputs (PSigma.fst _v9_frame)) ((PSigma.snd (PSigma.snd (PSigma.snd _v9_frame))) _v16_left) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_frame))) _v17_right))))) (fun (_v18_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_templateCount)) => (fun (_v19_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_templateCount)) =>
    (emitRegister _v1_constants _v2_inputs _v3_hostCount _v6_templateCount _v9_frame
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v1_constants _v2_inputs (PSigma.fst _v9_frame)) ((PSigma.snd
    (PSigma.snd (PSigma.snd _v9_frame))) _v18_left) ((PSigma.snd (PSigma.snd (PSigma.snd _v9_frame))) _v19_right)))))
    _v10_templateGate)

def spliceProgram (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_templateConstants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_templateInputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_templateCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_constantMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_hostCount) _v4_templateConstants)) (_v8_inputMap : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount) _v5_templateInputs)) (_v9_host :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v3_hostCount)) (_v10_template
    : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v4_templateConstants _v5_templateInputs
    _v6_templateCount)) : (RegisterFrame _v1_constants _v2_inputs _v3_hostCount _v6_templateCount) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.rec _v4_templateConstants _v5_templateInputs (fun
    (_v11_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v4_templateConstants _v5_templateInputs _v11_bound)) =>
    (RegisterFrame _v1_constants _v2_inputs _v3_hostCount _v11_bound)) (PSigma.mk _v3_hostCount (PSigma.mk _v9_host (PSigma.mk
    (fun (_v13_hostIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)) => _v13_hostIndex) (fun
    (_v14_emptyIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_hostCount)
    _v14_emptyIndex))))) (fun (_v15_previousCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v16_previous :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v4_templateConstants _v5_templateInputs
    _v15_previousCount)) => (fun (_v17_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v4_templateConstants
    _v5_templateInputs _v15_previousCount)) => (fun (_v18_prefix : (RegisterFrame _v1_constants _v2_inputs _v3_hostCount
    _v15_previousCount)) => (spliceGate _v1_constants _v2_inputs _v3_hostCount _v4_templateConstants _v5_templateInputs
    _v15_previousCount _v7_constantMap _v8_inputMap _v18_prefix _v17_gate))))) _v6_templateCount _v10_template)

def foldIndices (_v1_State : Type) (_v2_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_step : (∀ (_v3_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_size)), (∀ (_v4_state : _v1_State), _v1_State))) (_v6_initial :
    _v1_State) : _v1_State :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v10_currentStep : (∀ (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_bound)), (∀ (_v9_state :
    _v1_State), _v1_State))), (∀ (_v11_currentInitial : _v1_State), _v1_State))) (fun (_v14_currentStep : (∀ (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (∀ (_v13_state :
    _v1_State), _v1_State))) => (fun (_v15_currentInitial : _v1_State) => _v15_currentInitial)) (fun (_v16_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v21_tailAction : (∀ (_v19_currentStep : (∀ (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)), (∀ (_v18_state : _v1_State), _v1_State))), (∀
    (_v20_currentInitial : _v1_State), _v1_State))) => (fun (_v24_currentStep : (∀ (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))), (∀
    (_v23_state : _v1_State), _v1_State))) => (fun (_v25_currentInitial : _v1_State) => (_v24_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous) (_v21_tailAction (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v24_currentStep
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v26_index))) _v25_currentInitial)))))) _v2_size)
    _v5_step _v6_initial)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing

end
