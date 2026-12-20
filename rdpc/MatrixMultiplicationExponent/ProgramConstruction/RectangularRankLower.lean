import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension
import rdpc.MatrixMultiplicationExponent.TensorCalculus

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.RectangularRankLower

theorem rightInputSliceIdentity (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_fixedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) : (And ((∀ (_v7_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))),
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v7_row))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v7_row) (PSigma.mk _v6_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v7_row)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) : Prop) ((∀ (_v8_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))),
    ((∀ (_v9_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))), ((∀ (_v10_different : (((_v8_row = _v9_column) → False) : Prop)),
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v9_column))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v8_row) (PSigma.mk _v6_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v9_column))))
    = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop)) : Prop)) : Prop)) :=
  (And.intro (fun (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row)) (PSigma.snd ((fun
    (_v12_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v12_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v13_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v13_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))))) (PSigma.fst ((fun
    (_v14_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v14_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v15_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns _v4_inner)
    ((fun (_v16_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v16_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row) ((fun (_v17_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v17_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))))) _v15_nextValue))
    (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun (_v18_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v18_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row))) (fun (_v19_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun (_v20_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v20_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))
    (PSigma.snd ((fun (_v21_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v21_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row)))))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v22_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v22_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row))))) (PSigma.fst ((fun (_v23_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v23_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v19_replacement
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row)) (PSigma.snd ((fun
    (_v24_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v24_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v25_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v25_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))))) (PSigma.fst ((fun
    (_v26_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v26_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_inner (PSigma.snd ((fun (_v27_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v27_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row)))) rfl)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v28_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v28_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row))))) (PSigma.fst ((fun (_v29_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v29_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v30_nextValue : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row)) (PSigma.snd ((fun
    (_v31_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v31_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v32_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v32_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))))) (PSigma.fst ((fun
    (_v33_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v33_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) _v30_nextValue)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))
    (PSigma.snd ((fun (_v34_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v34_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row)))))) (fun (_v35_replacement :
    Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))
    (PSigma.snd ((fun (_v36_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v36_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row)))))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v37_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v37_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row))))) (PSigma.fst ((fun (_v38_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v38_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    _v35_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    ((fun (_v39_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v39_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row))))) (PSigma.fst ((fun (_v40_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v40_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v5_columns
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))
    (PSigma.snd ((fun (_v41_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v41_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row))))))) rfl))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun (_v42_nextValue : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v43_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v43_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row))))) (PSigma.fst ((fun (_v44_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v44_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v42_nextValue)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v45_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v45_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row))))) (PSigma.fst ((fun (_v46_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v46_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v11_row)))))) (fun (_v47_replacement :
    Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    ((fun (_v48_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v48_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row))))) (PSigma.fst ((fun (_v49_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v49_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v47_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_rows (PSigma.fst
    ((fun (_v50_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v50_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v11_row))))) (PSigma.fst ((fun (_v51_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v51_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v11_row))))))) rfl)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) rfl)))) (fun
    (_v52_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns))) => (fun (_v53_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => (fun (_v54_different : (((_v52_row =
    _v53_column) → False) : Prop)) => (Or.elim (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v4_inner
    (PSigma.snd ((fun (_v55_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v55_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row))) (fun
    (_v57_testEqual : ((PSigma.snd ((fun (_v56_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v4_inner)) => _v56_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) = (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)))) => (@Eq.ndrec
    _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd
    ((fun (_v58_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v58_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v59_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v59_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun
    (_v60_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v60_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v61_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns _v4_inner)
    ((fun (_v62_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v62_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v52_row) ((fun (_v63_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v63_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) _v61_nextValue))
    (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun (_v64_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v64_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v52_row))) (fun (_v65_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun (_v66_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v66_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v52_row))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v52_row)) (PSigma.snd ((fun (_v67_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v67_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v68_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v68_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v69_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v69_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    _v65_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd
    ((fun (_v70_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v70_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v71_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v71_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun
    (_v72_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v72_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_inner (PSigma.snd ((fun (_v73_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v73_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v52_row)))) _v57_testEqual)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (Or.elim (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v5_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd ((fun
    (_v74_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v74_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (fun (_v76_testEqual : ((PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) = (PSigma.snd ((fun
    (_v75_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v75_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))))) => (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v77_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v77_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v78_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v78_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v79_nextValue : _v1_F) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd ((fun
    (_v80_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v80_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v81_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v81_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun
    (_v82_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v82_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) _v79_nextValue)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row))
    (PSigma.snd ((fun (_v83_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v83_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column)))))) (fun (_v84_replacement
    : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row))
    (PSigma.snd ((fun (_v85_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v85_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v86_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v86_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v87_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v87_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v84_replacement (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v88_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v88_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v89_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v89_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v5_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd ((fun
    (_v90_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v90_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))))) _v76_testEqual)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (Or.elim (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v3_rows (PSigma.fst ((fun
    (_v91_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v91_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v92_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v92_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column)))))) (fun (_v95_testEqual : ((PSigma.fst ((fun (_v93_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v93_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))) = (PSigma.fst ((fun (_v94_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v94_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun (_v96_nextValue : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v97_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v97_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v98_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v98_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v96_nextValue)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v99_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v99_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v100_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v100_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column)))))) (fun
    (_v101_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v102_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v102_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun
    (_v103_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v103_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v101_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_rows (PSigma.fst
    ((fun (_v104_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v104_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun
    (_v105_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v105_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))))) _v95_testEqual)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v54_different (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column)) (fun (_v106_nextValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns)) _v52_row _v106_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (fun (_v107_nextValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns)) _v52_row _v107_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (fun (_v108_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns)) _v108_other ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row))))
    rfl _v52_row ((And.left (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)))) _v52_row)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v53_column)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row) (fun (_v109_replacement :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))) _v109_replacement))) rfl ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns) ((fun (_v110_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v110_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)))) (fun
    (_v111_nextValue : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns) ((fun (_v112_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v112_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row))))
    _v111_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (fun (_v113_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (@Eq (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v4_inner _v5_columns) ((fun (_v114_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v114_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)))) ((fun (_v115_typedPosition
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v115_typedPosition) (PSigma.mk
    _v113_replacement (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v52_row)))))) rfl (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner) (PSigma.snd
    ((fun (_v116_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v116_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) (fun (_v117_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner) _v117_other (PSigma.snd ((fun (_v118_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v118_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))))) rfl (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v52_row)) _v57_testEqual)) ((fun (_v119_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v119_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (fun (_v120_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (@Eq (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v4_inner _v5_columns) ((fun (_v121_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v121_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)))) ((fun (_v122_typedPosition
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v122_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))
    _v120_replacement)))) rfl (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column)) _v76_testEqual)))) _v53_column ((And.left (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)))) _v53_column)))))) (fun
    (_v125_testUnequal : ((((PSigma.fst ((fun (_v123_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v123_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) = (PSigma.fst ((fun
    (_v124_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v124_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) → False) : Prop)) => (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v126_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v126_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v127_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v127_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column)))))) (fun
    (_v128_replacement : Bool) => ((XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((fun (_v129_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v129_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun
    (_v130_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v130_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse _v128_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl false (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower.unequalFinTestFalse
    _v3_rows (PSigma.fst ((fun (_v131_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v131_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun
    (_v132_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v132_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) _v125_testUnequal)))))) (fun (_v134_testUnequal : ((((PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) = (PSigma.snd ((fun
    (_v133_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v133_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) → False) : Prop)) => (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd ((fun
    (_v135_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v135_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (fun (_v136_replacement : Bool) => ((XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd ((fun
    (_v137_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v137_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v138_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v138_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun
    (_v139_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v139_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse _v136_replacement (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v140_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v140_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v141_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v141_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl false
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower.unequalFinTestFalse _v5_columns (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd
    ((fun (_v142_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v142_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) _v134_testUnequal))))))
    (fun (_v144_testUnequal : ((((PSigma.snd ((fun (_v143_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v143_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) = (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row))) → False) :
    Prop)) => (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun
    (_v145_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v145_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row))) (fun (_v146_replacement :
    Bool) => ((XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun
    (_v147_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v147_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd ((fun
    (_v148_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v148_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v149_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v149_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun
    (_v150_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v150_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse
    _v146_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) (PSigma.snd
    ((fun (_v151_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v151_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v53_column))))))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v152_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v152_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((fun (_v153_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v153_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v53_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl false
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower.unequalFinTestFalse _v4_inner (PSigma.snd ((fun
    (_v154_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v154_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v53_column))))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v52_row)) _v144_testUnequal))))))))

theorem innerColumnsRankLowerFromDecomposition (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field
    _v1_F)) (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_fixedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rows)) (_v8_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner _v6_rank)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)
    _v6_rank) :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.identityFactorizationDimension _v1_F _v2_field
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns) _v6_rank (fun (_v9_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (fun (_v10_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v10_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v9_row)))) (fun (_v11_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun
    (_v12_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v11_middle
    (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v12_column)))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v11_middle (PSigma.mk
    _v7_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v12_column))))))) (And.intro (fun (_v13_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v13_row))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v13_row) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))) (fun (_v14_nextValue :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) _v6_rank (fun (_v15_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => (fun (_v16_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd _v8_decomposition)) _v16_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v15_row)))) (fun
    (_v17_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v18_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v17_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v18_column)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v17_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v18_column))))))) _v13_row _v13_row)
    _v14_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v19_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v19_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v19_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v13_row))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v19_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))))))
    (fun (_v20_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) _v6_rank (fun (_v21_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => (fun (_v22_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd _v8_decomposition)) _v22_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v21_row)))) (fun
    (_v23_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v24_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v23_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v24_column)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v23_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v24_column))))))) _v13_row _v13_row)
    _v20_nextValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v25_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition))
    _v25_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v25_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v25_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))))) (fun (_v26_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v26_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v26_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v13_row))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v26_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))))
    (fun (_v27_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition))
    _v27_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))
    ((PSigma.fst _v8_decomposition) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))) (fun (_v28_nextValue :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition))
    _v27_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))))) _v28_nextValue))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)) ((PSigma.fst
    _v8_decomposition) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))) (fun (_v29_other : _v1_F)
    => (@Eq _v1_F _v29_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)) ((PSigma.fst
    _v8_decomposition) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)) ((PSigma.fst
    _v8_decomposition) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v27_middle
    (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v13_row)))) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)) ((PSigma.fst
    _v8_decomposition) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))) (fun (_v30_replacement :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)) ((PSigma.fst
    _v8_decomposition) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v30_replacement ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk
    _v7_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v13_row))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v27_middle
    (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v13_row)))) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)) ((PSigma.fst
    _v8_decomposition) _v27_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v13_row))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v13_row) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v13_row))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v13_row) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))) (fun (_v31_other : _v1_F)
    => (@Eq _v1_F _v31_other ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v13_row))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v13_row) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v6_rank (fun (_v32_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v32_middle
    (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v13_row)))) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v32_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v32_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v8_decomposition))) (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row) (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v13_row))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)) ((And.left (rightInputSliceIdentity _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v3_rows _v4_inner _v5_columns _v7_fixedCoordinate)) _v13_row))) (fun (_v33_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (fun (_v34_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns))) => (fun (_v35_different : (((_v33_row = _v34_column) → False) : Prop)) => (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v34_column))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v33_row) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))) (fun (_v36_nextValue :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) _v6_rank (fun (_v37_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => (fun (_v38_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd _v8_decomposition)) _v38_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v37_row)))) (fun
    (_v39_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v40_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v39_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v40_column)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v39_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v40_column))))))) _v33_row _v34_column)
    _v36_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v41_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v41_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v41_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v33_row))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v41_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v34_column))))))) (fun (_v42_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_inner _v5_columns) _v6_rank (fun (_v43_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns))) => (fun (_v44_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd _v8_decomposition)) _v44_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v43_row)))) (fun
    (_v45_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v46_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner _v5_columns)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v45_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v46_column)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v45_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v46_column))))))) _v33_row _v34_column)
    _v42_nextValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v47_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition))
    _v47_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v47_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v47_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))))) (fun (_v48_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v48_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v48_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v33_row))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v48_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v34_column)))))) (fun (_v49_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition))
    _v49_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row))
    ((PSigma.fst _v8_decomposition) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v8_decomposition))) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))) (fun (_v50_nextValue :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition))
    _v49_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))))) _v50_nextValue))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v49_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row)) ((PSigma.fst
    _v8_decomposition) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v8_decomposition))) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))) (fun (_v51_other :
    _v1_F) => (@Eq _v1_F _v51_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v49_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row)) ((PSigma.fst
    _v8_decomposition) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v8_decomposition))) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v49_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v49_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row)) ((PSigma.fst
    _v8_decomposition) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v49_middle
    (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v34_column)))) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v49_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v49_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row)) ((PSigma.fst
    _v8_decomposition) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))) (fun (_v52_replacement
    : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v49_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row)) ((PSigma.fst
    _v8_decomposition) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v8_decomposition))) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v52_replacement ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v49_middle (PSigma.mk
    _v7_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v34_column))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v49_middle
    (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v34_column)))) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v49_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v49_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row)) ((PSigma.fst
    _v8_decomposition) _v49_middle (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v34_column))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v33_row) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v34_column))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v33_row) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))) (fun (_v53_other :
    _v1_F) => (@Eq _v1_F _v53_other ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v34_column))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner
    _v5_columns)) _v33_row) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v6_rank (fun (_v54_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v54_middle
    (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v4_inner _v5_columns)) _v34_column)))) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v54_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v54_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))))))) ((PSigma.snd
    (PSigma.snd (PSigma.snd _v8_decomposition))) (PSigma.mk _v7_fixedCoordinate (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v34_column))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns)) _v33_row) (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v4_inner _v5_columns))
    _v34_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)) ((And.right (rightInputSliceIdentity _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns
    _v7_fixedCoordinate)) _v33_row _v34_column _v35_different)))))))

