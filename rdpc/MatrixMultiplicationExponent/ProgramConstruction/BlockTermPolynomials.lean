import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSubmatrixPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials

def rankOutputContribution (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tailRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_tailColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner _v9_rank)) (_v11_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) (_v12_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns)))) : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) :=
  ((fun (_v13_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => ((fun (_v14_rowPair
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => ((fun (_v15_columnPair :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity.rankContribution _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v3_rows _v4_inner _v5_columns _v9_rank
    _v7_tailInner _v10_decomposition (PSigma.mk (PSigma.snd _v14_rowPair) (PSigma.snd _v15_columnPair)) (fun (_v16_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v17_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) (PSigma.mk (PSigma.fst (show (PSigma
    (fun (_v18_pairComponent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_tailRows)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner))) from (PSigma.mk (PSigma.fst _v14_rowPair) _v16_tailInner)))
    (PSigma.fst _v17_leftPosition))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.snd (show (PSigma (fun (_v19_pairComponent :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_tailRows)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_tailInner))) from (PSigma.mk (PSigma.fst _v14_rowPair) _v16_tailInner))) (PSigma.snd _v17_leftPosition))))))) (fun
    (_v20_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v21_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) (PSigma.mk (PSigma.fst (show (PSigma
    (fun (_v22_pairComponent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_tailColumns))) from (PSigma.mk _v20_tailInner (PSigma.fst
    _v15_columnPair)))) (PSigma.fst _v21_rightPosition))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) (PSigma.mk (PSigma.snd (show
    (PSigma (fun (_v23_pairComponent : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_tailColumns))) from (PSigma.mk _v20_tailInner (PSigma.fst
    _v15_columnPair)))) (PSigma.snd _v21_rightPosition))))))) _v11_term)) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) (PSigma.snd _v13_position))))
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) (PSigma.fst
    _v13_position)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) _v12_output))

