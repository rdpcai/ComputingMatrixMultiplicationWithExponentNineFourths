import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockFoldPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockCorrectness

theorem extendMatrixProgramCorrect (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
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
    _v4_inner _v5_columns _v9_rank _v10_decomposition) _v11_lowerProgram)) :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.FixedMatrixCorrect _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixProgram _v3_rows _v4_inner _v5_columns
    _v9_rank _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram)) :=
  ((fun (_v13_inputFrame : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))) => (fun (_v14_inputEvidence :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout.InputFramePolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v13_inputFrame)) => ((fun (_v15_assembled :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (fun (_v18_assemblyProof : (And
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
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) (PSigma.fst _v15_assembled)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v15_assembled)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v15_assembled))) (PSigma.fst (PSigma.snd (PSigma.snd
    _v15_assembled)))) ((∀ (_v16_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v15_assembled)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v15_assembled))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v15_assembled))) _v16_output)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v9_rank (fun (_v17_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials.rankOutputContribution _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v17_term _v16_output))))) :
    Prop))) => ((fun (_v19_typedResult :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.FixedMatrixCorrect _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.makeFixedMatrixProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) (PSigma.fst
    _v15_assembled) (PSigma.fst (PSigma.snd _v15_assembled)) (PSigma.snd (PSigma.snd (PSigma.snd _v15_assembled)))))) =>
    _v19_typedResult) (fun (_v20_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows))) => (fun (_v21_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns
    _v5_columns))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v15_assembled)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v15_assembled))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v15_assembled))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns)))) ((fun (_v22_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => _v22_typedPosition) (PSigma.mk _v20_row _v21_column)))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v9_rank (fun (_v23_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials.rankOutputContribution _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v23_term ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) ((fun
    (_v24_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v24_typedPosition)
    (PSigma.mk _v20_row _v21_column)))))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v20_row _v21_column)
    ((And.right _v18_assemblyProof) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns)))) ((fun (_v25_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => _v25_typedPosition) (PSigma.mk _v20_row _v21_column))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v9_rank (fun (_v26_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials.rankOutputContribution _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v26_term ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) ((fun
    (_v27_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v27_typedPosition)
    (PSigma.mk _v20_row _v21_column)))))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v9_rank (fun (_v28_termIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity.rankContribution _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v3_rows _v4_inner _v5_columns _v9_rank
    _v7_tailInner _v10_decomposition ((fun (_v29_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v29_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) (PSigma.fst ((fun (_v30_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v30_typedPosition) (PSigma.mk _v20_row
    _v21_column))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) (PSigma.snd ((fun (_v31_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => _v31_typedPosition) (PSigma.mk _v20_row _v21_column))))))) (fun (_v32_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v33_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v34_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v34_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v35_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v35_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) (PSigma.fst ((fun (_v36_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => _v36_typedPosition) (PSigma.mk _v20_row _v21_column))))) _v32_tailInner))) (PSigma.fst
    _v33_leftPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) ((fun (_v37_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) =>
    _v37_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v38_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailRows _v7_tailInner)) => _v38_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) (PSigma.fst ((fun (_v39_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v39_typedPosition) (PSigma.mk _v20_row
    _v21_column))))) _v32_tailInner))) (PSigma.snd _v33_leftPosition)))))))) (fun (_v40_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v41_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v42_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v42_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v43_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v43_typedPosition) (PSigma.mk _v40_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) (PSigma.snd ((fun
    (_v44_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v44_typedPosition)
    (PSigma.mk _v20_row _v21_column)))))))) (PSigma.fst _v41_rightPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) ((fun (_v45_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns)) => _v45_typedPosition) (PSigma.mk
    (PSigma.snd ((fun (_v46_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns))
    => _v46_typedPosition) (PSigma.mk _v40_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) (PSigma.snd ((fun
    (_v47_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v47_typedPosition)
    (PSigma.mk _v20_row _v21_column)))))))) (PSigma.snd _v41_rightPosition)))))))) _v28_termIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v20_row _v21_column)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.polynomialSumCongr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v9_rank (fun (_v48_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials.rankOutputContribution _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v48_term ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) ((fun
    (_v49_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v49_typedPosition)
    (PSigma.mk _v20_row _v21_column))))) (fun (_v50_termIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity.rankContribution _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v3_rows _v4_inner _v5_columns _v9_rank
    _v7_tailInner _v10_decomposition ((fun (_v51_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v51_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) (PSigma.fst ((fun (_v52_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v52_typedPosition) (PSigma.mk _v20_row
    _v21_column))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) (PSigma.snd ((fun (_v53_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => _v53_typedPosition) (PSigma.mk _v20_row _v21_column))))))) (fun (_v54_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v55_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v56_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v56_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v57_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v57_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) (PSigma.fst ((fun (_v58_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => _v58_typedPosition) (PSigma.mk _v20_row _v21_column))))) _v54_tailInner))) (PSigma.fst
    _v55_leftPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) ((fun (_v59_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) =>
    _v59_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v60_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailRows _v7_tailInner)) => _v60_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) (PSigma.fst ((fun (_v61_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v61_typedPosition) (PSigma.mk _v20_row
    _v21_column))))) _v54_tailInner))) (PSigma.snd _v55_leftPosition)))))))) (fun (_v62_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v63_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v64_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v64_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v65_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v65_typedPosition) (PSigma.mk _v62_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) (PSigma.snd ((fun
    (_v66_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v66_typedPosition)
    (PSigma.mk _v20_row _v21_column)))))))) (PSigma.fst _v63_rightPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) ((fun (_v67_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns)) => _v67_typedPosition) (PSigma.mk
    (PSigma.snd ((fun (_v68_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns))
    => _v68_typedPosition) (PSigma.mk _v62_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) (PSigma.snd ((fun
    (_v69_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v69_typedPosition)
    (PSigma.mk _v20_row _v21_column)))))))) (PSigma.snd _v63_rightPosition)))))))) _v50_termIndex)) (fun (_v70_termIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) ((fun (_v71_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v71_typedPosition) (PSigma.mk _v20_row
    _v21_column)))) (fun (_v72_coordinates : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials.rankOutputContribution _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v70_termIndex ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) ((fun
    (_v73_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v73_typedPosition)
    (PSigma.mk _v20_row _v21_column)))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity.rankContribution
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v3_rows _v4_inner _v5_columns _v9_rank
    _v7_tailInner _v10_decomposition ((fun (_v74_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v74_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) (PSigma.fst _v72_coordinates)))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))
    (PSigma.snd _v72_coordinates))))) (fun (_v75_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (fun (_v76_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v77_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v77_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v78_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v78_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) (PSigma.fst _v72_coordinates))) _v75_tailInner))) (PSigma.fst _v76_leftPosition)))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v79_typedPosition
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v79_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v80_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v80_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) (PSigma.fst _v72_coordinates))) _v75_tailInner))) (PSigma.snd _v76_leftPosition)))))))) (fun
    (_v81_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v82_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v83_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v83_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v84_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v84_typedPosition) (PSigma.mk _v81_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) (PSigma.snd _v72_coordinates))))))
    (PSigma.fst _v82_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v8_tailColumns _v5_columns))) ((fun (_v85_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v8_tailColumns _v5_columns)) => _v85_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v86_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v86_typedPosition) (PSigma.mk
    _v81_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) (PSigma.snd _v72_coordinates)))))) (PSigma.snd _v82_rightPosition)))))))) _v70_termIndex)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials.rankOutputContribution _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v70_termIndex ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) ((fun
    (_v87_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v87_typedPosition)
    (PSigma.mk _v20_row _v21_column))))) ((fun (_v88_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => _v88_typedPosition) (PSigma.mk _v20_row _v21_column)) ((And.right (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))))) ((fun (_v89_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v89_typedPosition) (PSigma.mk _v20_row
    _v21_column)))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v9_rank (fun (_v90_termIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity.rankContribution _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v3_rows _v4_inner _v5_columns _v9_rank
    _v7_tailInner _v10_decomposition ((fun (_v91_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v91_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) (PSigma.fst ((fun (_v92_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v92_typedPosition) (PSigma.mk _v20_row
    _v21_column))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) (PSigma.snd ((fun (_v93_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => _v93_typedPosition) (PSigma.mk _v20_row _v21_column))))))) (fun (_v94_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v95_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v96_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v96_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v97_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v97_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) (PSigma.fst ((fun (_v98_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns))) => _v98_typedPosition) (PSigma.mk _v20_row _v21_column))))) _v94_tailInner))) (PSigma.fst
    _v95_leftPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v4_inner))) ((fun (_v99_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) =>
    _v99_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v100_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailRows _v7_tailInner)) => _v100_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) (PSigma.fst ((fun (_v101_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) => _v101_typedPosition) (PSigma.mk _v20_row
    _v21_column))))) _v94_tailInner))) (PSigma.snd _v95_leftPosition)))))))) (fun (_v102_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v103_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v104_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v104_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v105_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v105_typedPosition) (PSigma.mk _v102_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) (PSigma.snd ((fun
    (_v106_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) =>
    _v106_typedPosition) (PSigma.mk _v20_row _v21_column)))))))) (PSigma.fst _v103_rightPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns))) ((fun (_v107_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns)) => _v107_typedPosition) (PSigma.mk
    (PSigma.snd ((fun (_v108_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns))
    => _v108_typedPosition) (PSigma.mk _v102_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) (PSigma.snd ((fun
    (_v109_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) =>
    _v109_typedPosition) (PSigma.mk _v20_row _v21_column)))))))) (PSigma.snd _v103_rightPosition)))))))) _v90_termIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v110_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v4_inner (fun (_v111_baseInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v112_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v113_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v114_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v114_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v115_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v115_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v20_row)) _v112_tailInner))) (PSigma.fst _v113_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v116_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v116_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v117_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v117_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v20_row)) _v112_tailInner))) (PSigma.snd _v113_leftPosition)))))))) _v110_tailInner ((fun
    (_v118_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v118_typedPosition)
    (PSigma.mk (PSigma.fst ((fun (_v119_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v119_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v20_row)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v21_column)))))
    _v111_baseInner))) ((fun (_v120_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun
    (_v121_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v122_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v122_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v123_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v123_typedPosition) (PSigma.mk _v120_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v21_column))))) (PSigma.fst
    _v121_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v124_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v124_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v125_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v125_typedPosition) (PSigma.mk
    _v120_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v21_column))))) (PSigma.snd _v121_rightPosition)))))))) _v110_tailInner ((fun (_v126_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v126_typedPosition) (PSigma.mk
    _v111_baseInner (PSigma.snd ((fun (_v127_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v127_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v20_row)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v21_column)))))))))))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v20_row _v21_column)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockRankIdentity.evaluateRankBlockPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v3_rows _v4_inner _v5_columns _v9_rank
    _v7_tailInner _v10_decomposition ((fun (_v128_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v128_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v20_row)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v21_column)))) (fun
    (_v129_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v130_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v131_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v131_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v132_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v132_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v20_row)) _v129_tailInner))) (PSigma.fst _v130_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v133_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v133_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v134_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v134_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v20_row)) _v129_tailInner))) (PSigma.snd _v130_leftPosition)))))))) (fun (_v135_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v136_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v137_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v137_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v138_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v138_typedPosition) (PSigma.mk _v135_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v21_column))))) (PSigma.fst
    _v136_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v139_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v139_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v140_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v140_typedPosition) (PSigma.mk
    _v135_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v21_column))))) (PSigma.snd _v136_rightPosition)))))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_symm _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) _v20_row _v21_column)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v141_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v4_inner (fun (_v142_baseInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v143_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun (_v144_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows))) ((fun (_v145_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v3_rows)) => _v145_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v146_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v146_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v20_row)) _v143_tailInner))) (PSigma.fst _v144_leftPosition)))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v147_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v147_typedPosition) (PSigma.mk (PSigma.snd
    ((fun (_v148_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v148_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v3_rows)) _v20_row)) _v143_tailInner))) (PSigma.snd _v144_leftPosition)))))))) _v141_tailInner ((fun
    (_v149_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v149_typedPosition)
    (PSigma.mk (PSigma.fst ((fun (_v150_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v150_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v20_row)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v21_column)))))
    _v142_baseInner))) ((fun (_v151_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (fun
    (_v152_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v4_inner))) ((fun (_v153_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v4_inner)) => _v153_typedPosition) (PSigma.mk (PSigma.fst
    ((fun (_v154_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v154_typedPosition) (PSigma.mk _v151_tailInner (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v21_column))))) (PSigma.fst
    _v152_rightPosition)))) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns))) ((fun (_v155_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v8_tailColumns _v5_columns))
    => _v155_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v156_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v156_typedPosition) (PSigma.mk
    _v151_tailInner (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns
    _v5_columns)) _v21_column))))) (PSigma.snd _v152_rightPosition)))))))) _v141_tailInner ((fun (_v157_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v157_typedPosition) (PSigma.mk
    _v142_baseInner (PSigma.snd ((fun (_v158_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v158_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v3_rows)) _v20_row)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v8_tailColumns _v5_columns)) _v21_column)))))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockFoldPolynomials.splitMatrixOutputPolynomial _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v20_row _v21_column))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.foldIndices
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v9_rank (fun (_v159_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) => (fun (_v160_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v3_rows _v4_inner _v5_columns _v9_rank
    _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v159_term _v160_currentState)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame) (PSigma.fst
    (PSigma.snd _v13_inputFrame)) (fun (_v161_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => _v161_register) (fun (_v162_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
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
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockFoldPolynomials.foldMatrixPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) _v9_rank
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame) (PSigma.fst
    (PSigma.snd _v13_inputFrame)) (fun (_v163_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => _v163_register) (fun (_v164_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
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
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))) (fun (_v165_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) => (fun (_v166_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.extendMatrixTerm _v3_rows _v4_inner _v5_columns _v9_rank
    _v6_tailRows _v7_tailInner _v8_tailColumns _v11_lowerProgram _v13_inputFrame _v165_term _v166_currentState))) (fun (_v167_term
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) => (fun (_v168_output :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials.rankOutputContribution _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v167_term _v168_output))) ((fun
    (_v184_typedResult : (And (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials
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
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame) (PSigma.fst
    (PSigma.snd _v13_inputFrame)) (fun (_v169_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => _v169_register) (fun (_v170_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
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
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame) (PSigma.fst
    (PSigma.snd _v13_inputFrame)) (fun (_v171_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => _v171_register) (fun (_v172_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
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
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame) (PSigma.fst
    (PSigma.snd _v13_inputFrame)) (fun (_v173_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => _v173_register) (fun (_v174_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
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
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame) (PSigma.fst
    (PSigma.snd _v13_inputFrame)) (fun (_v175_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => _v175_register) (fun (_v176_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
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
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))))) ((∀ (_v177_output
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame) (PSigma.fst
    (PSigma.snd _v13_inputFrame)) (fun (_v178_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => _v178_register) (fun (_v179_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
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
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))))))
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame) (PSigma.fst
    (PSigma.snd _v13_inputFrame)) (fun (_v180_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => _v180_register) (fun (_v181_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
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
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))))) ((PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.makeFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame) (PSigma.fst
    (PSigma.snd _v13_inputFrame)) (fun (_v182_register : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v13_inputFrame))) => _v182_register) (fun (_v183_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => ((PSigma.snd (PSigma.snd (PSigma.snd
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
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))))))))))) _v177_output))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) : Prop))) => _v184_typedResult) (And.intro (fun
    (_v185_originalRegister : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v13_inputFrame))) => rfl) (fun
    (_v186_output : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_tailColumns _v5_columns)))) => ((And.left _v14_inputEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))))) (fun (_v187_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) => (fun (_v188_currentState :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v13_inputFrame)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (fun (_v189_preservation :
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
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v13_inputFrame))) (PSigma.fst _v188_currentState)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v188_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v188_currentState))) (PSigma.fst (PSigma.snd (PSigma.snd
    _v188_currentState))))) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockTermPolynomials.extendTermPolynomials
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition
    _v11_lowerProgram _v12_lowerCorrect _v13_inputFrame _v14_inputEvidence _v187_term _v188_currentState
    _v189_preservation)))))))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.initializeBlockInputs
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout.initializedInputFramePolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition)))

theorem powerMatrixProgramCorrect (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v6_rank)) (_v8_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.FixedMatrixCorrect _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_inner _v8_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_columns _v8_exponent)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v3_rows _v4_inner _v5_columns
    _v6_rank _v8_exponent)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.FixedMatrixCorrect _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v9_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_inner _v9_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_columns _v9_bound)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v3_rows _v4_inner _v5_columns
    _v6_rank _v9_bound))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.unitMatrixProgramCorrect
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    _v3_rows _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition)) (fun (_v10_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v11_induction : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.FixedMatrixCorrect _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_inner _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_columns _v10_previous)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_rank _v7_decomposition)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v3_rows _v4_inner _v5_columns
    _v6_rank _v10_previous))) => (extendMatrixProgramCorrect _v1_F _v2_ring _v3_rows _v4_inner _v5_columns
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_inner _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_columns _v10_previous) _v6_rank
    _v7_decomposition (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.powerMatrixProgram _v3_rows _v4_inner
    _v5_columns _v6_rank _v10_previous) _v11_induction))) _v8_exponent)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockCorrectness

end
