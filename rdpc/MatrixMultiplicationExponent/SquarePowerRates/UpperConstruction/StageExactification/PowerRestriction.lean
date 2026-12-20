import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.PowerRestriction

def packedCopiesRestriction (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_source : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_copies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring _v3_source
    _v4_target)) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_source _v5_copies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v4_target _v5_copies)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_source _v7_index) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v4_target _v7_index)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v8_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_induction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_source _v8_previous) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v4_target _v8_previous))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies _v1_K _v2_ring
    _v3_source _v8_previous) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.packedCopies
    _v1_K _v2_ring _v4_target _v8_previous) _v3_source _v4_target _v9_induction _v6_restriction))) _v5_copies)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.PowerRestriction

end
