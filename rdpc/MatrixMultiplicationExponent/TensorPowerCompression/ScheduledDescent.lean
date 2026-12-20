import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.NetworkControlData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.TensorPowerCompression.ScheduledDescent

theorem reflect_positive_right_factor (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_factor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_positiveFactor : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_factor))
    (_v5_scaledBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_lower _v3_factor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_upper _v3_factor))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v2_upper) :=
  (rdpc.MatrixMultiplicationExponent.NetworkControlData.reflectFinitePaidPositiveFactor _v1_lower _v2_upper _v3_factor _v4_positiveFactor _v5_scaledBound)

end rdpc.MatrixMultiplicationExponent.TensorPowerCompression.ScheduledDescent

end
