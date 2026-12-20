import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.FiniteData.Division

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.NetworkControlData

theorem reflectFinitePaidPositiveFactor (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_factor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_positiveFactor : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_factor))
    (_v5_scaledBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_lower _v3_factor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_upper _v3_factor))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v2_upper) :=
  (Or.elim (rdpc.MatrixMultiplicationExponent.FiniteData.natCompareLT _v2_upper _v1_lower) (fun (_v6_reverseStrictly :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v2_upper _v1_lower)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v2_upper)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.successor_notBelow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_upper _v3_factor) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_upper
    _v3_factor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_upper) _v3_factor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_upper _v3_factor) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_upper _v3_factor) _v3_factor) (fun (_v7_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_upper
    _v3_factor)) _v7_endpoint)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_upper _v3_factor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_upper _v3_factor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_factor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_upper _v3_factor)) _v4_positiveFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_upper)
    _v3_factor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_upper) _v3_factor) (fun (_v8_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_upper)
    _v3_factor))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_upper _v3_factor) _v3_factor) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul _v2_upper _v3_factor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_upper) _v3_factor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_lower _v3_factor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_upper _v3_factor) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_upper) _v1_lower _v3_factor _v6_reverseStrictly)
    _v5_scaledBound))))) (fun (_v9_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v2_upper)) =>
    _v9_ordered))

end rdpc.MatrixMultiplicationExponent.NetworkControlData

end
