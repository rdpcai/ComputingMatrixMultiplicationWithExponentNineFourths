import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms

abbrev FixedMatrixProgram (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v5_registers : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v6_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v2_rows _v3_inner _v4_columns) _v5_registers)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registers)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rows _v4_columns))))))

def coefficientValue (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v6_rank)) (_v8_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank))
    (_v9_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))) : _v1_F :=
  (xmlSumElim% ((fun (_v10_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v11_leftPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => ((PSigma.fst _v7_decomposition) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_leftPosition)))) ((fun
    (_v12_rightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((PSigma.fst (PSigma.snd _v7_decomposition)) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v12_rightPosition))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v10_input))))) ((fun (_v13_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    ((PSigma.fst (PSigma.snd (PSigma.snd _v7_decomposition))) _v8_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_output))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) _v9_position)))

def coefficientTable (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v6_rank)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))) :=
  (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.prependTable _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))) => ((fun
    (_v9_termAndPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))) => (coefficientValue _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_rank _v7_decomposition (PSigma.fst _v9_termAndPosition) (PSigma.snd
    _v9_termAndPosition))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))) _v8_index))))

def coefficientIndex (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank))
    (_v6_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))) (PSigma.mk _v5_term _v6_position)))

def inputCombinationGenerator (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_tailRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_inputFrame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))) (_v9_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) (_v10_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v8_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v10_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns)) :=
  (fun (_v11_lowerInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (fun
    (_v12_currentCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_currentProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v12_currentCount)) => (fun
    (_v14_currentEmbedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_currentCount) (PSigma.fst _v10_currentState))) => (xmlSumElim% ((fun (_v15_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) => ((fun (_v16_tailLeft : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_tailRows _v6_tailInner))
    => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v12_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) _v13_currentProgram (fun (_v17_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) =>
    ((fun (_v18_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_rows _v2_inner)) =>
    (_v14_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v10_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v8_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) ((coefficientIndex
    _v1_rows _v2_inner _v3_columns _v4_rank _v9_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner))) (PSigma.mk (PSigma.fst _v18_blockPosition)
    (PSigma.snd _v18_blockPosition))))))))))))))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v1_rows _v2_inner)) _v17_factorIndex))) (fun (_v19_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) => ((fun (_v20_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_rows _v2_inner)) => (_v14_currentEmbedding ((PSigma.fst (PSigma.snd
    (PSigma.snd _v10_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v8_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v1_rows))) (PSigma.mk (PSigma.fst _v16_tailLeft)
    (PSigma.fst _v20_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailInner _v2_inner))) (PSigma.mk (PSigma.snd _v16_tailLeft) (PSigma.snd _v20_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows _v2_inner)) _v19_factorIndex))) (_v14_currentEmbedding
    ((PSigma.fst (PSigma.snd (PSigma.snd _v10_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v8_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v6_tailInner)) _v15_leftIndex)))) ((fun
    (_v21_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) => ((fun (_v22_tailRight : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailInner
    _v7_tailColumns)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v12_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns) _v13_currentProgram (fun (_v23_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns)))
    => ((fun (_v24_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_inner _v3_columns)) =>
    (_v14_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v10_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v8_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) ((coefficientIndex
    _v1_rows _v2_inner _v3_columns _v4_rank _v9_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_inner _v3_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns))) (PSigma.mk (PSigma.fst
    _v24_blockPosition) (PSigma.snd _v24_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns)) _v23_factorIndex))) (fun
    (_v25_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_inner _v3_columns))) => ((fun (_v26_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_inner
    _v3_columns)) => (_v14_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v10_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v8_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailInner _v2_inner))) (PSigma.mk (PSigma.fst
    _v22_tailRight) (PSigma.fst _v26_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailColumns _v3_columns))) (PSigma.mk (PSigma.snd
    _v22_tailRight) (PSigma.snd _v26_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v2_inner _v3_columns)) _v25_factorIndex)))
    (_v14_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v10_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v8_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailInner _v7_tailColumns)) _v21_rightIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) _v11_lowerInput)))))))

def outputAccumulationGenerator (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_tailRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_lowerProgram : (FixedMatrixProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))) _v5_tailRows _v6_tailInner
    _v7_tailColumns)) (_v9_inputFrame : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))) (_v10_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) (_v11_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) (_v12_prepared :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v11_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) (_v13_spliced :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v12_prepared) (PSigma.fst
    _v8_lowerProgram))) : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterGenerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v13_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) :=
  (fun (_v14_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns)))) => (fun (_v15_currentCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v16_currentProgram : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v15_currentCount)) => (fun
    (_v17_currentEmbedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v15_currentCount) (PSigma.fst _v13_spliced))) => ((fun (_v18_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))) => ((fun (_v19_rowPair : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_tailRows
    _v1_rows)) => ((fun (_v20_columnPair : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailColumns _v3_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) _v15_currentCount _v16_currentProgram
    (_v17_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v13_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v12_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v11_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) ((coefficientIndex
    _v1_rows _v2_inner _v3_columns _v4_rank _v10_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_rows _v3_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v1_rows
    _v3_columns))) (PSigma.mk (PSigma.snd _v19_rowPair) (PSigma.snd _v20_columnPair))))))))))))))) (_v17_currentEmbedding
    ((PSigma.snd (PSigma.snd (PSigma.snd _v13_spliced))) ((PSigma.snd (PSigma.snd _v8_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows _v7_tailColumns))) (PSigma.mk (PSigma.fst
    _v19_rowPair) (PSigma.fst _v20_columnPair)))))) (_v17_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v13_spliced)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v12_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_currentState)))
    _v14_output)))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailColumns _v3_columns))
    (PSigma.snd _v18_position)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v5_tailRows
    _v1_rows)) (PSigma.fst _v18_position)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailColumns _v3_columns))) _v14_output))))))

