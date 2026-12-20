import rdpc.MatrixMultiplicationExponent.BitNetworks
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.TensorCalculus

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.RankComplexity.MatrixPowers

theorem mask_mul (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_leftTest :
    Bool) (_v4_rightTest : Bool) (_v5_left : _v1_F) (_v6_right : _v1_F) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (XMLPrimitives.ifThenElse _v3_leftTest _v5_left (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)) (XMLPrimitives.ifThenElse _v4_rightTest _v6_right (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))) = (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v3_leftTest _v4_rightTest false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_left _v6_right)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) :=
  (@Bool.rec (fun (_v7_test : Bool) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (XMLPrimitives.ifThenElse _v7_test _v5_left (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (XMLPrimitives.ifThenElse _v4_rightTest _v6_right (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) =
    (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v7_test _v4_rightTest false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_left _v6_right)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v4_rightTest _v6_right
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (@Bool.rec (fun (_v8_test : Bool) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse true _v5_left
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v8_test _v6_right
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) = (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse
    true _v8_test false) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_left _v6_right)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring _v5_left) rfl _v4_rightTest) _v3_leftTest)

theorem cycle_indicator_mul (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_innerA : Bool) (_v4_innerB : Bool) (_v5_colA : Bool) (_v6_colB : Bool) (_v7_rowA : Bool) (_v8_rowB : Bool) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v3_innerA
    (XMLPrimitives.ifThenElse _v5_colA (XMLPrimitives.ifThenElse _v7_rowA (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v4_innerB (XMLPrimitives.ifThenElse _v6_colB (XMLPrimitives.ifThenElse _v8_rowB
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) = (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse
    _v3_innerA _v4_innerB false) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v5_colA _v6_colB false)
    (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v7_rowA _v8_rowB false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) :=
  (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v3_innerA _v4_innerB false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v5_colA
    (XMLPrimitives.ifThenElse _v7_rowA (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v6_colB (XMLPrimitives.ifThenElse _v8_rowB
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v9_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v3_innerA
    (XMLPrimitives.ifThenElse _v5_colA (XMLPrimitives.ifThenElse _v7_rowA (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v4_innerB (XMLPrimitives.ifThenElse _v6_colB (XMLPrimitives.ifThenElse _v8_rowB
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) _v9_endpoint)) (mask_mul _v1_F _v2_ring _v3_innerA
    _v4_innerB (XMLPrimitives.ifThenElse _v5_colA (XMLPrimitives.ifThenElse _v7_rowA
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v6_colB
    (XMLPrimitives.ifThenElse _v8_rowB (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v3_innerA _v4_innerB false) (XMLPrimitives.ifThenElse
    (XMLPrimitives.ifThenElse _v5_colA _v6_colB false) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v7_rowA _v8_rowB
    false) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v5_colA
    (XMLPrimitives.ifThenElse _v7_rowA (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v6_colB (XMLPrimitives.ifThenElse _v8_rowB
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v10_endpoint : _v1_F) => (@Eq
    _v1_F (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v3_innerA _v4_innerB false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v5_colA
    (XMLPrimitives.ifThenElse _v7_rowA (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v6_colB (XMLPrimitives.ifThenElse _v8_rowB
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse
    _v3_innerA _v4_innerB false) _v10_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v5_colA _v6_colB false) (XMLPrimitives.ifThenElse
    (XMLPrimitives.ifThenElse _v7_rowA _v8_rowB false) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v5_colA _v6_colB false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v7_rowA
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v8_rowB (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v11_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (XMLPrimitives.ifThenElse _v5_colA (XMLPrimitives.ifThenElse _v7_rowA
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v6_colB
    (XMLPrimitives.ifThenElse _v8_rowB (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) _v11_endpoint)) (mask_mul _v1_F _v2_ring _v5_colA _v6_colB (XMLPrimitives.ifThenElse _v7_rowA
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v8_rowB (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse
    _v5_colA _v6_colB false) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v7_rowA _v8_rowB false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v7_rowA
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v8_rowB (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v12_endpoint : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v5_colA _v6_colB false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v7_rowA
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v8_rowB (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v5_colA _v6_colB false) _v12_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl (XMLPrimitives.ifThenElse
    (XMLPrimitives.ifThenElse _v7_rowA _v8_rowB false) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse
    (XMLPrimitives.ifThenElse _v7_rowA _v8_rowB false) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v13_endpoint : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v7_rowA
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (XMLPrimitives.ifThenElse _v8_rowB (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) _v13_endpoint)) (mask_mul _v1_F _v2_ring _v7_rowA
    _v8_rowB (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse
    _v7_rowA _v8_rowB false) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v7_rowA _v8_rowB false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse
    _v7_rowA _v8_rowB false) _v14_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))))))

theorem finEqual_product_components (_v1_firstSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))) (_v4_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize
    _v2_secondSize))) : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize) _v3_left _v4_right) =
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v1_firstSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v4_right)) false)) :=
  (rdpc.MatrixMultiplicationExponent.BitNetworks.bool_true_iff_eq (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize) _v3_left _v4_right) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v1_firstSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v4_right)) false) (fun
    (_v5_wholeMatches : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize) _v3_left _v4_right) = true)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize
    _v2_secondSize)) _v3_left (fun (_v6_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))) => ((XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v1_firstSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v6_endpoint))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v6_endpoint)) false) = true))
    (rdpc.MatrixMultiplicationExponent.BitNetworks.bool_if_true_intro (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v1_firstSize (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)) ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v1_firstSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left))) rfl) ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left))) rfl)) _v4_right
    ((And.left (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstSize _v2_secondSize) _v3_left _v4_right)) _v5_wholeMatches))) (fun (_v7_bothMatch : ((XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v1_firstSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v4_right)) false) = true)) =>
    ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstSize _v2_secondSize) _v3_left _v4_right)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairIndex _v1_firstSize _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v4_right)) (fun (_v8_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize
    _v2_secondSize))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstSize _v2_secondSize)) _v3_left _v8_endpoint)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairIndex _v1_firstSize _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)) (fun (_v9_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize
    _v2_secondSize))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstSize _v2_secondSize)) _v3_left _v9_endpoint)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairIndex _v1_firstSize _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)) (fun (_v10_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize
    _v2_secondSize))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstSize _v2_secondSize)) _v10_endpoint (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairIndex _v1_firstSize
    _v2_secondSize (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)))) rfl _v3_left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pair_reconstruct _v1_firstSize _v2_secondSize _v3_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairIndex _v1_firstSize _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v4_right)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_secondSize) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond
    _v1_firstSize _v2_secondSize _v3_left) (fun (_v11_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_secondSize)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstSize _v2_secondSize)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairIndex _v1_firstSize _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairIndex _v1_firstSize _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right) _v11_endpoint)))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left) (fun (_v12_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_firstSize)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstSize _v2_secondSize))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairIndex _v1_firstSize _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairIndex _v1_firstSize _v2_secondSize _v12_endpoint
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right) ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v1_firstSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right))) (And.left
    (rdpc.MatrixMultiplicationExponent.BitNetworks.bool_if_true_parts (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v1_firstSize (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v4_right)) _v7_bothMatch))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v4_right) ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v4_right))) (And.right
    (rdpc.MatrixMultiplicationExponent.BitNetworks.bool_if_true_parts (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v1_firstSize (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstSize _v2_secondSize _v4_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v2_secondSize
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v3_left)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstSize _v2_secondSize _v4_right)) _v7_bothMatch)))))
    _v4_right (rdpc.MatrixMultiplicationExponent.TensorCalculus.pair_reconstruct _v1_firstSize _v2_secondSize _v4_right)))))

