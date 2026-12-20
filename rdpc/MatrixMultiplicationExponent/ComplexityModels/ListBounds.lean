import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.ComplexityModels.ListBounds

theorem iteration_natLE_succ (_v1_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_value)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_value))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v3_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v4_induction : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_previous
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previous))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v3_previous (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_previous) _v4_induction))) _v1_value)

end rdpc.MatrixMultiplicationExponent.ComplexityModels.ListBounds

end
