import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials

def leftInputCombination (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tailRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_tailColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v9_rank)) (_v11_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank))
    (_v12_tailPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) :=
  (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity.weightedLinearPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (fun (_v13_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((PSigma.fst _v10_decomposition) _v11_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v13_sourceIndex))) (fun (_v14_sourceIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst
    _v12_tailPosition) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v14_sourceIndex)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v12_tailPosition) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v14_sourceIndex))))))))

def rightInputCombination (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tailRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_tailColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v9_rank)) (_v11_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank))
    (_v12_tailPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) :=
  (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity.weightedLinearPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (fun (_v13_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((PSigma.fst (PSigma.snd _v10_decomposition)) _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_sourceIndex))) (fun
    (_v14_sourceIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v12_tailPosition) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v14_sourceIndex)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v12_tailPosition) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v14_sourceIndex))))))))

def preparedInputPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tailRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_tailColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner _v9_rank)) (_v11_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns)) :=
  (fun (_v12_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v13_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) => (leftInputCombination _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner
    _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) _v13_leftIndex)))) ((fun
    (_v14_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) => (rightInputCombination _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows
    _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) _v14_rightIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) _v12_input))))

theorem prepareBlockInputPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tailRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_tailColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner _v9_rank)) (_v11_inputFrame : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))) (_v12_inputEvidence :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout.InputFramePolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v11_inputFrame)) (_v13_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v9_rank)) (_v14_currentState : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) (_v15_oldEvidence :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) (PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))))) : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.FramePolynomials _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    (PSigma.snd _v14_currentState)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.inputCombinationGenerator
    _v3_rows _v4_inner _v5_columns _v9_rank _v6_tailRows _v7_tailInner _v8_tailColumns _v11_inputFrame _v13_term
    _v14_currentState)) (preparedInputPolynomials _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner
    _v8_tailColumns _v9_rank _v10_decomposition _v13_term)) :=
  (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.collectRegisterPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.inputCombinationGenerator _v3_rows _v4_inner _v5_columns
    _v9_rank _v6_tailRows _v7_tailInner _v8_tailColumns _v11_inputFrame _v13_term _v14_currentState) (preparedInputPolynomials
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition
    _v13_term) (fun (_v16_lowerInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (fun
    (_v17_currentCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v18_currentProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount)) => (fun
    (_v19_currentEmbedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v17_currentCount) (PSigma.fst _v14_currentState))) => (fun (_v20_embeddingEvidence :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) _v19_currentEmbedding)) => (xmlSumRec% ((fun (_v133_case :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns))))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.FramePolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumElim% ((fun (_v134_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) => ((fun (_v135_tailLeft : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) _v18_currentProgram (fun (_v136_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v137_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst
    _v137_blockPosition) (PSigma.snd _v137_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v136_factorIndex))) (fun
    (_v138_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => ((fun (_v139_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v4_inner)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v135_tailLeft)
    (PSigma.fst _v139_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd _v135_tailLeft) (PSigma.snd _v139_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v138_factorIndex))) (_v19_currentEmbedding
    ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) _v134_leftIndex)))) ((fun
    (_v140_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) => ((fun (_v141_tailRight : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v18_currentProgram (fun (_v142_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v143_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst
    _v143_blockPosition) (PSigma.snd _v143_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v142_factorIndex))) (fun
    (_v144_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((fun (_v145_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v141_tailRight) (PSigma.fst _v145_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd
    _v141_tailRight) (PSigma.snd _v145_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v144_factorIndex)))
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) _v140_rightIndex))))
    (_v133_case)) (fun (_v146_result : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (xmlSumElim% ((fun (_v147_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner))) => (leftInputCombination _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v13_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) _v147_leftIndex)))) ((fun
    (_v148_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) => (rightInputCombination _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows
    _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v13_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) _v148_rightIndex))))
    (_v133_case)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) _v16_lowerInput))
    ((fun (_v21_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner))) => ((fun (_v22_tailLeft : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => (And.intro (And.left
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.linearFormPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (fun (_v23_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((fun (_v24_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd
    (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v24_blockPosition)
    (PSigma.snd _v24_blockPosition))))))))))))))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v23_factorIndex))) (fun (_v25_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((fun (_v26_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd
    (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst _v26_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd _v26_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v25_factorIndex))) (_v19_currentEmbedding
    ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (fun (_v27_polynomial
    : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v27_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))) (fun (_v28_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v28_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) ((And.left _v12_inputEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (fun (_v29_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v29_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))) (_v15_oldEvidence
    ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))) (fun (_v30_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v30_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))
    (_v20_embeddingEvidence ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))))) (fun (_v31_output
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) _v18_currentProgram (fun (_v32_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v33_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v33_blockPosition)
    (PSigma.snd _v33_blockPosition))))))))))))))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v32_factorIndex))) (fun (_v34_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((fun (_v35_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd
    (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst _v35_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd _v35_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v34_factorIndex))) (_v19_currentEmbedding
    ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) _v18_currentProgram (fun (_v36_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v37_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v37_blockPosition)
    (PSigma.snd _v37_blockPosition))))))))))))))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v36_factorIndex))) (fun (_v38_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((fun (_v39_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd
    (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst _v39_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd _v39_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v38_factorIndex))) (_v19_currentEmbedding
    ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))))) ((PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) _v18_currentProgram (fun (_v40_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v41_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v41_blockPosition)
    (PSigma.snd _v41_blockPosition))))))))))))))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v40_factorIndex))) (fun (_v42_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((fun (_v43_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd
    (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst _v43_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd _v43_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v42_factorIndex))) (_v19_currentEmbedding
    ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))))) _v31_output))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (fun (_v44_sourcePosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v45_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v46_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v46_blockPosition)
    (PSigma.snd _v46_blockPosition))))))))))))))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v45_factorIndex))) _v44_sourcePosition))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v47_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v48_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst _v48_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd _v48_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v47_factorIndex)))
    _v44_sourcePosition))))) (leftInputCombination _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner
    _v8_tailColumns _v9_rank _v10_decomposition _v13_term _v22_tailLeft) ((And.right
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.linearFormPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (fun (_v49_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((fun (_v50_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd
    (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v50_blockPosition)
    (PSigma.snd _v50_blockPosition))))))))))))))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_factorIndex))) (fun (_v51_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => ((fun (_v52_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd
    (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst _v52_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd _v52_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v51_factorIndex))) (_v19_currentEmbedding
    ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (fun (_v53_polynomial
    : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v53_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))) (fun (_v54_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v54_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) ((And.left _v12_inputEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (fun (_v55_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v55_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))) (_v15_oldEvidence
    ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))) (fun (_v56_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v56_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))
    (_v20_embeddingEvidence ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))))) _v31_output)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.polynomialSumCongr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (fun (_v57_sourcePosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v58_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v59_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v59_blockPosition)
    (PSigma.snd _v59_blockPosition))))))))))))))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v58_factorIndex))) _v57_sourcePosition))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v60_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v61_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst _v61_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd _v61_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v60_factorIndex))) _v57_sourcePosition))))
    (fun (_v62_sourcePosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst _v10_decomposition) _v13_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v62_sourcePosition)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v62_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v62_sourcePosition)))))))) (fun
    (_v63_sourcePosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v64_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v65_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst _v65_blockPosition)
    (PSigma.snd _v65_blockPosition))))))))))))))))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v64_factorIndex))) _v63_sourcePosition)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst _v10_decomposition) _v13_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v66_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    ((fun (_v67_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst _v67_blockPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd _v67_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v66_factorIndex))) _v63_sourcePosition))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition))))))))))))))))) (fun (_v68_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v68_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst _v10_decomposition) _v13_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))))))))))))))) (fun (_v69_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v69_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst _v10_decomposition) _v13_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))
    (@Eq.ndrec _v1_F ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v9_rank _v10_decomposition)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))))))))))) (fun (_v70_scalar : _v1_F) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))))))))))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v70_scalar))) ((And.left _v12_inputEvidence)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))))))))))) ((PSigma.fst _v10_decomposition) _v13_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout.coefficientLeftLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition _v13_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v63_sourcePosition))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition))))))))))))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition))))))))))))))))) (fun (_v71_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v71_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition))))))))))))))))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))))))))))))))) (_v15_oldEvidence ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))))))))))))))))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))))))))))))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))))))))))))))))) (fun (_v72_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v72_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))))))))))))))))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition))))))))))))))))) (_v20_embeddingEvidence ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition))))))))))))))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition))))))))))) (fun
    (_v73_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v73_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))))))) (fun
    (_v74_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v74_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))))) ((And.right
    _v12_inputEvidence) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst
    _v22_tailLeft) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition))))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition))))))))))) (fun
    (_v75_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v75_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition))))))))))
    (_v15_oldEvidence ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition))))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))))))))) (fun
    (_v76_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v76_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition)))))))))))
    (_v20_embeddingEvidence ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst _v22_tailLeft)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v63_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) (PSigma.mk (PSigma.snd _v22_tailLeft) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v63_sourcePosition))))))))))))))))))))
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) _v21_leftIndex))))
    ((fun (_v77_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) => ((fun (_v78_tailRight : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner
    _v8_tailColumns)) => (And.intro (And.left
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.linearFormPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns) (fun (_v79_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => ((fun (_v80_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v19_currentEmbedding ((PSigma.fst
    (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst
    _v80_blockPosition) (PSigma.snd _v80_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v79_factorIndex))) (fun
    (_v81_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((fun (_v82_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst _v82_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd
    _v78_tailRight) (PSigma.snd _v82_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v81_factorIndex)))
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (fun (_v83_polynomial
    : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v83_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))) (fun (_v84_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v84_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) ((And.left _v12_inputEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (fun (_v85_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v85_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))) (_v15_oldEvidence
    ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))) (fun (_v86_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v86_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))
    (_v20_embeddingEvidence ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))))) (fun (_v87_output
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v18_currentProgram (fun (_v88_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v89_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst
    _v89_blockPosition) (PSigma.snd _v89_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v88_factorIndex))) (fun
    (_v90_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((fun (_v91_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst _v91_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd
    _v78_tailRight) (PSigma.snd _v91_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v90_factorIndex)))
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v18_currentProgram (fun (_v92_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v93_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst
    _v93_blockPosition) (PSigma.snd _v93_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v92_factorIndex))) (fun
    (_v94_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((fun (_v95_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst _v95_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd
    _v78_tailRight) (PSigma.snd _v95_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v94_factorIndex)))
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))))) ((PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.linearForm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v18_currentProgram (fun (_v96_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v97_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst
    _v97_blockPosition) (PSigma.snd _v97_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v96_factorIndex))) (fun
    (_v98_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((fun (_v99_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst _v99_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd
    _v78_tailRight) (PSigma.snd _v99_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v98_factorIndex)))
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))))) _v87_output))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (fun (_v100_sourcePosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v101_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v102_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst
    _v102_blockPosition) (PSigma.snd _v102_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v101_factorIndex)))
    _v100_sourcePosition)) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v103_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v104_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst _v104_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd
    _v78_tailRight) (PSigma.snd _v104_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v103_factorIndex)))
    _v100_sourcePosition))))) (rightInputCombination _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner
    _v8_tailColumns _v9_rank _v10_decomposition _v13_term _v78_tailRight) ((And.right
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.linearFormPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns) (fun (_v105_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => ((fun (_v106_blockPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v19_currentEmbedding ((PSigma.fst
    (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst
    _v106_blockPosition) (PSigma.snd _v106_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v105_factorIndex))) (fun
    (_v107_factorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => ((fun (_v108_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst _v108_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd
    _v78_tailRight) (PSigma.snd _v108_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v107_factorIndex)))
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (fun (_v109_polynomial
    : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v109_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))) (fun (_v110_polynomial
    : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v110_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) ((And.left _v12_inputEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (fun (_v111_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v111_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))) (_v15_oldEvidence
    ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))) (fun (_v112_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v112_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))
    (_v20_embeddingEvidence ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))))) _v87_output)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.polynomialSumCongr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (fun (_v113_sourcePosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v114_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v115_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst
    _v115_blockPosition) (PSigma.snd _v115_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v114_factorIndex)))
    _v113_sourcePosition)) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v116_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v117_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst _v117_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd
    _v78_tailRight) (PSigma.snd _v117_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v116_factorIndex)))
    _v113_sourcePosition)))) (fun (_v118_sourcePosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd _v10_decomposition))
    _v13_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v118_sourcePosition))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v118_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v118_sourcePosition)))))))) (fun
    (_v119_sourcePosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v120_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v121_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst
    _v121_blockPosition) (PSigma.snd _v121_blockPosition))))))))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v120_factorIndex)))
    _v119_sourcePosition)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd _v10_decomposition))
    _v13_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) ((fun (_v122_factorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => ((fun (_v123_blockPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst _v123_blockPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd
    _v78_tailRight) (PSigma.snd _v123_blockPosition))))))))))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v122_factorIndex)))
    _v119_sourcePosition)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition))))))))))))))))) (fun (_v124_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v124_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd _v10_decomposition))
    _v13_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))))))))))))))) (fun (_v125_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v125_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd _v10_decomposition))
    _v13_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition))))) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v9_rank _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))))))))))) (fun (_v126_scalar : _v1_F) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))))))))))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v126_scalar))) ((And.left _v12_inputEvidence)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))))))))))) ((PSigma.fst (PSigma.snd _v10_decomposition)) _v13_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout.coefficientRightLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition _v13_term ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v119_sourcePosition))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition))))))))))))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition))))))))))))))))) (fun (_v127_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v127_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition))))))))))))))))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))))))))))))))) (_v15_oldEvidence ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))))))))))))))))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))))))))))))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))))))))))))))))) (fun (_v128_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v128_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))))))))))))))))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition))))))))))))))))) (_v20_embeddingEvidence ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner _v5_columns _v9_rank
    _v13_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) (((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition))))))))))))))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition))))))))))) (fun
    (_v129_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v129_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)))))))))) (fun
    (_v130_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v130_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)))))))) ((And.right
    _v12_inputEvidence) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)))))))))))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition))))))))))) (fun
    (_v131_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v131_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v11_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition))))))))))
    (_v15_oldEvidence ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition))))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition))))))))))))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)))))))))))) (fun
    (_v132_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v132_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v17_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v18_currentProgram) (_v19_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v14_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v14_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v11_inputFrame)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition)))))))))))
    (_v20_embeddingEvidence ((PSigma.fst (PSigma.snd (PSigma.snd _v14_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v11_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst
    _v78_tailRight) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v119_sourcePosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd _v78_tailRight) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v119_sourcePosition))))))))))))))))))))
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns))
    _v77_rightIndex)))))))))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials

end