def splitMatrixPosition (_v1_firstRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_secondRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_firstColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_secondColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstRows
    _v2_secondRows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstColumns _v4_secondColumns))) :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v1_firstRows
    _v3_firstColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v2_secondRows _v4_secondColumns)) :=
  (PSigma.mk (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v1_firstRows _v2_secondRows (PSigma.fst
    _v5_position)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v3_firstColumns _v4_secondColumns (PSigma.snd
    _v5_position))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v1_firstRows _v2_secondRows
    (PSigma.fst _v5_position)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v3_firstColumns _v4_secondColumns
    (PSigma.snd _v5_position))))

theorem matrixProduct_coefficient (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstInner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_secondRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_secondInner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_secondColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_left : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_firstRows _v6_secondRows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner))) (_v10_right
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner
    _v7_secondInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns))) (_v11_output :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows
    _v6_secondRows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns))) :
    (((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner)) _v9_left _v10_right _v11_output) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_firstRows _v5_firstColumns
    _v4_firstInner) (PSigma.fst (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner _v7_secondInner _v9_left))
    (PSigma.fst (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns _v8_secondColumns _v10_right)) (PSigma.fst
    (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns _v11_output)))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v6_secondRows
    _v8_secondColumns _v7_secondInner) (PSigma.snd (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner
    _v7_secondInner _v9_left)) (PSigma.snd (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns _v8_secondColumns
    _v10_right)) (PSigma.snd (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns _v11_output)))))
    :=
  (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v4_firstInner (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.snd
    _v9_left)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.fst
    _v10_right))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v7_secondInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.fst _v10_right))) false)
    (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_firstColumns (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd
    _v10_right)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd
    _v11_output))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v8_secondColumns
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v10_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v11_output)))
    false) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_firstRows (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v3_firstRows _v6_secondRows (PSigma.fst
    _v11_output)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v3_firstRows _v6_secondRows (PSigma.fst _v9_left)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v6_secondRows
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v3_firstRows _v6_secondRows (PSigma.fst _v11_output))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v3_firstRows _v6_secondRows (PSigma.fst _v9_left))) false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v12_endpoint : _v1_F) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner) (PSigma.snd _v9_left) (PSigma.fst
    _v10_right)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns) (PSigma.snd _v10_right) (PSigma.snd
    _v11_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows) (PSigma.fst _v11_output) (PSigma.fst
    _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v12_endpoint)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows
    _v6_secondRows) (PSigma.fst _v11_output) (PSigma.fst _v9_left)) (fun (_v13_endpoint : Bool) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner) (PSigma.snd _v9_left) (PSigma.fst
    _v10_right)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns) (PSigma.snd _v10_right) (PSigma.snd
    _v11_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows) (PSigma.fst _v11_output) (PSigma.fst
    _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_firstInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.fst _v10_right)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v7_secondInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.fst _v10_right))) false)
    (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_firstColumns (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd
    _v10_right)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd
    _v11_output))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v8_secondColumns
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v10_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v11_output)))
    false) (XMLPrimitives.ifThenElse _v13_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns
    _v8_secondColumns) (PSigma.snd _v10_right) (PSigma.snd _v11_output)) (fun (_v14_endpoint : Bool) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner) (PSigma.snd _v9_left) (PSigma.fst
    _v10_right)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns) (PSigma.snd _v10_right) (PSigma.snd
    _v11_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows) (PSigma.fst _v11_output) (PSigma.fst
    _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_firstInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.fst _v10_right)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v7_secondInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.fst _v10_right))) false)
    (XMLPrimitives.ifThenElse _v14_endpoint (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows) (PSigma.fst _v11_output) (PSigma.fst
    _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner
    _v7_secondInner) (PSigma.snd _v9_left) (PSigma.fst _v10_right)) (fun (_v15_endpoint : Bool) => (@Eq _v1_F
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner) (PSigma.snd _v9_left) (PSigma.fst
    _v10_right)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns) (PSigma.snd _v10_right) (PSigma.snd
    _v11_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows) (PSigma.fst _v11_output) (PSigma.fst
    _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (XMLPrimitives.ifThenElse
    _v15_endpoint (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns) (PSigma.snd _v10_right) (PSigma.snd
    _v11_output)) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows) (PSigma.fst _v11_output) (PSigma.fst
    _v9_left)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_firstInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.fst _v10_right)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v7_secondInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.fst _v10_right))) false)
    (finEqual_product_components _v4_firstInner _v7_secondInner (PSigma.snd _v9_left) (PSigma.fst _v10_right)))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_firstColumns
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd _v10_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd _v11_output)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v8_secondColumns
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v10_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v11_output)))
    false) (finEqual_product_components _v5_firstColumns _v8_secondColumns (PSigma.snd _v10_right) (PSigma.snd _v11_output)))
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_firstRows
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v3_firstRows _v6_secondRows (PSigma.fst _v11_output))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v3_firstRows _v6_secondRows (PSigma.fst _v9_left)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v6_secondRows
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v3_firstRows _v6_secondRows (PSigma.fst _v11_output))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v3_firstRows _v6_secondRows (PSigma.fst _v9_left))) false)
    (finEqual_product_components _v3_firstRows _v6_secondRows (PSigma.fst _v11_output) (PSigma.fst _v9_left)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_firstRows _v5_firstColumns
    _v4_firstInner) (PSigma.fst (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner _v7_secondInner _v9_left))
    (PSigma.fst (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns _v8_secondColumns _v10_right)) (PSigma.fst
    (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns _v11_output)))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v6_secondRows
    _v8_secondColumns _v7_secondInner) (PSigma.snd (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner
    _v7_secondInner _v9_left)) (PSigma.snd (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns _v8_secondColumns
    _v10_right)) (PSigma.snd (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns _v11_output))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_firstRows _v5_firstColumns
    _v4_firstInner) (PSigma.fst (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner _v7_secondInner _v9_left))
    (PSigma.fst (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns _v8_secondColumns _v10_right)) (PSigma.fst
    (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns _v11_output)))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v6_secondRows
    _v8_secondColumns _v7_secondInner) (PSigma.snd (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner
    _v7_secondInner _v9_left)) (PSigma.snd (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns _v8_secondColumns
    _v10_right)) (PSigma.snd (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns _v11_output))))
    (fun (_v16_endpoint : _v1_F) => (@Eq _v1_F _v16_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_firstRows _v5_firstColumns
    _v4_firstInner) (PSigma.fst (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner _v7_secondInner _v9_left))
    (PSigma.fst (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns _v8_secondColumns _v10_right)) (PSigma.fst
    (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns _v11_output)))
    ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v6_secondRows
    _v8_secondColumns _v7_secondInner) (PSigma.snd (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner
    _v7_secondInner _v9_left)) (PSigma.snd (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns _v8_secondColumns
    _v10_right)) (PSigma.snd (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns
    _v11_output)))))) rfl (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_firstInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.fst _v10_right)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v7_secondInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.fst _v10_right))) false)
    (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v5_firstColumns (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd
    _v10_right)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd
    _v11_output))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v8_secondColumns
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v10_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v11_output)))
    false) (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v3_firstRows (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v3_firstRows _v6_secondRows (PSigma.fst
    _v11_output)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v3_firstRows _v6_secondRows (PSigma.fst _v9_left)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v6_secondRows
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v3_firstRows _v6_secondRows (PSigma.fst _v11_output))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v3_firstRows _v6_secondRows (PSigma.fst _v9_left))) false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (cycle_indicator_mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_firstInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v4_firstInner _v7_secondInner (PSigma.fst _v10_right)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v7_secondInner
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.snd _v9_left))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v4_firstInner _v7_secondInner (PSigma.fst _v10_right)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v5_firstColumns
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd _v10_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v5_firstColumns _v8_secondColumns (PSigma.snd _v11_output)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v8_secondColumns
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v10_right))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v5_firstColumns _v8_secondColumns (PSigma.snd _v11_output)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_firstRows
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v3_firstRows _v6_secondRows (PSigma.fst _v11_output))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairFirst _v3_firstRows _v6_secondRows (PSigma.fst _v9_left)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v6_secondRows
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v3_firstRows _v6_secondRows (PSigma.fst _v11_output))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.pairSecond _v3_firstRows _v6_secondRows (PSigma.fst _v9_left))))))