theorem extendTermPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tailRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_tailColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner _v9_rank)) (_v11_lowerProgram :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.FixedMatrixProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))) _v6_tailRows _v7_tailInner
    _v8_tailColumns)) (_v12_lowerCorrect :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.FixedMatrixCorrect _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))) _v6_tailRows _v7_tailInner
    _v8_tailColumns (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v9_rank _v10_decomposition) _v11_lowerProgram)) (_v13_inputFrame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))) (_v14_inputEvidence :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout.InputFramePolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v13_inputFrame)) (_v15_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v9_rank)) (_v16_currentState : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) (_v17_preserves :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) (PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))))) : (And (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v3_rows _v4_inner _v5_columns _v9_rank
    _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v15_term _v16_currentState))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v3_rows _v4_inner _v5_columns _v9_rank
    _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v15_term _v16_currentState))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v3_rows _v4_inner _v5_columns _v9_rank
    _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v15_term _v16_currentState)))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v3_rows
    _v4_inner _v5_columns _v9_rank _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v15_term
    _v16_currentState))))) ((∀ (_v18_outputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))),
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v3_rows _v4_inner _v5_columns _v9_rank
    _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v15_term _v16_currentState))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v3_rows _v4_inner _v5_columns _v9_rank
    _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v15_term _v16_currentState)))) ((PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v3_rows
    _v4_inner _v5_columns _v9_rank _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v15_term
    _v16_currentState)))) _v18_outputIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (rankOutputContribution _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term
    _v18_outputIndex) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v18_outputIndex))))) : Prop)) :=
  ((fun (_v19_prepared : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (fun
    (_v20_preparedProof : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.FramePolynomials _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) _v19_prepared
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.preparedInputPolynomials _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term))) => ((fun
    (_v21_spliced : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared) (PSigma.fst
    _v11_lowerProgram))) => (fun (_v25_spliceProof : (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) (PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced)))) ((∀ (_v22_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_tailRows)), ((∀ (_v23_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_tailColumns)),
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk _v22_tailRow
    _v23_tailColumn))))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term (PSigma.mk _v22_tailRow
    _v24_index)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term (PSigma.mk
    _v24_index _v23_tailColumn))))))) : Prop)) : Prop))) => ((fun (_v26_outputFrame :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (fun (_v28_outputProof :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.FramePolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v26_outputFrame (fun (_v27_outputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns)))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (rankOutputContribution _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term
    _v27_outputIndex) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v27_outputIndex)))))) => ((fun (_v37_typedResult : (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame) (PSigma.fst
    (PSigma.snd _v26_outputFrame)) (fun (_v29_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v29_oldIndex))))) (PSigma.snd (PSigma.snd (PSigma.snd _v26_outputFrame)))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame) (PSigma.fst
    (PSigma.snd _v26_outputFrame)) (fun (_v30_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v30_oldIndex))))) (PSigma.snd (PSigma.snd (PSigma.snd _v26_outputFrame)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame) (PSigma.fst
    (PSigma.snd _v26_outputFrame)) (fun (_v31_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v31_oldIndex))))) (PSigma.snd (PSigma.snd (PSigma.snd _v26_outputFrame))))))) (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame) (PSigma.fst
    (PSigma.snd _v26_outputFrame)) (fun (_v32_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v32_oldIndex))))) (PSigma.snd (PSigma.snd (PSigma.snd _v26_outputFrame)))))))) ((∀ (_v33_outputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns)))), (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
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
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame) (PSigma.fst
    (PSigma.snd _v26_outputFrame)) (fun (_v34_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v34_oldIndex))))) (PSigma.snd (PSigma.snd (PSigma.snd _v26_outputFrame)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame) (PSigma.fst
    (PSigma.snd _v26_outputFrame)) (fun (_v35_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v35_oldIndex))))) (PSigma.snd (PSigma.snd (PSigma.snd _v26_outputFrame))))))) ((PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame) (PSigma.fst
    (PSigma.snd _v26_outputFrame)) (fun (_v36_oldIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v36_oldIndex))))) (PSigma.snd (PSigma.snd (PSigma.snd _v26_outputFrame))))))) _v33_outputIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (rankOutputContribution _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term
    _v33_outputIndex) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v33_outputIndex))))) : Prop))) => _v37_typedResult) (And.intro (fun (_v38_oldIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v13_inputFrame))) => (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v38_oldIndex)) (fun (_v39_nextValue : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) _v38_oldIndex))))) _v39_nextValue)) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) _v38_oldIndex))) (fun (_v40_nextValue :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) _v38_oldIndex))))) _v40_nextValue)) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v38_oldIndex)))) (fun (_v41_nextValue : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v26_outputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v26_outputFrame))) ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) _v38_oldIndex))))) _v41_nextValue)) ((And.left _v28_outputProof)
    ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v16_currentState))) _v38_oldIndex))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) _v38_oldIndex))) ((And.left _v25_spliceProof)
    ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState)))
    _v38_oldIndex)))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) _v38_oldIndex)) ((And.left _v20_preparedProof) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState)))
    _v38_oldIndex))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) _v38_oldIndex) (_v17_preserves
    _v38_oldIndex))) (And.right _v28_outputProof)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst (PSigma.snd _v21_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v3_rows _v4_inner
    _v5_columns _v9_rank _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v15_term _v16_currentState
    _v19_prepared _v21_spliced))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.collectRegisterPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.outputAccumulationGenerator _v3_rows _v4_inner
    _v5_columns _v9_rank _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v15_term _v16_currentState
    _v19_prepared _v21_spliced) (fun (_v42_outputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (rankOutputContribution _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term
    _v42_outputIndex) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v42_outputIndex)))) (fun (_v43_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (fun (_v44_currentCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v45_currentProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount)) => (fun
    (_v46_currentEmbedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v44_currentCount) (PSigma.fst _v21_spliced))) => (fun (_v47_embeddingProof :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) _v46_currentEmbedding)) => ((fun (_v48_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => ((fun (_v49_rowPair :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => ((fun (_v50_columnPair :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns)) => ((fun (_v53_typedResult :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.FramePolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount _v45_currentProgram
    (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (_v46_currentEmbedding
    ((PSigma.snd (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState)))
    _v43_output))))) (fun (_v51_localOutput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v10_decomposition))) _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term (PSigma.mk (PSigma.fst
    _v49_rowPair) _v52_index)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term
    (PSigma.mk _v52_index (PSigma.fst _v50_columnPair)))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))))) => _v53_typedResult) (And.intro (And.left
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.weightedAddPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (_v46_currentEmbedding
    ((PSigma.snd (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState)))
    _v43_output)))))) (fun (_v54_localOutput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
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
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount _v45_currentProgram
    (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (_v46_currentEmbedding
    ((PSigma.snd (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState)))
    _v43_output)))))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount _v45_currentProgram
    (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (_v46_currentEmbedding
    ((PSigma.snd (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState)))
    _v43_output)))))))) ((PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.weightedAdd
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount _v45_currentProgram
    (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (_v46_currentEmbedding
    ((PSigma.snd (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState)))
    _v43_output)))))))) _v54_localOutput)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.snd (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v10_decomposition))) _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v55_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term (PSigma.mk (PSigma.fst
    _v49_rowPair) _v55_index)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term
    (PSigma.mk _v55_index (PSigma.fst _v50_columnPair)))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output))) ((And.right
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.weightedAddPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (_v46_currentEmbedding
    ((PSigma.snd (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState)))
    _v43_output)))))) _v54_localOutput) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.snd (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v10_decomposition))) _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v56_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term (PSigma.mk (PSigma.fst
    _v49_rowPair) _v56_index)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term
    (PSigma.mk _v56_index (PSigma.fst _v50_columnPair)))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output))))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v10_decomposition))) _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.snd (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair))))))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v57_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term (PSigma.mk (PSigma.fst
    _v49_rowPair) _v57_index)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term
    (PSigma.mk _v57_index (PSigma.fst _v50_columnPair)))))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (fun (_v58_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v58_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v10_decomposition))) _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))))) (fun (_v59_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v59_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v10_decomposition))) _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))) (fun (_v60_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v60_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v10_decomposition))) _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))) (fun (_v61_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v61_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v10_decomposition))) _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex
    _v3_rows _v4_inner _v5_columns _v9_rank _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))) (fun (_v62_coefficientValue : _v1_F)
    => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v62_coefficientValue))) ((And.left
    _v14_inputEvidence) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientIndex _v3_rows _v4_inner
    _v5_columns _v9_rank _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v10_decomposition))) _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout.coefficientOutputLookup _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition _v15_term (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))) (fun (_v63_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v63_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))) (_v17_preserves ((PSigma.snd
    (PSigma.snd (PSigma.snd _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))))) (fun (_v64_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v64_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))) ((And.left _v20_preparedProof)
    ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (fun (_v65_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v65_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))))) ((And.left _v25_spliceProof)
    ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd
    (PSigma.snd (PSigma.snd _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))))))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))))))) (fun (_v66_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v66_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair)))))))))))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))) (_v47_embeddingProof
    ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    _v15_term (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) (PSigma.mk (PSigma.snd _v49_rowPair) (PSigma.snd _v50_columnPair))))))))))))))))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))) (fun (_v67_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v67_polynomial
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v68_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term (PSigma.mk (PSigma.fst
    _v49_rowPair) _v68_index)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term
    (PSigma.mk _v68_index (PSigma.fst _v50_columnPair)))))))) ((And.right _v25_spliceProof) (PSigma.fst _v49_rowPair) (PSigma.fst
    _v50_columnPair)) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.snd (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.snd (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair))))))) (fun (_v69_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v69_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.snd (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair))))))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair)))))) (_v47_embeddingProof ((PSigma.snd (PSigma.snd (PSigma.snd _v21_spliced)))
    ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v49_rowPair) (PSigma.fst _v50_columnPair))))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))) (fun (_v70_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v70_polynomial
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState))) _v43_output))) (fun (_v71_polynomial :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v71_polynomial
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)) (fun (_v72_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial
    _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v72_polynomial
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState))) _v43_output))) (@Eq.ndrec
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState))) _v43_output))) (fun (_v73_other :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v73_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState))) _v43_output))))) rfl
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)) ((And.left _v20_preparedProof) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState)))
    _v43_output)))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))) (fun (_v74_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v74_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState))) _v43_output))) ((And.left _v25_spliceProof)
    ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState)))
    _v43_output))))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output))))) (fun (_v75_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v44_currentCount
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v45_currentProgram) (_v46_currentEmbedding ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output))))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v21_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v21_spliced))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v16_currentState))) _v43_output)))) (_v47_embeddingProof ((PSigma.fst (PSigma.snd (PSigma.snd _v21_spliced))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd _v16_currentState))) _v43_output))))))))))))
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) (PSigma.snd
    _v48_position)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))
    (PSigma.fst _v48_position)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) _v43_output)))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v19_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (fun (_v76_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v19_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    (_v76_constantIndex))))))) (fun (_v77_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim%
    ((fun (_v78_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v19_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v78_leftPosition) (PSigma.snd _v78_leftPosition))))))))) ((fun
    (_v79_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v19_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v79_rightPosition) (PSigma.snd _v79_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    _v77_subInput)))) (PSigma.fst (PSigma.snd _v19_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSubmatrixPolynomials.splicedLowerMatrixPolynomials _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_lowerProgram
    _v12_lowerCorrect _v13_inputFrame _v14_inputEvidence _v15_term _v16_currentState _v17_preserves _v19_prepared
    _v20_preparedProof)))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.collectRegisters
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    (PSigma.snd _v16_currentState)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.inputCombinationGenerator
    _v3_rows _v4_inner _v5_columns _v9_rank _v6_tailRows _v7_tailInner _v8_tailColumns _v13_inputFrame _v15_term
    _v16_currentState)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.prepareBlockInputPolynomials
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition
    _v13_inputFrame _v14_inputEvidence _v15_term _v16_currentState _v17_preserves))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials

end
