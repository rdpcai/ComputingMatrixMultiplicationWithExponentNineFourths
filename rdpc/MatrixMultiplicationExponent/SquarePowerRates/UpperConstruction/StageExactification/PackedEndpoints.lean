import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.PackedEndpoints

def composePackedRestrictions (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_source : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_middle :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_first :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring _v3_source
    _v4_middle)) (_v7_second :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring _v4_middle
    _v5_target)) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring _v3_source _v5_target) :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionCompose _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_target)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle)
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_target) _v6_first _v7_second)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.PackedEndpoints

end