def matrixProductDecomposition (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_firstRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstInner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_firstColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_secondRows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_secondInner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_secondColumns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_firstRank : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_secondRank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_firstWitness :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F _v2_ring _v3_firstRows _v5_firstColumns
    _v4_firstInner _v9_firstRank)) (_v12_secondWitness :
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F _v2_ring _v6_secondRows _v8_secondColumns
    _v7_secondInner _v10_secondRank)) : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_firstRank _v10_secondRank)) :=
  ((fun (_v13_productWitness : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_firstRows
    _v4_firstInner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v7_secondInner))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_firstInner
    _v5_firstColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_secondInner _v8_secondColumns))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_firstRows
    _v5_firstColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v8_secondColumns)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_firstRows _v4_firstInner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_firstInner _v5_firstColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_firstRows _v5_firstColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v7_secondInner)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_secondInner _v8_secondColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v8_secondColumns) _v2_ring
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_firstRows _v5_firstColumns
    _v4_firstInner) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v6_secondRows
    _v8_secondColumns _v7_secondInner)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_firstRank _v10_secondRank))) =>
    ((fun (_v14_typedProductDecomposition : (rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankDecomposition _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_firstRank _v10_secondRank))) => _v14_typedProductDecomposition)
    (PSigma.mk (fun (_v15_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_firstRank _v10_secondRank))) => (fun (_v16_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows
    _v6_secondRows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner))) => ((PSigma.fst
    _v13_productWitness) _v15_term (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner _v7_secondInner
    _v16_position)))) (PSigma.mk (fun (_v17_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_firstRank _v10_secondRank))) => (fun (_v18_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner
    _v7_secondInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns))) => ((PSigma.fst
    (PSigma.snd _v13_productWitness)) _v17_term (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns
    _v8_secondColumns _v18_position)))) (PSigma.mk (fun (_v19_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_firstRank _v10_secondRank))) => (fun (_v20_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows
    _v6_secondRows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns))) => ((PSigma.fst
    (PSigma.snd (PSigma.snd _v13_productWitness))) _v19_term (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns
    _v8_secondColumns _v20_position)))) (fun (_v21_left : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner))) => (fun (_v22_right :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner
    _v7_secondInner) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns))) => (fun (_v23_output
    : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows
    _v6_secondRows) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns))) => (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.product _v1_F (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_firstRows _v4_firstInner) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_firstInner _v5_firstColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_firstRows _v5_firstColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v7_secondInner)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_secondInner _v8_secondColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v8_secondColumns) _v2_ring
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_firstRows _v5_firstColumns
    _v4_firstInner) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v6_secondRows
    _v8_secondColumns _v7_secondInner)) (splitMatrixPosition _v3_firstRows _v6_secondRows _v4_firstInner _v7_secondInner
    _v21_left) (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns _v8_secondColumns _v22_right)
    (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns _v23_output)) (fun (_v24_endpoint :
    _v1_F) => (@Eq _v1_F ((rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstRows _v6_secondRows)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstColumns _v8_secondColumns)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstInner _v7_secondInner)) _v21_left _v22_right _v23_output)
    _v24_endpoint)) (matrixProduct_coefficient _v1_F _v2_ring _v3_firstRows _v4_firstInner _v5_firstColumns _v6_secondRows
    _v7_secondInner _v8_secondColumns _v21_left _v22_right _v23_output)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_F (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_firstRows _v4_firstInner)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v7_secondInner))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_firstInner
    _v5_firstColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_secondInner _v8_secondColumns))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_firstRows
    _v5_firstColumns) (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v8_secondColumns)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_firstRank _v10_secondRank) (PSigma.fst _v13_productWitness) (PSigma.fst
    (PSigma.snd _v13_productWitness)) (PSigma.fst (PSigma.snd (PSigma.snd _v13_productWitness)))) (splitMatrixPosition
    _v3_firstRows _v6_secondRows _v4_firstInner _v7_secondInner _v21_left) (splitMatrixPosition _v4_firstInner _v7_secondInner
    _v5_firstColumns _v8_secondColumns _v22_right) (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns
    _v8_secondColumns _v23_output)) ((PSigma.snd (PSigma.snd (PSigma.snd _v13_productWitness))) (splitMatrixPosition _v3_firstRows
    _v6_secondRows _v4_firstInner _v7_secondInner _v21_left) (splitMatrixPosition _v4_firstInner _v7_secondInner _v5_firstColumns
    _v8_secondColumns _v22_right) (splitMatrixPosition _v3_firstRows _v6_secondRows _v5_firstColumns _v8_secondColumns
    _v23_output))))))))))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.productDecomposition _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_firstRows _v4_firstInner)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_firstInner _v5_firstColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_firstRows _v5_firstColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v7_secondInner)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v7_secondInner _v8_secondColumns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v6_secondRows _v8_secondColumns) _v2_ring
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v3_firstRows _v5_firstColumns
    _v4_firstInner) (rdpc.MatrixMultiplicationExponent.ProgramConstruction.matrixCoefficientTensor _v1_F _v2_ring _v6_secondRows
    _v8_secondColumns _v7_secondInner) _v9_firstRank _v10_secondRank _v11_firstWitness _v12_secondWitness))

end rdpc.MatrixMultiplicationExponent.RankComplexity.MatrixPowers

end
