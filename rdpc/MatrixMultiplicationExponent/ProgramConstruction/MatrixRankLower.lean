import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.TensorCalculus

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower

theorem unequalFinTestFalse (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) (_v4_different : (((_v2_left = _v3_right) → False) : Prop)) :
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v1_bound _v2_left _v3_right) = false) :=
  ((@Bool.rec (fun (_v5_test : Bool) => (((((_v5_test = true) → (_v2_left = _v3_right)) : Prop) → (_v5_test = false)) : Prop))
    (fun (_v6_specification : (((false = true) → (_v2_left = _v3_right)) : Prop)) => rfl) (fun (_v7_specification : (((true =
    true) → (_v2_left = _v3_right)) : Prop)) => (@False.elim (true = false) (_v4_different (_v7_specification rfl))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v1_bound _v2_left _v3_right)) (And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v1_bound _v2_left _v3_right)))

end rdpc.MatrixMultiplicationExponent.ProgramConstruction.MatrixRankLower

end