theorem outputSliceIdentity (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_fixedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) : (And ((∀ (_v7_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))),
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v7_row)) _v6_fixedCoordinate) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v7_row))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v7_row)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) : Prop) ((∀ (_v8_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))),
    ((∀ (_v9_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v5_columns))), ((∀ (_v10_different : (((_v8_row = _v9_column) → False) : Prop)),
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v9_column)) _v6_fixedCoordinate) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v9_column))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v8_row)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop)) : Prop)) : Prop)) :=
  (And.intro (fun (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns))) => (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun (_v12_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v12_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v11_row))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v11_row))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))
    (PSigma.fst ((fun (_v13_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v13_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v11_row)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v14_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns _v4_inner)
    ((fun (_v15_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v15_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate)) ((fun (_v16_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v16_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)) _v14_nextValue)) (@Eq.ndrec
    Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun (_v17_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v17_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))
    _v6_fixedCoordinate))) (PSigma.fst ((fun (_v18_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v18_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)))))) (fun (_v19_replacement :
    Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd
    ((fun (_v20_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v20_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate))) (PSigma.fst ((fun (_v21_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v4_inner _v5_columns)) => _v21_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)))))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun (_v22_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v22_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v11_row))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v11_row))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))
    (PSigma.fst ((fun (_v23_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v23_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v11_row)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    _v19_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd
    ((fun (_v24_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v24_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)) (PSigma.fst ((fun
    (_v25_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v25_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_inner (PSigma.snd ((fun (_v26_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v26_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))
    _v6_fixedCoordinate))) (PSigma.fst ((fun (_v27_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v27_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))))))) rfl))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)) (PSigma.fst ((fun
    (_v28_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v28_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v29_nextValue : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun
    (_v30_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v30_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v11_row))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v11_row))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))
    (PSigma.fst ((fun (_v31_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v31_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v11_row)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) _v29_nextValue)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((fun (_v32_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v32_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))) (fun (_v33_replacement :
    Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((fun (_v34_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v34_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)) (PSigma.fst ((fun
    (_v35_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v35_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v33_replacement (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)) (PSigma.fst ((fun
    (_v36_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v36_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v5_columns
    (PSigma.snd ((fun (_v37_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v37_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)))) rfl))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun (_v38_nextValue : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)) (PSigma.fst ((fun
    (_v39_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v39_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v38_nextValue)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)) (PSigma.fst ((fun
    (_v40_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v40_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate)))) (fun (_v41_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)) (PSigma.fst ((fun
    (_v42_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v42_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v41_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_rows (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v11_row)) (PSigma.fst ((fun
    (_v43_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v43_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v11_row)) _v6_fixedCoordinate))))) rfl)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) rfl)))) (fun
    (_v44_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v5_columns))) => (fun (_v45_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) => (fun (_v46_different : (((_v44_row = _v45_column)
    → False) : Prop)) => (Or.elim (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v4_inner (PSigma.snd ((fun
    (_v47_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v47_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate))) (PSigma.fst ((fun (_v48_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v48_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column)))))) (fun (_v51_testEqual : ((PSigma.snd ((fun (_v49_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v49_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))
    _v6_fixedCoordinate))) = (PSigma.fst ((fun (_v50_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v4_inner _v5_columns)) => _v50_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))))) => (@Eq.ndrec _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun
    (_v52_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v52_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v44_row))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))
    (PSigma.fst ((fun (_v53_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v53_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v54_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns _v4_inner)
    ((fun (_v55_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v55_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)) ((fun (_v56_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v56_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column)))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) _v54_nextValue)) (@Eq.ndrec
    Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun (_v57_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v57_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))
    _v6_fixedCoordinate))) (PSigma.fst ((fun (_v58_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v58_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column)))))) (fun (_v59_replacement
    : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner
    (PSigma.snd ((fun (_v60_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v60_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column)) _v6_fixedCoordinate))) (PSigma.fst ((fun (_v61_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v61_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns (PSigma.snd ((fun (_v62_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v62_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v63_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v63_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    _v59_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd
    ((fun (_v64_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v64_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v65_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v65_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_inner (PSigma.snd ((fun (_v66_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v66_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))
    _v6_fixedCoordinate))) (PSigma.fst ((fun (_v67_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v67_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))))) _v51_testEqual))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (Or.elim
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v5_columns (PSigma.snd ((fun (_v68_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v68_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v44_row))) (fun (_v70_testEqual : ((PSigma.snd ((fun (_v69_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v69_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column))))) = (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v44_row)))) => (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v71_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v71_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v72_nextValue : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun
    (_v73_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v73_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v44_row))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))
    (PSigma.fst ((fun (_v74_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v74_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) _v72_nextValue)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((fun (_v75_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v75_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))) (fun (_v76_replacement :
    Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((fun (_v77_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v77_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v78_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v78_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v76_replacement (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v79_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v79_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v5_columns
    (PSigma.snd ((fun (_v80_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v80_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)))) _v70_testEqual))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (Or.elim
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v81_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v81_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (fun (_v83_testEqual : ((PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) = (PSigma.fst ((fun
    (_v82_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v82_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate))))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (fun (_v84_nextValue : _v1_F) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v85_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v85_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v84_nextValue)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v86_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v86_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (fun (_v87_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v88_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v88_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v87_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_rows (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v89_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v89_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate))))) _v83_testEqual)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v46_different (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column)) (fun (_v90_nextValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v5_columns)) _v44_row _v90_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (fun (_v91_nextValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v5_columns)) _v44_row _v91_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (fun (_v92_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v5_columns)) _v92_other ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))))
    rfl _v44_row ((And.left (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)))) _v44_row)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row) (fun (_v93_replacement :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))) _v93_replacement))) rfl ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns) ((fun (_v94_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v94_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)))) (fun
    (_v95_nextValue : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns) ((fun (_v96_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v96_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))))
    _v95_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (fun (_v97_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (@Eq (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v5_columns) ((fun (_v98_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v98_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v44_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v44_row)))) ((fun (_v99_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v99_typedPosition) (PSigma.mk _v97_replacement (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)))))) rfl (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))
    _v83_testEqual) ((fun (_v100_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v100_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v45_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v45_column)))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (fun
    (_v101_replacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns) ((fun (_v102_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v102_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)))) ((fun
    (_v103_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v103_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v101_replacement)))) rfl (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v45_column)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns) (PSigma.snd
    ((fun (_v104_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v104_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) (fun (_v105_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_columns) _v105_other (PSigma.snd ((fun (_v106_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v4_inner _v5_columns)) => _v106_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))))) rfl (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))
    _v70_testEqual))))) _v45_column ((And.left (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)))) _v45_column)))))) (fun
    (_v108_testUnequal : ((((PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v44_row)) = (PSigma.fst ((fun (_v107_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v107_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column)) _v6_fixedCoordinate)))) →
    False) : Prop)) => (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v109_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v109_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (fun (_v110_replacement : Bool) => ((XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v111_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v111_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse _v110_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl false (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower.unequalFinTestFalse
    _v3_rows (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v44_row)) (PSigma.fst ((fun (_v112_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner))
    => _v112_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v45_column)) _v6_fixedCoordinate))) _v108_testUnequal)))))) (fun (_v114_testUnequal : ((((PSigma.snd
    ((fun (_v113_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v113_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) = (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))) → False) :
    Prop)) => (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun
    (_v115_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v115_typedPosition)
    (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v44_row))) (fun (_v116_replacement : Bool) => ((XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun (_v117_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v117_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v44_row))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))
    (PSigma.fst ((fun (_v118_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v118_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse _v116_replacement
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v119_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v119_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl false (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower.unequalFinTestFalse
    _v5_columns (PSigma.snd ((fun (_v120_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v120_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) _v114_testUnequal)))))) (fun
    (_v123_testUnequal : ((((PSigma.snd ((fun (_v121_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v4_inner)) => _v121_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column)) _v6_fixedCoordinate))) =
    (PSigma.fst ((fun (_v122_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v122_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column)))))) → False) : Prop)) =>
    (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun (_v124_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v124_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))
    _v6_fixedCoordinate))) (PSigma.fst ((fun (_v125_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v125_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column)))))) (fun (_v126_replacement
    : Bool) => ((XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((fun
    (_v127_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v127_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate))) (PSigma.fst ((fun (_v128_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v128_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column)))))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns (PSigma.snd ((fun (_v129_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v129_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v130_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v130_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse
    _v126_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd
    ((fun (_v131_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v131_typedPosition) (PSigma.mk _v6_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v45_column))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v44_row)) (PSigma.fst ((fun
    (_v132_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v132_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl false
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower.unequalFinTestFalse _v4_inner (PSigma.snd ((fun
    (_v133_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v133_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v45_column)) _v6_fixedCoordinate))) (PSigma.fst ((fun (_v134_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v134_typedPosition) (PSigma.mk
    _v6_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v45_column))))) _v123_testUnequal))))))))

