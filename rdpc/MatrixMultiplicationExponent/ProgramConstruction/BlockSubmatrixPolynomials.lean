import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockLayout
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.SplicePolynomials
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSubmatrixPolynomials

theorem preparedLeftValue (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tailRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_tailColumns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring
    _v3_rows _v5_columns _v4_inner _v9_rank)) (_v11_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank))
    (_v12_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) :
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.preparedInputPolynomials _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position))))))) =
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term _v12_position)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst
    _v12_position) (PSigma.snd _v12_position))))) (fun (_v13_nextValue :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.preparedInputPolynomials _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position))))))) _v13_nextValue))
    (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position))))))) (fun (_v14_replacement :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) (xmlSumElim% ((fun (_v15_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) _v15_leftIndex))))
    ((fun (_v16_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) _v16_rightIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position))))))))) (xmlSumElim% ((fun
    (_v17_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) _v17_leftIndex)))) ((fun
    (_v18_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) _v18_rightIndex))))
    (_v14_replacement)))) rfl (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner
    _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows
    _v7_tailInner))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position)))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term _v12_position)
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst
    _v12_position) (PSigma.snd _v12_position)))) (fun (_v19_replacement : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailRows _v7_tailInner)) => (@Eq (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst
    _v12_position) (PSigma.snd _v12_position)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term _v19_replacement))) rfl
    _v12_position ((And.right (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows
    _v7_tailInner)))) _v12_position)))

theorem preparedRightValue (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tailRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tailInner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_tailColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner _v9_rank)) (_v11_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_rank)) (_v12_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) :
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.preparedInputPolynomials _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position))))))) =
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term _v12_position)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v12_position) (PSigma.snd _v12_position))))) (fun (_v13_nextValue :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.preparedInputPolynomials _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position))))))) _v13_nextValue))
    (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position))))))) (fun (_v14_replacement
    : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns))))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) (xmlSumElim% ((fun (_v15_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) => (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) _v15_leftIndex))))
    ((fun (_v16_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) _v16_rightIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position))))))))) (xmlSumElim% ((fun
    (_v17_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v7_tailInner)) _v17_leftIndex)))) ((fun
    (_v18_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) _v18_rightIndex))))
    (_v14_replacement)))) rfl (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner
    _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v8_tailColumns))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplitJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v12_position) (PSigma.snd _v12_position)))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term _v12_position)
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v12_position) (PSigma.snd _v12_position)))) (fun (_v19_replacement : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => (@Eq (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst
    _v12_position) (PSigma.snd _v12_position)))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v11_term _v19_replacement))) rfl
    _v12_position ((And.right (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_tailInner
    _v8_tailColumns)))) _v12_position)))