def extendMatrixTerm (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_tailRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_lowerProgram : (FixedMatrixProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))) _v5_tailRows _v6_tailInner
    _v7_tailColumns)) (_v9_inputFrame : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))) (_v10_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) (_v11_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) :=
  ((fun (_v12_prepared : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v11_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => ((fun
    (_v13_spliced : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v12_prepared) (PSigma.fst
    _v8_lowerProgram))) => ((fun (_v14_outputFrame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v13_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v14_outputFrame) (PSigma.fst
    (PSigma.snd _v14_outputFrame)) (fun (_v15_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v14_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v13_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v12_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v11_currentState))) _v15_oldIndex))))) (PSigma.snd (PSigma.snd (PSigma.snd _v14_outputFrame)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v13_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst (PSigma.snd _v13_spliced))
    (outputAccumulationGenerator _v1_rows _v2_inner _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns
    _v8_lowerProgram _v9_inputFrame _v10_term _v11_currentState _v12_prepared _v13_spliced))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v12_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    _v8_lowerProgram) (fun (_v16_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v12_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v11_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    (_v16_constantIndex))))))) (fun (_v17_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns))) => (xmlSumElim%
    ((fun (_v18_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_tailRows _v6_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v12_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v5_tailRows _v6_tailInner))) (PSigma.mk (PSigma.fst _v18_leftPosition) (PSigma.snd _v18_leftPosition))))))))) ((fun
    (_v19_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailInner _v7_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v12_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v6_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v7_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v6_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v7_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailInner _v7_tailColumns))) (PSigma.mk (PSigma.fst _v19_rightPosition) (PSigma.snd _v19_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v5_tailRows _v6_tailInner _v7_tailColumns))
    _v17_subInput)))) (PSigma.fst (PSigma.snd _v12_prepared)) (PSigma.fst (PSigma.snd _v8_lowerProgram)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v11_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v5_tailRows _v6_tailInner _v7_tailColumns) (PSigma.fst
    (PSigma.snd _v11_currentState)) (inputCombinationGenerator _v1_rows _v2_inner _v3_columns _v4_rank _v5_tailRows _v6_tailInner
    _v7_tailColumns _v9_inputFrame _v10_term _v11_currentState)))

def initializeBlockInputs (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inputs :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame _v1_constants _v2_inputs
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs)) :=
  (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters _v1_constants _v2_inputs
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs) (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v1_constants _v2_inputs) (fun
    (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_constants
    _v2_inputs))) => (fun (_v4_hostCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v5_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants _v2_inputs _v4_hostCount)) => (fun
    (_v6_embed : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_hostCount) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (xmlSumElim% ((fun (_v7_literal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_constants)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v1_constants _v2_inputs _v4_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v1_constants _v2_inputs _v4_hostCount
    _v5_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.literal _v1_constants _v2_inputs _v4_hostCount)
    _v7_literal)))) ((fun (_v8_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_inputs)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.emitRegister _v1_constants _v2_inputs _v4_hostCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.startFrame _v1_constants _v2_inputs _v4_hostCount
    _v5_program) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v1_constants _v2_inputs _v4_hostCount)
    _v8_input)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit _v1_constants _v2_inputs _v3_index))))))))

def makeFixedMatrixProgram (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_registers : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_program : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v1_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v2_rows _v3_inner _v4_columns) _v5_registers)) (_v7_outputs :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registers)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rows _v4_columns))) : (FixedMatrixProgram _v1_constants _v2_rows
    _v3_inner _v4_columns) :=
  (PSigma.mk _v5_registers (PSigma.mk _v6_program _v7_outputs))

def extendMatrixProgram (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_tailRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_lowerProgram : (FixedMatrixProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))) _v5_tailRows _v6_tailInner
    _v7_tailColumns)) : (FixedMatrixProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) :=
  ((fun (_v9_inputFrame : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))) => ((fun (_v10_final :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => (makeFixedMatrixProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns) (PSigma.fst
    _v10_final) (PSigma.fst (PSigma.snd _v10_final)) (PSigma.snd (PSigma.snd (PSigma.snd _v10_final)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))) _v4_rank (fun (_v11_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rank)) => (fun (_v12_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => (extendMatrixTerm _v1_rows _v2_inner
    _v3_columns _v4_rank _v5_tailRows _v6_tailInner _v7_tailColumns _v8_lowerProgram _v9_inputFrame _v11_term _v12_currentState)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (PSigma.fst _v9_inputFrame) (PSigma.fst
    (PSigma.snd _v9_inputFrame)) (fun (_v13_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v9_inputFrame))) => _v13_register) (fun (_v14_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v9_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailInner _v2_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns)))))))))))))
    (initializeBlockInputs (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows _v2_inner _v3_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_tailRows
    _v1_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailInner _v2_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailColumns _v3_columns))))

def unitMatrixProgram (_v1_constants : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (FixedMatrixProgram _v1_constants
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (makeFixedMatrixProgram _v1_constants (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v1_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v1_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v1_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v1_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input
    _v1_constants (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.input _v1_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate.mul _v1_constants
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v2_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))

def powerMatrixProgram (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (FixedMatrixProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v1_rows _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v5_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v5_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v5_exponent)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (FixedMatrixProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v1_rows _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v6_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v6_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v6_bound))) (unitMatrixProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))) (fun (_v7_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_induction : (FixedMatrixProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v1_rows
    _v2_inner _v3_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_columns _v7_previous))) => (extendMatrixProgram
    _v1_rows _v2_inner _v3_columns _v4_rank (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_rows _v7_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_inner _v7_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_columns _v7_previous) _v8_induction))) _v5_exponent)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms

end