theorem rowsColumnsRankLowerFromDecomposition (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field
    _v1_F)) (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_fixedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_inner)) (_v8_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner _v6_rank)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns)
    _v6_rank) :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.identityFactorizationDimension _v1_F _v2_field
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns) _v6_rank (fun (_v9_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    (fun (_v10_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v10_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v9_row)))) (fun (_v11_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun
    (_v12_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v5_columns))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v11_middle
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v12_column)) _v7_fixedCoordinate)) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v11_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v12_column))))))) (And.intro (fun (_v13_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) => (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))
    _v7_fixedCoordinate) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)) (fun (_v14_nextValue : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns) _v6_rank (fun (_v15_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) => (fun (_v16_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition)))
    _v16_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v15_row))))
    (fun (_v17_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v18_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v17_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v18_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd _v8_decomposition)) _v17_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v18_column))))))) _v13_row _v13_row)
    _v14_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v19_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v19_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd _v8_decomposition)) _v19_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v19_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v13_row))))) (fun (_v20_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns) _v6_rank (fun (_v21_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) => (fun (_v22_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition)))
    _v22_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v21_row))))
    (fun (_v23_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v24_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v23_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v24_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd _v8_decomposition)) _v23_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v24_column))))))) _v13_row _v13_row)
    _v20_nextValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v25_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v25_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v13_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v25_middle
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v13_row)) _v7_fixedCoordinate)) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v25_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)))))))
    (fun (_v26_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v26_middle
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v13_row)) _v7_fixedCoordinate)) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v26_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)))))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v26_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)))) (fun (_v27_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v27_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v13_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v27_middle
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v13_row)) _v7_fixedCoordinate)) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))
    _v7_fixedCoordinate) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))
    _v7_fixedCoordinate) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)) (fun (_v28_other : _v1_F) =>
    (@Eq _v1_F _v28_other ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))
    _v7_fixedCoordinate) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v6_rank (fun (_v29_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v29_middle
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v13_row)) _v7_fixedCoordinate)) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v29_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)))))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v29_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row))))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v8_decomposition))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v13_row)) _v7_fixedCoordinate)
    (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v13_row))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v13_row)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)) ((And.left (outputSliceIdentity _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns
    _v7_fixedCoordinate)) _v13_row))) (fun (_v30_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) => (fun (_v31_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    (fun (_v32_different : (((_v30_row = _v31_column) → False) : Prop)) => (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column))
    _v7_fixedCoordinate) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v30_row)) (fun (_v33_nextValue : _v1_F)
    => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns) _v6_rank (fun (_v34_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) => (fun (_v35_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition)))
    _v35_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v34_row))))
    (fun (_v36_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v37_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v36_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v37_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd _v8_decomposition)) _v36_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v37_column))))))) _v30_row _v31_column)
    _v33_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v38_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v38_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd _v8_decomposition)) _v38_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column))))) ((PSigma.fst (PSigma.snd
    (PSigma.snd _v8_decomposition))) _v38_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v5_columns)) _v30_row))))) (fun (_v39_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns) _v6_rank (fun (_v40_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) => (fun (_v41_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition)))
    _v41_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v40_row))))
    (fun (_v42_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v43_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v5_columns))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v42_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v43_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd _v8_decomposition)) _v42_middle (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v43_column))))))) _v30_row _v31_column)
    _v39_nextValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v44_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v44_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v30_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v44_middle
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v31_column)) _v7_fixedCoordinate)) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v44_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v31_column))))))) (fun (_v45_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v45_middle
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v31_column)) _v7_fixedCoordinate)) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v45_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column)))))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v45_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v30_row)))) (fun (_v46_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v8_decomposition))) _v46_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v30_row)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v46_middle
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v31_column)) _v7_fixedCoordinate)) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v46_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v31_column)))))))) ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column))
    _v7_fixedCoordinate) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v30_row)) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column))
    _v7_fixedCoordinate) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v30_row)) (fun (_v47_other : _v1_F) =>
    (@Eq _v1_F _v47_other ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) (PSigma.mk
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column))
    _v7_fixedCoordinate) (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v30_row)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v6_rank (fun (_v48_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v48_middle
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v31_column)) _v7_fixedCoordinate)) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v48_middle (PSigma.mk _v7_fixedCoordinate
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column)))))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v48_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v30_row))))) ((PSigma.snd (PSigma.snd
    (PSigma.snd _v8_decomposition))) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns)) _v31_column)) _v7_fixedCoordinate)
    (PSigma.mk _v7_fixedCoordinate (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v5_columns)) _v31_column))) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v5_columns))
    _v30_row)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)) ((And.right (outputSliceIdentity _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns
    _v7_fixedCoordinate)) _v30_row _v31_column _v32_different)))))))

