import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.RankComplexity.VolumeCoordinates
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums
import rdpc.MatrixMultiplicationExponent.TensorCalculus

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.RankComplexity

opaque volumeDecomposition (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F _v2_ring _v3_rows _v4_columns _v5_inner
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns)
    _v5_inner)) :=
  (PSigma.mk (fun (_v6_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) _v5_inner))) => (fun (_v7_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_inner)) => (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v6_term)))) (PSigma.fst _v7_position))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v7_position)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) _v5_inner)) _v6_term)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (PSigma.mk (fun (_v8_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) _v5_inner))) => (fun (_v9_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)) => (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v8_term)) (PSigma.fst _v9_position))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd _v9_position)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v8_term))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    (PSigma.mk (fun (_v10_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns)
    _v5_inner))) => (fun (_v11_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns)) =>
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v10_term)))) (PSigma.snd _v11_position))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) (PSigma.fst _v11_position)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v10_term))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun
    (_v12_left : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_inner)) => (fun (_v13_right :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)) => (fun (_v14_output :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) _v5_inner) (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v15_index)))) (PSigma.fst _v12_left))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v15_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v15_index)) (PSigma.fst _v13_right))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd _v13_right)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v15_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v15_index)))) (PSigma.snd _v14_output))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) (PSigma.fst _v14_output) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v15_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun
    (_v16_endpoint : _v1_F) => (@Eq _v1_F _v16_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns)
    _v5_inner) (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns)
    _v5_inner))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v17_index)))) (PSigma.fst _v12_left))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v17_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v17_index)) (PSigma.fst _v13_right))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd _v13_right)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v17_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v17_index)))) (PSigma.snd _v14_output))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) (PSigma.fst _v14_output) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v17_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))) rfl
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner (PSigma.snd _v12_left)
    (PSigma.fst _v13_right)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns
    (PSigma.snd _v13_right) (PSigma.snd _v14_output)) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v14_output) (PSigma.fst _v12_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v2_ring _v5_inner _v4_columns _v3_rows (fun
    (_v18_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (fun (_v19_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v20_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left)
    _v18_innerIndex) ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd
    _v13_right) _v19_column)) ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows)
    (PSigma.fst _v14_output) _v20_row)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_inner _v18_innerIndex (PSigma.fst _v13_right)) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns _v19_column (PSigma.snd _v14_output))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows _v20_row (PSigma.fst _v12_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))) (fun (_v21_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) _v5_inner) (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v22_index)))) (PSigma.fst _v12_left))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v22_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v22_index)) (PSigma.fst _v13_right))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd _v13_right)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v22_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v22_index)))) (PSigma.snd _v14_output))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) (PSigma.fst _v14_output) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v22_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    _v21_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v2_ring _v5_inner
    _v4_columns _v3_rows (fun (_v23_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (fun
    (_v24_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v25_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows _v25_row (PSigma.fst _v12_left))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left)
    _v23_innerIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner _v23_innerIndex (PSigma.fst _v13_right))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd _v13_right)
    _v24_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns _v24_column (PSigma.snd _v14_output))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) (PSigma.fst _v14_output) _v25_row)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))) (fun (_v26_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) _v5_inner) (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) _v5_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v27_index)))) (PSigma.fst _v12_left))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v27_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v27_index)) (PSigma.fst _v13_right))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd _v13_right)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_columns) _v5_inner)) _v27_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v27_index)))) (PSigma.snd _v14_output))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) (PSigma.fst _v14_output) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_columns) _v5_inner)) _v27_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    _v26_endpoint)) (VolumeCoordinates.sum_volume_indices _v1_F _v2_ring _v3_rows _v4_columns _v5_inner (fun (_v28_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (fun (_v29_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v30_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows _v30_row (PSigma.fst _v12_left))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left)
    _v28_innerIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner _v28_innerIndex (PSigma.fst _v13_right))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd _v13_right)
    _v29_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns _v29_column (PSigma.snd _v14_output))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) (PSigma.fst _v14_output) _v30_row)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_F _v2_ring _v5_inner _v4_columns _v3_rows (fun
    (_v31_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (fun (_v32_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v33_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left)
    _v31_innerIndex) ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd
    _v13_right) _v32_column)) ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows)
    (PSigma.fst _v14_output) _v33_row)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_inner _v31_innerIndex (PSigma.fst _v13_right)) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns _v32_column (PSigma.snd _v14_output))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows _v33_row (PSigma.fst _v12_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree_congr _v1_F _v2_ring _v5_inner _v4_columns _v3_rows (fun
    (_v34_innerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (fun (_v35_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v36_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows _v36_row (PSigma.fst _v12_left))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left)
    _v34_innerIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner _v34_innerIndex (PSigma.fst _v13_right))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd _v13_right)
    _v35_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns _v35_column (PSigma.snd _v14_output))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) (PSigma.fst _v14_output) _v36_row)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v37_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (fun (_v38_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v39_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left)
    _v37_innerIndex) ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd
    _v13_right) _v38_column)) ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows)
    (PSigma.fst _v14_output) _v39_row)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_inner _v37_innerIndex (PSigma.fst _v13_right)) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns _v38_column (PSigma.snd _v14_output))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows _v39_row (PSigma.fst _v12_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v40_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (fun (_v41_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v42_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (VolumeCoordinates.cycle_mask_product _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows _v42_row (PSigma.fst _v12_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner _v40_innerIndex (PSigma.fst _v13_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns _v41_column (PSigma.snd _v14_output))
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v5_inner) (PSigma.snd _v12_left)
    _v40_innerIndex) ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v4_columns) (PSigma.snd
    _v13_right) _v41_column) ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.linearIdentity _v1_F _v2_ring _v3_rows) (PSigma.fst
    _v14_output) _v42_row))))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner
    (PSigma.snd _v12_left) (PSigma.fst _v13_right)) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns (PSigma.snd _v13_right) (PSigma.snd _v14_output))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst _v14_output)
    (PSigma.fst _v12_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree_identity _v1_F _v2_ring _v5_inner _v4_columns _v3_rows
    (PSigma.snd _v12_left) (PSigma.snd _v13_right) (PSigma.fst _v14_output) (fun (_v43_innerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_inner)) => (fun (_v44_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (fun (_v45_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_inner _v43_innerIndex (PSigma.fst _v13_right))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_columns _v44_column (PSigma.snd
    _v14_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows _v45_row
    (PSigma.fst _v12_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))))))))))

end rdpc.MatrixMultiplicationExponent.RankComplexity

end