theorem splicedLowerMatrixPolynomials (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) (_v17_oldEvidence :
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
    _v16_currentState))))) (_v18_prepared : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns)))
    (_v19_preparationEvidence : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.FramePolynomials _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v16_currentState)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v16_currentState))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) _v18_prepared
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.preparedInputPolynomials _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term))) : (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (fun (_v20_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd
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
    (_v20_constantIndex))))))) (fun (_v21_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim%
    ((fun (_v22_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v22_leftPosition) (PSigma.snd _v22_leftPosition))))))))) ((fun
    (_v23_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v23_rightPosition) (PSigma.snd _v23_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    _v21_subInput)))) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (fun (_v24_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd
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
    (_v24_constantIndex))))))) (fun (_v25_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim%
    ((fun (_v26_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v26_leftPosition) (PSigma.snd _v26_leftPosition))))))))) ((fun
    (_v27_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v27_rightPosition) (PSigma.snd _v27_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    _v25_subInput)))) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (fun (_v28_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd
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
    (_v28_constantIndex))))))) (fun (_v29_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim%
    ((fun (_v30_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v30_leftPosition) (PSigma.snd _v30_leftPosition))))))))) ((fun
    (_v31_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v31_rightPosition) (PSigma.snd _v31_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    _v29_subInput)))) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram)))))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (fun (_v32_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd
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
    (_v32_constantIndex))))))) (fun (_v33_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim%
    ((fun (_v34_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v34_leftPosition) (PSigma.snd _v34_leftPosition))))))))) ((fun
    (_v35_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v35_rightPosition) (PSigma.snd _v35_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    _v33_subInput)))) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram))))))) ((∀ (_v36_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_tailRows)), ((∀ (_v37_tailColumn :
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (fun (_v38_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd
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
    (_v38_constantIndex))))))) (fun (_v39_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim%
    ((fun (_v40_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v40_leftPosition) (PSigma.snd _v40_leftPosition))))))))) ((fun
    (_v41_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v41_rightPosition) (PSigma.snd _v41_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    _v39_subInput)))) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (fun (_v42_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd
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
    (_v42_constantIndex))))))) (fun (_v43_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim%
    ((fun (_v44_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v44_leftPosition) (PSigma.snd _v44_leftPosition))))))))) ((fun
    (_v45_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v45_rightPosition) (PSigma.snd _v45_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    _v43_subInput)))) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram)))))) ((PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (fun (_v46_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd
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
    (_v46_constantIndex))))))) (fun (_v47_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim%
    ((fun (_v48_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) (PSigma.mk (PSigma.fst _v48_leftPosition) (PSigma.snd _v48_leftPosition))))))))) ((fun
    (_v49_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) (PSigma.mk (PSigma.fst _v49_rightPosition) (PSigma.snd _v49_rightPosition)))))))))
    (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    _v47_subInput)))) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram)))))) ((PSigma.snd
    (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v8_tailColumns))) (PSigma.mk _v36_tailRow _v37_tailColumn)))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v50_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term (PSigma.mk _v36_tailRow
    _v50_index)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term (PSigma.mk
    _v50_index _v37_tailColumn))))))) : Prop)) : Prop)) :=
  ((fun (_v51_spliced : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.RegisterFrame
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared) (PSigma.fst
    _v11_lowerProgram))) => (fun (_v57_spliceEvidence :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.SplicePolynomials.SplicedPolynomials _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v9_rank _v10_decomposition) (fun (_v52_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v53_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v54_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v54_typedPosition) (PSigma.mk (PSigma.fst _v53_leftPosition) (PSigma.snd _v53_leftPosition)))))))))) ((fun
    (_v55_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v56_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v56_typedPosition) (PSigma.mk (PSigma.fst _v55_rightPosition) (PSigma.snd
    _v55_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v52_subInput)))) _v51_spliced)) => ((fun (_v64_typedResult : (And
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.PreservesPolynomials _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) (PSigma.fst _v51_spliced)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v51_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v51_spliced))) (PSigma.fst (PSigma.snd (PSigma.snd
    _v51_spliced)))) ((∀ (_v58_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_tailRows)), ((∀ (_v59_tailColumn :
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v51_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v51_spliced))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v51_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) ((fun (_v60_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v8_tailColumns)) => _v60_typedPosition) (PSigma.mk
    _v58_tailRow _v59_tailColumn)))))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v61_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v62_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => _v62_typedPosition)
    (PSigma.mk _v58_tailRow _v61_index)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v63_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v63_typedPosition) (PSigma.mk _v61_index _v59_tailColumn)))))))) : Prop)) : Prop))) => _v64_typedResult) (And.intro (And.left
    _v57_spliceEvidence) (fun (_v65_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_tailRows)) => (fun
    (_v66_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_tailColumns)) =>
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v51_spliced)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v51_spliced))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v51_spliced))) ((PSigma.snd (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows _v8_tailColumns))) ((fun (_v67_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v8_tailColumns)) => _v67_typedPosition) (PSigma.mk
    _v65_tailRow _v66_tailColumn)))))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (fun (_v68_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v69_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v70_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v71_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v71_typedPosition) (PSigma.mk (PSigma.fst _v70_leftPosition) (PSigma.snd _v70_leftPosition)))))))))) ((fun
    (_v72_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v73_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v73_typedPosition) (PSigma.mk (PSigma.fst _v72_rightPosition) (PSigma.snd
    _v72_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v69_subInput)))) _v68_imageIndex)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_lowerProgram))) ((PSigma.snd
    (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v8_tailColumns))) ((fun (_v74_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v8_tailColumns)) => _v74_typedPosition) (PSigma.mk _v65_tailRow _v66_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v75_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v76_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => _v76_typedPosition)
    (PSigma.mk _v65_tailRow _v75_index)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v77_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v77_typedPosition) (PSigma.mk _v75_index _v66_tailColumn)))))) ((And.right _v57_spliceEvidence) ((PSigma.snd (PSigma.snd
    _v11_lowerProgram)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v6_tailRows
    _v8_tailColumns))) ((fun (_v78_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v8_tailColumns)) => _v78_typedPosition) (PSigma.mk _v65_tailRow _v66_tailColumn)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (fun (_v79_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v80_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v81_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v82_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v82_typedPosition) (PSigma.mk (PSigma.fst _v81_leftPosition) (PSigma.snd _v81_leftPosition)))))))))) ((fun
    (_v83_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v84_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v84_typedPosition) (PSigma.mk (PSigma.fst _v83_rightPosition) (PSigma.snd
    _v83_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v80_subInput)))) _v79_imageIndex)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_lowerProgram))) ((PSigma.snd
    (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v8_tailColumns))) ((fun (_v85_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v8_tailColumns)) => _v85_typedPosition) (PSigma.mk _v65_tailRow _v66_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (fun (_v86_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v87_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v88_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v89_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v89_typedPosition) (PSigma.mk (PSigma.fst _v88_leftPosition) (PSigma.snd _v88_leftPosition)))))))))) ((fun
    (_v90_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v91_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v91_typedPosition) (PSigma.mk (PSigma.fst _v90_rightPosition) (PSigma.snd
    _v90_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v87_subInput)))) _v86_imageIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v6_tailRows _v7_tailInner _v8_tailColumns
    _v65_tailRow _v66_tailColumn)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v92_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v93_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => _v93_typedPosition)
    (PSigma.mk _v65_tailRow _v92_index)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v94_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v94_typedPosition) (PSigma.mk _v92_index _v66_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (fun (_v95_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v96_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v97_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v98_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v98_typedPosition) (PSigma.mk (PSigma.fst _v97_leftPosition) (PSigma.snd _v97_leftPosition)))))))))) ((fun
    (_v99_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v100_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v100_typedPosition) (PSigma.mk (PSigma.fst _v99_rightPosition) (PSigma.snd
    _v99_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v96_subInput)))) _v95_imageIndex))) (fun (_v101_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v102_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v103_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v104_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v104_typedPosition) (PSigma.mk (PSigma.fst _v103_leftPosition) (PSigma.snd _v103_leftPosition))))))))))
    ((fun (_v105_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v106_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v106_typedPosition) (PSigma.mk (PSigma.fst _v105_rightPosition) (PSigma.snd
    _v105_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v102_subInput)))) _v101_imageIndex)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring
    _v3_rows _v4_inner _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v11_lowerProgram))) ((PSigma.snd
    (PSigma.snd _v11_lowerProgram)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v8_tailColumns))) ((fun (_v107_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v8_tailColumns)) => _v107_typedPosition) (PSigma.mk _v65_tailRow _v66_tailColumn)))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v6_tailRows _v7_tailInner _v8_tailColumns
    _v65_tailRow _v66_tailColumn) (_v12_lowerCorrect _v65_tailRow _v66_tailColumn) (fun (_v108_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_refl _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v109_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v110_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v111_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v112_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v112_typedPosition) (PSigma.mk (PSigma.fst _v111_leftPosition) (PSigma.snd _v111_leftPosition))))))))))
    ((fun (_v113_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v114_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v114_typedPosition) (PSigma.mk (PSigma.fst _v113_rightPosition) (PSigma.snd
    _v113_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v110_subInput)))) _v109_imageIndex))) _v108_imageIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.polynomialEq_trans _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.substitute _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (fun (_v115_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v116_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v117_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v118_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v118_typedPosition) (PSigma.mk (PSigma.fst _v117_leftPosition) (PSigma.snd _v117_leftPosition))))))))))
    ((fun (_v119_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v120_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v120_typedPosition) (PSigma.mk (PSigma.fst _v119_rightPosition) (PSigma.snd
    _v119_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v116_subInput)))) _v115_imageIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F _v2_ring _v6_tailRows _v7_tailInner _v8_tailColumns
    _v65_tailRow _v66_tailColumn)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v121_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v122_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v123_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v124_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v125_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v125_typedPosition) (PSigma.mk (PSigma.fst _v124_leftPosition) (PSigma.snd _v124_leftPosition))))))))))
    ((fun (_v126_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v127_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v127_typedPosition) (PSigma.mk (PSigma.fst _v126_rightPosition) (PSigma.snd
    _v126_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v123_subInput)))) _v122_imageIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v65_tailRow
    _v121_tailInner)) ((fun (_v128_imageIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v129_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v130_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v131_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v131_typedPosition) (PSigma.mk (PSigma.fst _v130_leftPosition) (PSigma.snd _v130_leftPosition))))))))))
    ((fun (_v132_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v133_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v133_typedPosition) (PSigma.mk (PSigma.fst _v132_rightPosition) (PSigma.snd
    _v132_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v129_subInput)))) _v128_imageIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v121_tailInner
    _v66_tailColumn))))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v134_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v135_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v135_typedPosition) (PSigma.mk _v65_tailRow _v134_index)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v136_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v136_typedPosition) (PSigma.mk _v134_index _v66_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockProgramPolynomials.substituteMatrixPolynomial _v1_F _v2_ring
    _v6_tailRows _v7_tailInner _v8_tailColumns (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v4_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (fun
    (_v137_imageIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v138_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v139_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v140_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v140_typedPosition) (PSigma.mk (PSigma.fst _v139_leftPosition) (PSigma.snd _v139_leftPosition))))))))))
    ((fun (_v141_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v142_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v142_typedPosition) (PSigma.mk (PSigma.fst _v141_rightPosition) (PSigma.snd
    _v141_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v138_subInput)))) _v137_imageIndex))) _v65_tailRow _v66_tailColumn)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.RegisterPolynomials.polynomialSumCongr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v7_tailInner (fun (_v143_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v144_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v145_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v146_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v147_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v147_typedPosition) (PSigma.mk (PSigma.fst _v146_leftPosition) (PSigma.snd _v146_leftPosition))))))))))
    ((fun (_v148_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v149_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v149_typedPosition) (PSigma.mk (PSigma.fst _v148_rightPosition) (PSigma.snd
    _v148_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v145_subInput)))) _v144_imageIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v65_tailRow
    _v143_tailInner)) ((fun (_v150_imageIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) =>
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v151_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v152_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v153_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v153_typedPosition) (PSigma.mk (PSigma.fst _v152_leftPosition) (PSigma.snd _v152_leftPosition))))))))))
    ((fun (_v154_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v155_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v155_typedPosition) (PSigma.mk (PSigma.fst _v154_rightPosition) (PSigma.snd
    _v154_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v151_subInput)))) _v150_imageIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v143_tailInner
    _v66_tailColumn)))) (fun (_v156_tailInner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v157_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v157_typedPosition) (PSigma.mk _v65_tailRow _v156_tailInner)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v158_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v158_typedPosition) (PSigma.mk _v156_tailInner _v66_tailColumn))))) (fun (_v159_tailInner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_tailInner)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) ((fun (_v160_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v161_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v162_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v163_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v163_typedPosition) (PSigma.mk (PSigma.fst _v162_leftPosition) (PSigma.snd _v162_leftPosition))))))))))
    ((fun (_v164_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v165_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v165_typedPosition) (PSigma.mk (PSigma.fst _v164_rightPosition) (PSigma.snd
    _v164_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v161_subInput)))) _v160_imageIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v65_tailRow
    _v159_tailInner)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v166_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v166_typedPosition) (PSigma.mk _v65_tailRow _v159_tailInner))) ((fun (_v167_imageIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((fun (_v168_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v169_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v170_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v170_typedPosition) (PSigma.mk (PSigma.fst _v169_leftPosition) (PSigma.snd _v169_leftPosition))))))))))
    ((fun (_v171_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v172_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v172_typedPosition) (PSigma.mk (PSigma.fst _v171_rightPosition) (PSigma.snd
    _v171_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v168_subInput)))) _v167_imageIndex)))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v159_tailInner
    _v66_tailColumn)) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F
    _v2_ring _v3_rows _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v173_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v173_typedPosition) (PSigma.mk _v159_tailInner _v66_tailColumn))) (@Eq.ndrec (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns))) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) (((fun (_v174_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => _v174_typedPosition) (PSigma.mk
    _v65_tailRow _v159_tailInner)))) (fun (_v175_inputSelector : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)))) =>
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) (xmlSumElim% ((fun (_v176_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v177_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v177_typedPosition) (PSigma.mk (PSigma.fst _v176_leftPosition) (PSigma.snd _v176_leftPosition))))))))))
    ((fun (_v178_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v179_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v179_typedPosition) (PSigma.mk (PSigma.fst _v178_rightPosition) (PSigma.snd
    _v178_rightPosition)))))))))) (_v175_inputSelector)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v180_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v180_typedPosition) (PSigma.mk _v65_tailRow _v159_tailInner))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.preparedInputPolynomials _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v181_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v181_typedPosition) (PSigma.mk (PSigma.fst ((fun (_v182_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => _v182_typedPosition) (PSigma.mk
    _v65_tailRow _v159_tailInner))) (PSigma.snd ((fun (_v183_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailRows _v7_tailInner)) => _v183_typedPosition) (PSigma.mk _v65_tailRow _v159_tailInner)))))))))) (fun (_v184_replacement
    : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v185_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v185_typedPosition) (PSigma.mk (PSigma.fst ((fun (_v186_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => _v186_typedPosition) (PSigma.mk
    _v65_tailRow _v159_tailInner))) (PSigma.snd ((fun (_v187_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailRows _v7_tailInner)) => _v187_typedPosition) (PSigma.mk _v65_tailRow _v159_tailInner))))))))))) _v184_replacement))
    ((And.right _v19_preparationEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v188_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v188_typedPosition) (PSigma.mk (PSigma.fst ((fun (_v189_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => _v189_typedPosition) (PSigma.mk
    _v65_tailRow _v159_tailInner))) (PSigma.snd ((fun (_v190_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailRows _v7_tailInner)) => _v190_typedPosition) (PSigma.mk _v65_tailRow _v159_tailInner))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.leftInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v191_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) =>
    _v191_typedPosition) (PSigma.mk _v65_tailRow _v159_tailInner))) (preparedLeftValue _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun (_v192_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => _v192_typedPosition) (PSigma.mk
    _v65_tailRow _v159_tailInner)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_tailRows _v7_tailInner
    _v8_tailColumns _v65_tailRow _v159_tailInner)) (@Eq.ndrec (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v6_tailRows _v7_tailInner)) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)))
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v65_tailRow
    _v159_tailInner)) (fun (_v193_other : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)))) => (@Eq (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns))) _v193_other ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v65_tailRow
    _v159_tailInner)))) rfl (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) (((fun (_v194_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => _v194_typedPosition) (PSigma.mk
    _v65_tailRow _v159_tailInner)))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence_left _v6_tailRows
    _v7_tailInner _v8_tailColumns _v65_tailRow _v159_tailInner))) (@Eq.ndrec (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns))) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) (((fun (_v195_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v195_typedPosition) (PSigma.mk
    _v159_tailInner _v66_tailColumn)))) (fun (_v196_inputSelector : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)))) =>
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) (xmlSumElim% ((fun (_v197_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v198_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v198_typedPosition) (PSigma.mk (PSigma.fst _v197_leftPosition) (PSigma.snd _v197_leftPosition))))))))))
    ((fun (_v199_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v200_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v200_typedPosition) (PSigma.mk (PSigma.fst _v199_rightPosition) (PSigma.snd
    _v199_rightPosition)))))))))) (_v196_inputSelector)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v201_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v201_typedPosition) (PSigma.mk _v159_tailInner _v66_tailColumn))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.preparedInputPolynomials _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v202_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v202_typedPosition) (PSigma.mk (PSigma.fst ((fun (_v203_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v203_typedPosition) (PSigma.mk
    _v159_tailInner _v66_tailColumn))) (PSigma.snd ((fun (_v204_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v204_typedPosition) (PSigma.mk
    _v159_tailInner _v66_tailColumn)))))))))) (fun (_v205_replacement :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v206_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v206_typedPosition) (PSigma.mk (PSigma.fst ((fun (_v207_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v207_typedPosition) (PSigma.mk
    _v159_tailInner _v66_tailColumn))) (PSigma.snd ((fun (_v208_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v208_typedPosition) (PSigma.mk
    _v159_tailInner _v66_tailColumn))))))))))) _v205_replacement)) ((And.right _v19_preparationEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v209_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v209_typedPosition) (PSigma.mk (PSigma.fst ((fun (_v210_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v210_typedPosition) (PSigma.mk
    _v159_tailInner _v66_tailColumn))) (PSigma.snd ((fun (_v211_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v211_typedPosition) (PSigma.mk
    _v159_tailInner _v66_tailColumn))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockInputPolynomials.rightInputCombination _v1_F _v2_ring _v3_rows
    _v4_inner _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun
    (_v212_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    _v212_typedPosition) (PSigma.mk _v159_tailInner _v66_tailColumn))) (preparedRightValue _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v6_tailRows _v7_tailInner _v8_tailColumns _v9_rank _v10_decomposition _v15_term ((fun (_v213_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v213_typedPosition) (PSigma.mk
    _v159_tailInner _v66_tailColumn)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence
    _v6_tailRows _v7_tailInner _v8_tailColumns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_tailRows
    _v7_tailInner _v8_tailColumns _v159_tailInner _v66_tailColumn)) (@Eq.ndrec (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v159_tailInner
    _v66_tailColumn)) (fun (_v214_other : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)))) => (@Eq (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns))) _v214_other ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows _v7_tailInner _v8_tailColumns))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v6_tailRows _v7_tailInner _v8_tailColumns _v159_tailInner
    _v66_tailColumn)))) rfl (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) (((fun (_v215_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) => _v215_typedPosition) (PSigma.mk
    _v159_tailInner _v66_tailColumn)))) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence_right _v6_tailRows
    _v7_tailInner _v8_tailColumns _v159_tailInner _v66_tailColumn)))))))))))))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSplicing.spliceProgram
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (fun (_v216_constantIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd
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
    (_v216_constantIndex))))))) (fun (_v217_subInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns))) => (xmlSumElim%
    ((fun (_v218_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd
    (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v219_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v219_typedPosition) (PSigma.mk (PSigma.fst _v218_leftPosition) (PSigma.snd _v218_leftPosition))))))))))
    ((fun (_v220_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v221_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v221_typedPosition) (PSigma.mk (PSigma.fst _v220_rightPosition) (PSigma.snd
    _v220_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v217_subInput)))) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd
    _v11_lowerProgram))) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.SplicePolynomials.spliceProgramPolynomials _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows _v7_tailInner _v8_tailColumns) (PSigma.fst
    _v11_lowerProgram) (PSigma.fst (PSigma.snd _v18_prepared)) (PSigma.fst (PSigma.snd _v11_lowerProgram))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable
    _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v9_rank _v10_decomposition) (fun (_v222_subInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v6_tailRows
    _v7_tailInner _v8_tailColumns))) => (xmlSumElim% ((fun (_v223_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows _v7_tailInner)) => ((PSigma.snd (PSigma.snd (PSigma.snd
    _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_tailRows _v7_tailInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v6_tailRows _v7_tailInner))) ((fun (_v224_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_tailRows
    _v7_tailInner)) => _v224_typedPosition) (PSigma.mk (PSigma.fst _v223_leftPosition) (PSigma.snd _v223_leftPosition))))))))))
    ((fun (_v225_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_tailInner _v8_tailColumns)) =>
    ((PSigma.snd (PSigma.snd (PSigma.snd _v18_prepared))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows _v7_tailInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v8_tailColumns) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v7_tailInner))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_tailInner _v8_tailColumns))) (((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_tailInner _v8_tailColumns))) ((fun (_v226_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v7_tailInner _v8_tailColumns)) => _v226_typedPosition) (PSigma.mk (PSigma.fst _v225_rightPosition) (PSigma.snd
    _v225_rightPosition)))))))))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v6_tailRows
    _v7_tailInner _v8_tailColumns)) _v222_subInput)))) (fun (_v227_constantIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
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
    (_v227_constantIndex))))))) (fun (_v228_literalIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)))))) => (@Eq.ndrec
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
    (_v228_literalIndex)))))) (fun (_v229_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v229_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v228_literalIndex)))) (@Eq.ndrec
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
    (_v228_literalIndex))))) (fun (_v230_polynomial : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) _v230_polynomial
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) _v228_literalIndex)))) ((And.left _v14_inputEvidence) _v228_literalIndex)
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
    (_v228_literalIndex)))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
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
    (_v228_literalIndex)))))) (fun (_v231_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v231_other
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
    (_v228_literalIndex)))))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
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
    (_v228_literalIndex))))) (_v17_oldEvidence ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame)))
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
    (_v228_literalIndex))))))) ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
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
    (_v228_literalIndex))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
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
    (_v228_literalIndex))))))) (fun (_v232_other : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns))) _v232_other
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_tailRows
    _v3_rows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_tailInner _v4_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_tailColumns _v5_columns)) (PSigma.fst _v18_prepared)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockPrograms.coefficientTable _v1_F _v2_ring _v3_rows _v4_inner
    _v5_columns _v9_rank _v10_decomposition) (PSigma.fst (PSigma.snd _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v18_prepared))) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState))) ((PSigma.snd (PSigma.snd (PSigma.snd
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
    (_v228_literalIndex))))))))) rfl ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring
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
    (_v228_literalIndex)))))) ((And.left _v19_preparationEvidence) ((PSigma.fst (PSigma.snd (PSigma.snd _v16_currentState)))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v13_inputFrame))) (rdpc.MatrixMultiplicationExponent.FiniteData.finSumJoin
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
    (_v228_literalIndex)))))))))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockSubmatrixPolynomials

end
