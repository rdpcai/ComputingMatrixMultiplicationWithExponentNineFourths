import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.RankComplexity.MatrixPowers
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.TensorCalculus

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.IntegralUpperBounds.OrderPowers

def unitMatrixDecomposition (_v1_R : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_R)) :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (PSigma.mk (fun (_v3_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v4_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R
    _v2_ring))) (PSigma.mk (fun (_v5_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v6_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R
    _v2_ring))) (PSigma.mk (fun (_v7_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v8_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R
    _v2_ring))) (fun (_v9_left : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v10_right : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v11_output :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec _v1_R
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (fun (_v12_nextValue : _v1_R) => (@Eq _v1_R
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_left
    _v10_right _v11_output) _v12_nextValue)) (@Eq.ndrec _v1_R (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v11_output) (PSigma.fst _v9_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring)) (fun (_v13_nextValue : _v1_R) => (@Eq _v1_R
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_left
    _v10_right _v11_output) _v13_nextValue)) (@Eq.ndrec _v1_R (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd _v10_right) (PSigma.snd _v11_output))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v11_output) (PSigma.fst _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring)) (fun (_v14_nextValue : _v1_R) => (@Eq _v1_R
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_left
    _v10_right _v11_output) _v14_nextValue)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    _v9_left) (PSigma.fst _v10_right)) (fun (_v15_replacement : Bool) => (@Eq _v1_R (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd _v9_left) (PSigma.fst _v10_right))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    _v10_right) (PSigma.snd _v11_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v11_output) (PSigma.fst _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (XMLPrimitives.ifThenElse
    _v15_replacement (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    _v10_right) (PSigma.snd _v11_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v11_output) (PSigma.fst _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd _v9_left) (PSigma.fst _v10_right))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v16_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v16_replacement (PSigma.fst _v10_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique (PSigma.fst _v10_right))
    (PSigma.snd _v9_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique (PSigma.snd _v9_left)))))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v11_output) (PSigma.fst _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd _v10_right) (PSigma.snd _v11_output)) (fun
    (_v17_replacement : Bool) => (@Eq _v1_R (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    _v10_right) (PSigma.snd _v11_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v11_output) (PSigma.fst _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring)) (XMLPrimitives.ifThenElse _v17_replacement (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v11_output) (PSigma.fst _v9_left))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd _v10_right) (PSigma.snd _v11_output))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v18_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v18_replacement (PSigma.snd _v11_output))) (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique (PSigma.snd
    _v11_output)) (PSigma.snd _v10_right) (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique (PSigma.snd _v10_right))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v11_output) (PSigma.fst _v9_left)) (fun (_v19_replacement
    : Bool) => (@Eq _v1_R (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v11_output) (PSigma.fst _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (XMLPrimitives.ifThenElse _v19_replacement
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_R _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v11_output) (PSigma.fst _v9_left))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v20_replacement : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v20_replacement (PSigma.fst _v9_left))) (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique (PSigma.fst _v9_left))
    (PSigma.fst _v11_output) (rdpc.MatrixMultiplicationExponent.FiniteData.finOneUnique (PSigma.fst _v11_output))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v21_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)))) (@Eq.ndrec _v1_R (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v22_term
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)))) (fun (_v23_other : _v1_R) => (@Eq
    _v1_R _v23_other (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v24_term
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (@Eq.ndrec _v1_R
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (fun (_v25_nextValue : _v1_R) => (@Eq _v1_R
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v26_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)))) _v25_nextValue)) (@Eq.ndrec _v1_R (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (fun (_v27_nextValue : _v1_R) => (@Eq _v1_R
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v28_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)))) _v27_nextValue)) (@Eq.ndrec _v1_R (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (fun (_v29_nextValue : _v1_R) => (@Eq
    _v1_R (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v30_term
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)))) _v29_nextValue)) (@Eq.ndrec _v1_R
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v31_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring))))) (fun (_v32_nextValue : _v1_R) => (@Eq _v1_R (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v33_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)))) _v32_nextValue))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_R _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (fun (_v34_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)) (@Eq.ndrec _v1_R
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_R _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v35_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)))) (fun (_v36_replacement : _v1_R) => (@Eq _v1_R (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_R _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v37_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) _v36_replacement))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_zero _v1_R _v2_ring (fun (_v38_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_R _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_R _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_R _v2_ring)))))))))))

def matrixPowerDecomposition (_v1_R : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_R))
    (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_power : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_decomposition :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_R _v2_ring _v3_rows _v4_columns _v5_inner
    _v6_rank)) : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v7_power) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_columns _v7_power) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_inner _v7_power)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_rank _v7_power)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v9_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_columns _v9_bound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_inner _v9_bound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_rank _v9_bound))) (unitMatrixDecomposition _v1_R _v2_ring) (fun
    (_v10_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_induction :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_columns _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v5_inner _v10_previous)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_rank _v10_previous))) =>
    (rdpc.MatrixMultiplicationExponent.RankComplexity.MatrixPowers.matrixProductDecomposition _v1_R _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_rows _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v5_inner _v10_previous) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_columns _v10_previous) _v3_rows _v5_inner
    _v4_columns (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_rank _v10_previous) _v6_rank _v11_induction
    _v8_decomposition))) _v7_power)

end rdpc.MatrixMultiplicationExponent.IntegralUpperBounds.OrderPowers

end
