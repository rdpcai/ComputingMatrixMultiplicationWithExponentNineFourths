import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ComplexityModels

abbrev FormalCorrect (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_algorithm :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v3_rows _v4_inner _v5_columns)) : Prop :=
  (rdpc.MatrixMultiplicationExponent.MatrixFormats.FormalCorrect _v1_F _v2_ring _v3_rows _v4_inner _v5_columns _v6_algorithm)

end rdpc.MatrixMultiplicationExponent.ComplexityModels

end
