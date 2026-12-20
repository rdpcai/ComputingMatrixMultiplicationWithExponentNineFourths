import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.TensorCalculus

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockContractions

theorem indicatorPayload (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_payload
    : _v1_F) (_v4_innerMatch : Bool) (_v5_columnMatch : Bool) (_v6_rowMatch : Bool) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v4_innerMatch
    (XMLPrimitives.ifThenElse _v5_columnMatch (XMLPrimitives.ifThenElse _v6_rowMatch
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v3_payload) = (XMLPrimitives.ifThenElse _v4_innerMatch
    (XMLPrimitives.ifThenElse _v5_columnMatch (XMLPrimitives.ifThenElse _v6_rowMatch _v3_payload
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) :=
  (@Bool.rec (fun (_v7_innerBranch : Bool) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (XMLPrimitives.ifThenElse _v7_innerBranch (XMLPrimitives.ifThenElse _v5_columnMatch (XMLPrimitives.ifThenElse _v6_rowMatch
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v3_payload) = (XMLPrimitives.ifThenElse
    _v7_innerBranch (XMLPrimitives.ifThenElse _v5_columnMatch (XMLPrimitives.ifThenElse _v6_rowMatch _v3_payload
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring _v3_payload) (@Bool.rec (fun (_v8_columnBranch :
    Bool) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v8_columnBranch
    (XMLPrimitives.ifThenElse _v6_rowMatch (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) _v3_payload) = (XMLPrimitives.ifThenElse _v8_columnBranch (XMLPrimitives.ifThenElse _v6_rowMatch _v3_payload
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring _v3_payload) (@Bool.rec (fun
    (_v9_rowBranch : Bool) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse
    _v9_rowBranch (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v3_payload) = (XMLPrimitives.ifThenElse _v9_rowBranch
    _v3_payload (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring _v3_payload)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring _v3_payload) _v6_rowMatch) _v5_columnMatch)
    _v4_innerMatch)

theorem sumEqualityMask (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_length)) (_v5_test : (rdpc.MatrixMultiplicationExponent.FiniteData.Array Bool _v3_length)) (_v6_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_length)) (_v8_testAgreement : ((∀ (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (And ((((_v5_test _v7_index) = true) → (_v7_index =
    _v4_selected)) : Prop) (((_v7_index = _v4_selected) → ((_v5_test _v7_index) = true)) : Prop))) : Prop)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (XMLPrimitives.ifThenElse (_v5_test _v9_index) (_v6_values
    _v9_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) = (_v6_values _v4_selected)) :=
  (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse (_v5_test _v4_selected) (_v6_values _v4_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v10_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_length (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (XMLPrimitives.ifThenElse (_v5_test _v11_index) (_v6_values
    _v11_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) _v10_nextValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_single _v1_F _v2_ring _v3_length _v4_selected (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (XMLPrimitives.ifThenElse (_v5_test _v12_index) (_v6_values
    _v12_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (fun (_v14_different : (((_v13_index = _v4_selected) →
    False) : Prop)) => ((@Bool.rec (fun (_v15_branch : Bool) => (((((_v15_branch = true) → (_v13_index = _v4_selected)) : Prop) →
    ((XMLPrimitives.ifThenElse _v15_branch (_v6_values _v13_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop)) (fun (_v16_comparisonAgreement :
    (((false = true) → (_v13_index = _v4_selected)) : Prop)) => rfl) (fun (_v17_comparisonAgreement : (((true = true) →
    (_v13_index = _v4_selected)) : Prop)) => (@False.elim ((_v6_values _v13_index) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v14_different (_v17_comparisonAgreement rfl))))
    (_v5_test _v13_index)) (And.left (_v8_testAgreement _v13_index)))))) (_v6_values _v4_selected) (@Eq.ndrec Bool true (fun
    (_v18_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse _v18_replacement (_v6_values _v4_selected)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v6_values _v4_selected))) rfl (_v5_test _v4_selected)
    (@Eq.ndrec Bool (_v5_test _v4_selected) (fun (_v19_other : Bool) => (@Eq Bool _v19_other (_v5_test _v4_selected))) rfl true
    ((And.right (_v8_testAgreement _v4_selected)) rfl))))

theorem contractMatrixRight (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) (_v7_output :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) (_v9_payload : (∀ (_v8_flatIndex :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)), _v1_F)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (fun (_v10_flatIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) _v6_left (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v10_flatIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v10_flatIndex))) _v7_output)
    (_v9_payload (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v10_flatIndex)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v10_flatIndex))))))) = (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v7_output) (PSigma.fst _v6_left))
    (_v9_payload (PSigma.mk (PSigma.snd _v6_left) (PSigma.snd _v7_output))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_columns (fun (_v11_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns _v11_column (PSigma.snd _v7_output))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v7_output)
    (PSigma.fst _v6_left)) (_v9_payload (PSigma.mk (PSigma.snd _v6_left) _v11_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) (fun (_v12_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (fun (_v13_flatIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) _v6_left (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v13_flatIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_flatIndex))) _v7_output)
    (_v9_payload (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v13_flatIndex)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v13_flatIndex))))))) _v12_nextValue)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_columns (fun (_v14_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_inner (fun (_v15_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) _v6_left (PSigma.mk _v15_innerIndex _v14_column) _v7_output) (_v9_payload (PSigma.mk _v15_innerIndex
    _v14_column))))))) (fun (_v16_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) (fun (_v17_flatIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) _v6_left (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v17_flatIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v17_flatIndex))) _v7_output)
    (_v9_payload (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v17_flatIndex)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v17_flatIndex))))))) _v16_nextValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finProductEquiv _v1_F _v2_ring _v4_inner _v5_columns (fun
    (_v18_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (fun (_v19_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows
    _v5_columns _v4_inner) _v6_left (PSigma.mk _v18_innerIndex _v19_column) _v7_output) (_v9_payload (PSigma.mk _v18_innerIndex
    _v19_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_columns (fun (_v20_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns _v20_column (PSigma.snd _v7_output))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v7_output)
    (PSigma.fst _v6_left)) (_v9_payload (PSigma.mk (PSigma.snd _v6_left) _v20_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v5_columns (fun (_v21_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_inner (fun (_v22_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) _v6_left (PSigma.mk _v22_innerIndex _v21_column) _v7_output) (_v9_payload (PSigma.mk _v22_innerIndex
    _v21_column)))))) (fun (_v23_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) =>
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns _v23_column (PSigma.snd
    _v7_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    _v7_output) (PSigma.fst _v6_left)) (_v9_payload (PSigma.mk (PSigma.snd _v6_left) _v23_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (fun (_v24_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_inner (fun (_v25_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd _v6_left) _v25_innerIndex)
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns _v24_column (PSigma.snd
    _v7_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    _v7_output) (PSigma.fst _v6_left)) (_v9_payload (PSigma.mk _v25_innerIndex _v24_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v26_nextValue : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_inner (fun (_v27_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows
    _v5_columns _v4_inner) _v6_left (PSigma.mk _v27_innerIndex _v24_column) _v7_output) (_v9_payload (PSigma.mk _v27_innerIndex
    _v24_column))))) _v26_nextValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_inner (fun
    (_v28_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) _v6_left (PSigma.mk _v28_innerIndex _v24_column) _v7_output) (_v9_payload (PSigma.mk _v28_innerIndex
    _v24_column)))) (fun (_v29_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd _v6_left)
    _v29_innerIndex) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns _v24_column
    (PSigma.snd _v7_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst _v7_output) (PSigma.fst _v6_left)) (_v9_payload (PSigma.mk _v29_innerIndex _v24_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v30_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (indicatorPayload _v1_F _v2_ring (_v9_payload (PSigma.mk
    _v30_innerIndex _v24_column)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd _v6_left)
    _v30_innerIndex) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns _v24_column (PSigma.snd _v7_output))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v7_output) (PSigma.fst _v6_left)))))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns _v24_column (PSigma.snd
    _v7_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    _v7_output) (PSigma.fst _v6_left)) (_v9_payload (PSigma.mk (PSigma.snd _v6_left) _v24_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (sumEqualityMask _v1_F _v2_ring _v4_inner (PSigma.snd _v6_left) (fun (_v31_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v4_inner (PSigma.snd _v6_left) _v31_innerIndex)) (fun (_v32_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inner)) => (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns _v24_column
    (PSigma.snd _v7_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst _v7_output) (PSigma.fst _v6_left)) (_v9_payload (PSigma.mk _v32_innerIndex _v24_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (fun (_v33_candidate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (And.intro (fun
    (_v34_certificate : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd _v6_left)
    _v33_candidate) = true)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner) (PSigma.snd _v6_left) (fun
    (_v35_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner) _v35_other (PSigma.snd _v6_left))) rfl _v33_candidate ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_inner (PSigma.snd _v6_left) _v33_candidate))
    _v34_certificate))) (fun (_v36_certificate : (_v33_candidate = (PSigma.snd _v6_left))) => ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_inner (PSigma.snd _v6_left) _v33_candidate)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner) _v33_candidate (fun (_v37_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inner) _v37_other _v33_candidate)) rfl (PSigma.snd _v6_left) _v36_certificate)))))))))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v7_output) (PSigma.fst _v6_left))
    (_v9_payload (PSigma.mk (PSigma.snd _v6_left) (PSigma.snd _v7_output))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (sumEqualityMask _v1_F _v2_ring _v5_columns (PSigma.snd _v7_output) (fun (_v38_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns _v38_column (PSigma.snd _v7_output))) (fun (_v39_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_columns)) => (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    _v7_output) (PSigma.fst _v6_left)) (_v9_payload (PSigma.mk (PSigma.snd _v6_left) _v39_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v40_candidate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v5_columns _v40_candidate (PSigma.snd _v7_output)))))

