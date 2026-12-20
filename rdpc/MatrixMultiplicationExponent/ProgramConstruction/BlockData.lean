import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData

def matrixCoefficientTensor (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_inner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v5_inner _v4_columns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns)) :=
  (fun (_v6_left : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v5_inner)) => (fun (_v7_right :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)) => (fun (_v8_output :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns)) =>
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixTensor _v1_F _v2_ring _v5_inner _v4_columns _v3_rows) _v6_left
    _v7_right (PSigma.mk (PSigma.snd _v8_output) (PSigma.fst _v8_output))))))

abbrev MatrixRankDecomposition (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rankBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v5_inner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v5_inner _v4_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_columns) _v2_ring (matrixCoefficientTensor _v1_F _v2_ring
    _v3_rows _v4_columns _v5_inner) _v6_rankBound)

def powerCost (_v1_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_rankBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v7_previousExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_induction : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_rankBound
    _v8_induction) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_rankBound) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_columns) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v2_columns) _v7_previousExponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_inner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_rows _v3_inner)
    _v7_previousExponent))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_columns _v3_inner) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_columns _v3_inner) _v7_previousExponent))))))) _v5_exponent)

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.BlockData

end