theorem leftInputSliceIdentity (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_fixedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) : (And ((∀ (_v7_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))),
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns
    _v4_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v7_row) (PSigma.mk
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v7_row))
    _v6_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v7_row)) _v6_fixedCoordinate)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    : Prop) ((∀ (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))), ((∀ (_v9_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))), ((∀ (_v10_different : (((_v8_row = _v9_column) →
    False) : Prop)), (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows
    _v5_columns _v4_inner) ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v8_row) (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v9_column)) _v6_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v9_column)) _v6_fixedCoordinate)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop)) : Prop)) : Prop)) :=
  (And.intro (fun (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner))) => (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns (PSigma.snd ((fun (_v12_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v12_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row)) _v6_fixedCoordinate)))
    (PSigma.snd ((fun (_v13_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v13_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row)) _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v14_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v14_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v15_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns _v4_inner)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row) ((fun
    (_v16_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v16_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate)) ((fun (_v17_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v17_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row)) _v6_fixedCoordinate)))
    _v15_nextValue)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row)) (PSigma.fst ((fun
    (_v18_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v18_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate)))) (fun (_v19_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row)) (PSigma.fst ((fun
    (_v20_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v20_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns (PSigma.snd ((fun (_v21_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v21_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row)) _v6_fixedCoordinate)))
    (PSigma.snd ((fun (_v22_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v22_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row)) _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v23_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v23_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    _v19_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd
    ((fun (_v24_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v24_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row)) _v6_fixedCoordinate))) (PSigma.snd ((fun (_v25_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v25_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row))
    _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((fun (_v26_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v26_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row)) (PSigma.fst ((fun
    (_v27_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v27_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate))))) rfl)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (@Eq.ndrec
    _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v28_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v28_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v11_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v29_nextValue : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun
    (_v30_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v30_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate))) (PSigma.snd ((fun (_v31_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v5_columns)) => _v31_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row)) _v6_fixedCoordinate))))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v32_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v32_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v11_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) _v29_nextValue)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns
    (PSigma.snd ((fun (_v33_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v33_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row)) _v6_fixedCoordinate))) (PSigma.snd ((fun (_v34_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v34_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row))
    _v6_fixedCoordinate)))) (fun (_v35_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun (_v36_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v36_typedPosition) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row))
    _v6_fixedCoordinate))) (PSigma.snd ((fun (_v37_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v37_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row)) _v6_fixedCoordinate))))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v38_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v38_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v11_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v35_replacement (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v39_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v39_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v5_columns
    (PSigma.snd ((fun (_v40_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v40_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row)) _v6_fixedCoordinate))) (PSigma.snd ((fun (_v41_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v41_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row))
    _v6_fixedCoordinate))))) rfl)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun (_v42_nextValue : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v43_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v43_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v11_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v42_nextValue)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v44_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v44_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row))) (fun (_v45_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v46_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v46_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v11_row))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v11_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v45_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_rows (PSigma.fst
    ((fun (_v47_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v47_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v11_row)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v11_row)))) rfl)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) rfl)))) (fun
    (_v48_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows
    _v4_inner))) => (fun (_v49_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => (fun (_v50_different : (((_v48_row = _v49_column) →
    False) : Prop)) => (Or.elim (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v4_inner (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (PSigma.fst ((fun
    (_v51_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v51_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate)))) (fun (_v53_testEqual : ((PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) = (PSigma.fst ((fun
    (_v52_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v52_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate))))) => (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun (_v54_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v54_typedPosition) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.snd ((fun (_v55_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v55_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate))))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v56_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v56_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v57_nextValue : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_rows _v5_columns _v4_inner)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row) ((fun
    (_v58_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v58_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate)) ((fun (_v59_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v59_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))
    _v57_nextValue)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (PSigma.fst ((fun
    (_v60_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v60_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate)))) (fun (_v61_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (PSigma.fst ((fun
    (_v62_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v62_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns (PSigma.snd ((fun (_v63_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v63_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))
    (PSigma.snd ((fun (_v64_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v64_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v49_column)) _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v65_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v65_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    _v61_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd
    ((fun (_v66_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v66_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v49_column)) _v6_fixedCoordinate))) (PSigma.snd ((fun (_v67_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v67_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((fun (_v68_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v68_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v49_column)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (PSigma.fst ((fun
    (_v69_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v69_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate))))) _v53_testEqual)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (Or.elim (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v5_columns (PSigma.snd ((fun (_v70_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v70_typedPosition) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.snd ((fun (_v71_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v71_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))) (fun
    (_v74_testEqual : ((PSigma.snd ((fun (_v72_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v72_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate))) =
    (PSigma.snd ((fun (_v73_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v73_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v49_column)) _v6_fixedCoordinate))))) => (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v75_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v75_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v76_nextValue : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun
    (_v77_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v77_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate))) (PSigma.snd ((fun (_v78_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v78_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((fun (_v79_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v79_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v49_column)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v76_nextValue)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun (_v80_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v80_typedPosition) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.snd ((fun (_v81_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v81_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))) (fun
    (_v82_replacement : Bool) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns (PSigma.snd ((fun (_v83_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v83_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))
    (PSigma.snd ((fun (_v84_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v84_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v49_column)) _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v85_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v85_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v82_replacement (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v86_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v86_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v5_columns
    (PSigma.snd ((fun (_v87_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v87_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v49_column)) _v6_fixedCoordinate))) (PSigma.snd ((fun (_v88_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v88_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))))) _v74_testEqual)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (Or.elim
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v3_rows (PSigma.fst ((fun (_v89_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v89_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (fun (_v91_testEqual : ((PSigma.fst ((fun (_v90_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v90_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) = (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row)))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (fun
    (_v92_nextValue : _v1_F) => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_rows (PSigma.fst ((fun (_v93_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v93_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) _v92_nextValue)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((fun (_v94_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v94_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v49_column)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row))) (fun (_v95_replacement : Bool)
    => (@Eq _v1_F (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun
    (_v96_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v96_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v95_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_rows (PSigma.fst
    ((fun (_v97_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v97_typedPosition)
    (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v48_row)))) _v91_testEqual)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v50_different (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) (fun (_v98_nextValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))
    _v48_row _v98_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (fun (_v99_nextValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))
    _v48_row _v99_nextValue)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (fun (_v100_other :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))
    _v100_other ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)))
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)))) rfl _v48_row
    ((And.left (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))))
    _v48_row)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)))
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row) (fun (_v101_replacement :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))) _v101_replacement))) rfl ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner) ((fun (_v102_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v102_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)))) (fun
    (_v103_nextValue : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner) ((fun (_v104_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => _v104_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)))) _v103_nextValue))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (fun (_v105_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (@Eq (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner) ((fun (_v106_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v106_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v48_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v48_row)))) ((fun (_v107_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v4_inner)) => _v107_typedPosition) (PSigma.mk _v105_replacement (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)))))) rfl (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows) (PSigma.fst ((fun (_v108_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v108_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (fun (_v109_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows) _v109_other (PSigma.fst ((fun (_v110_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v110_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))))) rfl (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row)) _v91_testEqual)) ((fun (_v111_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => _v111_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (fun (_v112_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (@Eq (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner) ((fun (_v113_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) =>
    _v113_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v48_row)))) ((fun (_v114_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v4_inner)) => _v114_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v112_replacement)))) rfl
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v53_testEqual)))) _v49_column ((And.left (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)))) _v49_column)))))) (fun (_v116_testUnequal
    : ((((PSigma.fst ((fun (_v115_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v115_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate))) = (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row))) → False) : Prop)) => (@Eq.ndrec
    Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v117_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v117_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (fun (_v118_replacement : Bool) => ((XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v119_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v119_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse _v118_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl false (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower.unequalFinTestFalse
    _v3_rows (PSigma.fst ((fun (_v120_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns))
    => _v120_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) _v116_testUnequal)))))) (fun
    (_v123_testUnequal : ((((PSigma.snd ((fun (_v121_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v4_inner _v5_columns)) => _v121_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate))) =
    (PSigma.snd ((fun (_v122_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v122_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))) → False) : Prop)) => (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd ((fun (_v124_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v124_typedPosition) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.snd ((fun (_v125_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows
    _v5_columns)) => _v125_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))) (fun
    (_v126_replacement : Bool) => ((XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns (PSigma.snd ((fun (_v127_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v127_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))
    (PSigma.snd ((fun (_v128_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v128_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v129_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v129_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse _v126_replacement (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v130_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v130_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl false (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower.unequalFinTestFalse
    _v5_columns (PSigma.snd ((fun (_v131_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v131_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))
    (PSigma.snd ((fun (_v132_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v132_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate))) _v123_testUnequal)))))) (fun (_v134_testUnequal : ((((PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) = (PSigma.fst ((fun
    (_v133_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v133_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate)))) → False) : Prop)) => (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (PSigma.fst ((fun
    (_v135_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v135_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate)))) (fun (_v136_replacement : Bool) => ((XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (PSigma.fst ((fun
    (_v137_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v137_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_columns (PSigma.snd ((fun (_v138_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner
    _v5_columns)) => _v138_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))
    (PSigma.snd ((fun (_v139_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v139_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows (PSigma.fst ((fun (_v140_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v140_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows
    _v4_inner)) _v48_row))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse
    _v136_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_columns (PSigma.snd
    ((fun (_v141_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) =>
    _v141_typedPosition) (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate))) (PSigma.snd ((fun (_v142_typedPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) => _v142_typedPosition) (PSigma.mk (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v49_column))
    _v6_fixedCoordinate)))) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_rows
    (PSigma.fst ((fun (_v143_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)) =>
    _v143_typedPosition) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v49_column)) _v6_fixedCoordinate))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl false
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower.unequalFinTestFalse _v4_inner (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v48_row)) (PSigma.fst ((fun
    (_v144_typedPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => _v144_typedPosition)
    (PSigma.mk (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner))
    _v49_column)) _v6_fixedCoordinate))) _v134_testUnequal))))))))

theorem rowsInnerRankLowerFromDecomposition (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field
    _v1_F)) (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_fixedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_columns)) (_v8_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner _v6_rank)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    _v6_rank) :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.identityFactorizationDimension _v1_F _v2_field
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) _v6_rank (fun (_v9_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (fun (_v10_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst _v8_decomposition)
    _v10_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v9_row)))) (fun
    (_v11_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v12_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v11_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v12_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v11_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v12_column)) _v7_fixedCoordinate)))))
    (And.intro (fun (_v13_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)) (fun (_v14_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner) _v6_rank (fun (_v15_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => (fun (_v16_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst _v8_decomposition) _v16_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v15_row)))) (fun (_v17_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v18_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v17_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v18_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v17_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v18_column)) _v7_fixedCoordinate)))))
    _v13_row _v13_row) _v14_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v19_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v19_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v19_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v19_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate))))) (fun
    (_v20_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) _v6_rank (fun (_v21_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (fun (_v22_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst _v8_decomposition)
    _v22_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v21_row)))) (fun
    (_v23_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v24_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v23_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v24_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v23_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v24_column)) _v7_fixedCoordinate)))))
    _v13_row _v13_row) _v20_nextValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v25_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v25_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v25_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v25_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate))))) (fun
    (_v26_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v26_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) ((PSigma.fst
    (PSigma.snd _v8_decomposition)) _v26_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v26_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)))) (fun
    (_v27_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v27_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) ((PSigma.fst
    (PSigma.snd _v8_decomposition)) _v27_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate))) (fun
    (_v28_other : _v1_F) => (@Eq _v1_F _v28_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v27_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v27_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v27_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v27_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v27_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)) (fun (_v29_other : _v1_F) => (@Eq _v1_F _v29_other
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v30_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v30_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v30_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v30_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)))))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v8_decomposition))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v13_row))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v13_row)) _v7_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)) ((And.left (leftInputSliceIdentity _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns
    _v7_fixedCoordinate)) _v13_row))) (fun (_v31_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => (fun (_v32_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (fun (_v33_different : (((_v31_row = _v32_column) → False) : Prop)) => (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)) (fun (_v34_nextValue : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v4_inner) _v6_rank (fun (_v35_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) => (fun (_v36_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst _v8_decomposition) _v36_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v35_row)))) (fun (_v37_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v38_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v37_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v38_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v37_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v38_column)) _v7_fixedCoordinate)))))
    _v31_row _v32_column) _v34_nextValue)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v39_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v39_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row)) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v39_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v39_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate))))) (fun
    (_v40_nextValue : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.matrixProductEntry
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner) _v6_rank (fun (_v41_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (fun (_v42_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => ((PSigma.fst _v8_decomposition)
    _v42_middle ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v41_row)))) (fun
    (_v43_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (fun (_v44_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v43_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v44_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v43_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v44_column)) _v7_fixedCoordinate)))))
    _v31_row _v32_column) _v40_nextValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v45_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v45_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v45_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v45_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate))))) (fun
    (_v46_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v46_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row)) ((PSigma.fst
    (PSigma.snd _v8_decomposition)) _v46_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v46_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)))) (fun
    (_v47_middle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v47_middle
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row)) ((PSigma.fst
    (PSigma.snd _v8_decomposition)) _v47_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v47_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate))) (fun
    (_v48_other : _v1_F) => (@Eq _v1_F _v48_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v47_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row)) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v47_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v47_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v47_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst (PSigma.snd _v8_decomposition)) _v47_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v47_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) ((PSigma.fst _v8_decomposition) _v47_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row)) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v47_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v47_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate))))))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)) (fun (_v49_other : _v1_F) => (@Eq _v1_F _v49_other
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v6_rank (fun (_v50_middle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((PSigma.fst _v8_decomposition) _v50_middle ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row)) ((PSigma.fst (PSigma.snd
    _v8_decomposition)) _v50_middle (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_decomposition))) _v50_middle (PSigma.mk (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)))))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v8_decomposition))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v31_row) (PSigma.mk (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_inner)) _v32_column))
    _v7_fixedCoordinate) (PSigma.mk (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_rows _v4_inner)) _v32_column)) _v7_fixedCoordinate)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)) ((And.right (leftInputSliceIdentity _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns
    _v7_fixedCoordinate)) _v31_row _v32_column _v33_different)))))))