theorem contractMatrixCoefficient (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_output :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) (_v9_payload : (∀ (_v7_leftPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)), (∀ (_v8_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)), _v1_F))) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner) (fun (_v10_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (fun (_v11_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v10_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_rightIndex)
    _v6_output) (_v9_payload ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v10_leftIndex) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v11_rightIndex))))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_inner (fun (_v12_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (_v9_payload (PSigma.mk (PSigma.fst _v6_output)
    _v12_innerIndex) (PSigma.mk _v12_innerIndex (PSigma.snd _v6_output)))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_inner (fun (_v13_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rows (fun (_v14_rowIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v6_output)
    (PSigma.fst ((fun (_v15_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v15_typedPosition) (PSigma.mk _v14_rowIndex _v13_innerIndex)))) (_v9_payload ((fun (_v16_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v16_typedPosition) (PSigma.mk _v14_rowIndex
    _v13_innerIndex)) ((fun (_v17_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v17_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v18_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v18_typedPosition) (PSigma.mk _v14_rowIndex _v13_innerIndex))) (PSigma.snd _v6_output))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v19_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner) (fun (_v20_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (fun (_v21_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v20_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v21_rightIndex)
    _v6_output) (_v9_payload ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v20_leftIndex) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v21_rightIndex))))))) _v19_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (fun (_v22_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v6_output)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v22_leftIndex)))
    (_v9_payload ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v22_leftIndex)
    ((fun (_v23_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v23_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v22_leftIndex)) (PSigma.snd _v6_output)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))) (fun (_v24_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (fun (_v25_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (fun (_v26_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v25_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v26_rightIndex)
    _v6_output) (_v9_payload ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v25_leftIndex) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v26_rightIndex))))))) _v24_nextValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) (fun (_v27_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) (fun (_v28_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v27_leftIndex)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v28_rightIndex)
    _v6_output) (_v9_payload ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v27_leftIndex) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v28_rightIndex)))))) (fun (_v29_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v6_output) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v29_leftIndex))) (_v9_payload ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v29_leftIndex) ((fun (_v30_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v30_typedPosition) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v29_leftIndex)) (PSigma.snd
    _v6_output)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v31_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (contractMatrixRight _v1_F _v2_ring _v3_rows _v4_inner _v5_columns ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_leftIndex) _v6_output (fun
    (_v32_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v9_payload
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_leftIndex)
    _v32_rightPosition))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_inner (fun (_v33_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rows (fun (_v34_rowIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v6_output)
    (PSigma.fst ((fun (_v35_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v35_typedPosition) (PSigma.mk _v34_rowIndex _v33_innerIndex)))) (_v9_payload ((fun (_v36_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v36_typedPosition) (PSigma.mk _v34_rowIndex
    _v33_innerIndex)) ((fun (_v37_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v37_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v38_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v38_typedPosition) (PSigma.mk _v34_rowIndex _v33_innerIndex))) (PSigma.snd _v6_output))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finProductEquiv _v1_F _v2_ring _v3_rows _v4_inner (fun (_v39_rowIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v40_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v6_output) (PSigma.fst ((fun
    (_v41_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v41_typedPosition)
    (PSigma.mk _v39_rowIndex _v40_innerIndex)))) (_v9_payload ((fun (_v42_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v42_typedPosition) (PSigma.mk _v39_rowIndex
    _v40_innerIndex)) ((fun (_v43_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v43_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v44_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v44_typedPosition) (PSigma.mk _v39_rowIndex _v40_innerIndex))) (PSigma.snd _v6_output))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_inner (fun (_v45_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (_v9_payload ((fun (_v46_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v46_typedPosition) (PSigma.mk (PSigma.fst
    _v6_output) _v45_innerIndex)) ((fun (_v47_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v47_typedPosition) (PSigma.mk _v45_innerIndex (PSigma.snd _v6_output))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_inner (fun (_v48_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v3_rows (fun (_v49_rowIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v6_output)
    (PSigma.fst ((fun (_v50_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v50_typedPosition) (PSigma.mk _v49_rowIndex _v48_innerIndex)))) (_v9_payload ((fun (_v51_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v51_typedPosition) (PSigma.mk _v49_rowIndex
    _v48_innerIndex)) ((fun (_v52_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v52_typedPosition) (PSigma.mk (PSigma.snd ((fun (_v53_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v53_typedPosition) (PSigma.mk _v49_rowIndex _v48_innerIndex))) (PSigma.snd _v6_output))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun (_v54_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (_v9_payload ((fun (_v55_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v55_typedPosition) (PSigma.mk (PSigma.fst
    _v6_output) _v54_innerIndex)) ((fun (_v56_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v56_typedPosition) (PSigma.mk _v54_innerIndex (PSigma.snd _v6_output))))) (fun (_v57_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (sumEqualityMask _v1_F _v2_ring _v3_rows (PSigma.fst
    _v6_output) (fun (_v58_rowIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v6_output) _v58_rowIndex)) (fun
    (_v59_rowIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (_v9_payload ((fun (_v60_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v60_typedPosition) (PSigma.mk _v59_rowIndex
    _v57_innerIndex)) ((fun (_v61_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v61_typedPosition) (PSigma.mk _v57_innerIndex (PSigma.snd _v6_output))))) (fun (_v62_candidate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (And.intro (fun (_v63_certificate :
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v6_output) _v62_candidate) = true)) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows) (PSigma.fst _v6_output) (fun (_v64_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows) _v64_other (PSigma.fst _v6_output))) rfl _v62_candidate ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_rows (PSigma.fst _v6_output) _v62_candidate))
    _v63_certificate))) (fun (_v65_certificate : (_v62_candidate = (PSigma.fst _v6_output))) => ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_rows (PSigma.fst _v6_output) _v62_candidate)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows) _v62_candidate (fun (_v66_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows) _v66_other _v62_candidate)) rfl (PSigma.fst _v6_output) _v65_certificate)))))))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockContractions

end