theorem rectangularRankPairBounds (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_rowSample : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) (_v8_innerSample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) (_v9_columnSample :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) (_v10_rankBound :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLE _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner _v6_rank)) : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_inner)
    _v6_rank) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_inner
    _v5_columns) _v6_rank) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_rows _v5_columns) _v6_rank))) :=
  (Exists.elim ((And.left (rdpc.MatrixMultiplicationExponent.TensorCalculus.rankAtMost_iff_decomposition_exists _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v4_inner _v5_columns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_columns)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner) _v6_rank))
    _v10_rankBound) (fun (_v11_decomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v5_columns _v4_inner _v6_rank)) =>
    (fun (_v12_unused : True) => (And.intro (rowsInnerRankLowerFromDecomposition _v1_F _v2_field _v3_rows _v4_inner _v5_columns
    _v6_rank _v9_columnSample _v11_decomposition) (And.intro (innerColumnsRankLowerFromDecomposition _v1_F _v2_field _v3_rows
    _v4_inner _v5_columns _v6_rank _v7_rowSample _v11_decomposition) (rowsColumnsRankLowerFromDecomposition _v1_F _v2_field
    _v3_rows _v4_inner _v5_columns _v6_rank _v8_innerSample _v11_decomposition))))))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.RectangularRankLower

end
