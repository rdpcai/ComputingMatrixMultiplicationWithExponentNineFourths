import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part18

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

def midpointRestoresThePredecessorInputFactorOrder (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_factor1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_factor2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_factor3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_factor4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_factor5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v8_factor6 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_factor1 _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v6_factor4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v6_factor4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v4_factor2 _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction
    _v1_K _v2_ring _v5_factor3 _v5_factor3 _v6_factor4 _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v6_factor4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction
    _v1_K _v2_ring _v7_factor5 _v7_factor5 _v8_factor6 _v8_factor6
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v4_factor2 _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate
    _v1_K _v2_ring _v5_factor3 _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 _v3_factor1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    _v3_factor1) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v3_factor1 _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 _v4_factor2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))) (packedProductSwap _v1_K _v2_ring _v3_factor1 _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    _v4_factor2 _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v7_factor5 _v8_factor6))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v4_factor2 _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_factor1 _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_factor4 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v5_factor3 _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_factor3 _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_factor3 _v6_factor4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v6_factor4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v6_factor4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_factor2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v4_factor2 _v4_factor2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v4_factor2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v6_factor4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_factor1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_factor1 _v3_factor1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_factor1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_factor3 _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v5_factor3
    _v6_factor4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_factor3 _v6_factor4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v5_factor3 _v5_factor3 _v6_factor4 _v6_factor4
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_factor3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v6_factor4)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v7_factor5 _v8_factor6)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v7_factor5
    _v8_factor6)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_factor5 _v8_factor6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v7_factor5 _v7_factor5 _v8_factor6 _v8_factor6
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v7_factor5)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v8_factor6))))))

def midpointConnectsTheExactRowAndReserveRestrictionsInTheirPhysicalOrder (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_original :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_leftPhysical :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_rightPhysical :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_leftAssigned :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_rightAssigned :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v8_diagonal :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v9_wordSquare :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v10_unmovedRows :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v11_oldReserve :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v12_oldDiagonal :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v13_oldCatalyst :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v14_oldRows :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v15_actualCarry :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v16_actualEnd :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v17_carryAlignment :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v15_actualCarry (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v11_oldReserve
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v12_oldDiagonal _v13_oldCatalyst))))) (_v18_endAlignment :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_oldRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare)) = _v16_actualEnd)) (_v19_readPhysicalRows :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v3_original (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_diagonal (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_wordSquare (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_leftPhysical _v5_rightPhysical))))) (_v20_leftRead :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v4_leftPhysical _v6_leftAssigned)) (_v21_rightRead :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v5_rightPhysical _v7_rightAssigned)) (_v22_orderedInsertion :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_rightAssigned (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_leftAssigned _v10_unmovedRows)) _v14_oldRows)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_original
    _v15_actualCarry) _v16_actualEnd) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_oldRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare)) (fun (_v23_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_original
    _v15_actualCarry) _v23_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_original _v15_actualCarry)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v14_oldRows
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_oldRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_original _v15_actualCarry)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_rightAssigned (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_leftAssigned _v10_unmovedRows))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v14_oldRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_original _v15_actualCarry)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v9_wordSquare
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_leftAssigned _v7_rightAssigned)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_rightAssigned (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_leftAssigned _v10_unmovedRows))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_original _v15_actualCarry)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v9_wordSquare
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_leftPhysical _v5_rightPhysical)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v9_wordSquare
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_leftAssigned _v7_rightAssigned)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_original _v15_actualCarry)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_original
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v9_wordSquare
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_leftPhysical _v5_rightPhysical)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_original _v3_original _v15_actualCarry
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v3_original) _v17_carryAlignment)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_original (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_diagonal (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_wordSquare (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_leftPhysical _v5_rightPhysical)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst))) _v19_readPhysicalRows
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_diagonal (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_wordSquare (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_leftPhysical _v5_rightPhysical)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v9_wordSquare
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_leftAssigned _v7_rightAssigned)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v8_diagonal _v8_diagonal
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v9_wordSquare
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_leftPhysical _v5_rightPhysical))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v9_wordSquare
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_leftAssigned _v7_rightAssigned))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v8_diagonal)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v9_wordSquare _v9_wordSquare
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_leftPhysical _v5_rightPhysical)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_leftAssigned _v7_rightAssigned)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v9_wordSquare)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v4_leftPhysical _v6_leftAssigned _v5_rightPhysical _v7_rightAssigned _v20_leftRead _v21_rightRead)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v10_unmovedRows (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_oldDiagonal _v13_oldCatalyst)))))) (midpointOrdersBothBlocksBeforeInsertingThem _v1_K _v2_ring
    _v8_diagonal _v9_wordSquare _v6_leftAssigned _v7_rightAssigned _v10_unmovedRows _v11_oldReserve _v12_oldDiagonal
    _v13_oldCatalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_rightAssigned (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v6_leftAssigned _v10_unmovedRows)) _v14_oldRows
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare)) _v22_orderedInsertion
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_oldReserve (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_oldDiagonal _v13_oldCatalyst))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v8_diagonal
    _v9_wordSquare))))) (midpointRestoresThePredecessorInputFactorOrder _v1_K _v2_ring _v14_oldRows _v11_oldReserve
    _v12_oldDiagonal _v13_oldCatalyst _v8_diagonal _v9_wordSquare)) _v16_actualEnd _v18_endAlignment)

def midpointInsertsOneExactEarlierCopyBlock (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_rowCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_rowCount))
    (_v5_oldMultiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_rowCount)) (_v6_receivingRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) (_v7_addedCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_rows
    _v6_receivingRow))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_rows _v6_receivingRow)))))
    _v7_addedCopies) (mixedPackedConvolutions _v1_K _v2_ring _v3_rowCount _v4_rows _v5_oldMultiplicities))
    (mixedPackedConvolutions _v1_K _v2_ring _v3_rowCount _v4_rows (fun (_v8_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v5_oldMultiplicities _v8_row) ((fun (_v9_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v9_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow) _v7_addedCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_row))))) :=
  (insertCopiesIntoTheReceivingMixedTensorRow _v1_K _v2_ring _v3_rowCount _v4_rows _v5_oldMultiplicities (fun (_v10_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v5_oldMultiplicities _v10_row) ((fun (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v11_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow) _v7_addedCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_row))) _v6_receivingRow _v7_addedCopies (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v12_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_rowCount _v12_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow) _v7_addedCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_receivingRow) (fun (_v13_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add (_v5_oldMultiplicities
    _v6_receivingRow) ((fun (_v14_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v14_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow) _v7_addedCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_receivingRow)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v5_oldMultiplicities _v6_receivingRow) _v13_rewriteNatural))) rfl _v7_addedCopies
    (TriplingAllocationArithmetic.natSelector_equal (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount
    _v6_receivingRow) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow) _v7_addedCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rfl)) (fun (_v15_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rowCount)) => (fun (_v16_notTheReceivingRow : (((_v15_row = _v6_receivingRow) → False) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v5_oldMultiplicities
    _v15_row) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v5_oldMultiplicities _v15_row) ((fun (_v18_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v18_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow) _v7_addedCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_row)) _v17_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v19_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rowCount)) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_rowCount _v19_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow) _v7_addedCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_row) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v5_oldMultiplicities _v15_row) ((fun (_v21_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v21_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow) _v7_addedCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_row)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v5_oldMultiplicities _v15_row) _v20_rewriteNatural))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (TriplingAllocationArithmetic.natSelector_different (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount
    _v15_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow) _v7_addedCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v22_sameOrdinal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v15_row) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_receivingRow))) => (_v16_notTheReceivingRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v3_rowCount _v15_row _v6_receivingRow _v22_sameOrdinal)))))
    (_v5_oldMultiplicities _v15_row) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (_v5_oldMultiplicities _v15_row))))))

def midpointInstallsTwoExactCopyBlocksInTheGivenOrder (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_rowCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_rowCount))
    (_v5_oldMultiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_rowCount)) (_v6_firstRecipient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) (_v7_secondRecipient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) (_v8_firstCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_secondCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_rows
    _v7_secondRecipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_rows
    _v7_secondRecipient))))) _v9_secondCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_rows
    _v6_firstRecipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_rows
    _v6_firstRecipient))))) _v8_firstCopies) (mixedPackedConvolutions _v1_K _v2_ring _v3_rowCount _v4_rows
    _v5_oldMultiplicities))) (mixedPackedConvolutions _v1_K _v2_ring _v3_rowCount _v4_rows (fun (_v10_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v5_oldMultiplicities _v11_row) ((fun (_v12_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v12_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_firstRecipient) _v8_firstCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_row))) _v10_row) ((fun (_v13_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v13_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v7_secondRecipient) _v9_secondCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v10_row))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_rows
    _v7_secondRecipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_rows
    _v7_secondRecipient))))) _v9_secondCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_rows
    _v6_firstRecipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_rows
    _v6_firstRecipient))))) _v8_firstCopies) (mixedPackedConvolutions _v1_K _v2_ring _v3_rowCount _v4_rows
    _v5_oldMultiplicities))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_rows _v7_secondRecipient)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_rows _v7_secondRecipient)))))
    _v9_secondCopies) (mixedPackedConvolutions _v1_K _v2_ring _v3_rowCount _v4_rows (fun (_v14_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v5_oldMultiplicities _v14_row) ((fun (_v15_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v15_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_firstRecipient) _v8_firstCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_row))))) (mixedPackedConvolutions _v1_K _v2_ring _v3_rowCount
    _v4_rows (fun (_v16_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v17_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v5_oldMultiplicities _v17_row) ((fun (_v18_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v18_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_firstRecipient) _v8_firstCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v17_row))) _v16_row) ((fun (_v19_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v19_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v7_secondRecipient) _v9_secondCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_row))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v4_rows _v7_secondRecipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd
    (_v4_rows _v7_secondRecipient))))) _v9_secondCopies) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_rows _v7_secondRecipient)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_rows _v7_secondRecipient)))))
    _v9_secondCopies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v4_rows _v6_firstRecipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd
    (_v4_rows _v6_firstRecipient))))) _v8_firstCopies) (mixedPackedConvolutions _v1_K _v2_ring _v3_rowCount _v4_rows
    _v5_oldMultiplicities)) (mixedPackedConvolutions _v1_K _v2_ring _v3_rowCount _v4_rows (fun (_v20_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v5_oldMultiplicities _v20_row) ((fun (_v21_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v21_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_firstRecipient) _v8_firstCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v20_row))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v4_rows _v7_secondRecipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd
    (_v4_rows _v7_secondRecipient))))) _v9_secondCopies)) (midpointInsertsOneExactEarlierCopyBlock _v1_K _v2_ring _v3_rowCount
    _v4_rows _v5_oldMultiplicities _v6_firstRecipient _v8_firstCopies)) (midpointInsertsOneExactEarlierCopyBlock _v1_K _v2_ring
    _v3_rowCount _v4_rows (fun (_v22_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v5_oldMultiplicities _v22_row) ((fun (_v23_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rowCount)) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v23_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rowCount _v6_firstRecipient) _v8_firstCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_row))) _v7_secondRecipient _v9_secondCopies))

def midpointTheFourPackedFactorsOfItsExactCycle (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_cycle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)
    :=
  (xmlSumElim% ((fun (_v9_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =
    _v8_cycle)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v10_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v11_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v11_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v12_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v13_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v14_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v13_second _v14_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v8_cycle _v9_firstIndex))) ((fun (_v16_laterIndex : (PSigma (fun
    (_v15_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v15_tailOrdinal) = _v8_cycle)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.fst
    _v16_laterIndex)) (fun (_v17_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (xmlSumElim% ((fun (_v18_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) = (PSigma.fst _v16_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v19_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v21_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v23_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v22_second _v23_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (PSigma.fst _v16_laterIndex) _v18_firstIndex))) ((fun (_v25_laterIndex : (PSigma (fun (_v24_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v24_tailOrdinal) = (PSigma.fst _v16_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    _v25_laterIndex)) (fun (_v26_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (xmlSumElim% ((fun (_v27_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (PSigma.fst _v25_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v28_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v29_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v29_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v30_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v31_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v32_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v31_second _v32_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (PSigma.fst _v25_laterIndex) _v27_firstIndex))) ((fun (_v34_laterIndex : (PSigma (fun (_v33_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v33_tailOrdinal) = (PSigma.fst _v25_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    _v34_laterIndex)) (fun (_v35_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (xmlSumElim% ((fun (_v36_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (PSigma.fst _v34_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v37_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v38_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v38_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v39_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v40_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v41_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v40_second _v41_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (PSigma.fst _v34_laterIndex) _v36_firstIndex))) ((fun (_v43_laterIndex : (PSigma (fun (_v42_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v42_tailOrdinal) = (PSigma.fst _v34_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v43_laterIndex)) (fun (_v44_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (xmlSumElim% ((fun (_v45_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst _v43_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v46_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v47_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v47_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v48_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v49_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v50_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v49_second _v50_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (PSigma.fst _v43_laterIndex) _v45_firstIndex))) ((fun (_v52_laterIndex : (PSigma (fun (_v51_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v51_tailOrdinal) = (PSigma.fst _v43_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v52_laterIndex)) (fun (_v53_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (xmlSumElim% ((fun (_v54_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v52_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v55_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v57_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v58_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v59_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v58_second _v59_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (PSigma.fst _v52_laterIndex) _v54_firstIndex))) ((fun (_v61_laterIndex : (PSigma (fun (_v60_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v60_tailOrdinal) = (PSigma.fst _v52_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v61_laterIndex)) (fun (_v62_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) (PSigma.fst _v61_laterIndex)) (PSigma.fst _v52_laterIndex)
    (PSigma.snd _v61_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v52_laterIndex)))) (PSigma.fst _v43_laterIndex) (PSigma.snd
    _v52_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v43_laterIndex)))) (PSigma.fst _v34_laterIndex) (PSigma.snd _v43_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v34_laterIndex)))) (PSigma.fst _v25_laterIndex) (PSigma.snd _v34_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst _v25_laterIndex)))) (PSigma.fst _v16_laterIndex)
    (PSigma.snd _v25_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst _v16_laterIndex)))) _v8_cycle (PSigma.snd
    _v16_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v8_cycle)))

def midpointThePackedFourFactorRowTuples (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (midpointTheFourPackedFactorsOfItsExactCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_sectorCounts _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (midpointTheFourPackedFactorsOfItsExactCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_sectorCounts _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (midpointTheFourPackedFactorsOfItsExactCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_sectorCounts _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (midpointTheFourPackedFactorsOfItsExactCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius
    _v6_sectorCounts _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (midpointTheFourPackedFactorsOfItsExactCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_sectorCounts _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (midpointTheFourPackedFactorsOfItsExactCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_sectorCounts _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))

def midpointThePackedGatheredFourColumns (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_second _v11_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v14_second _v15_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v16_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v17_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v18_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v18_second _v19_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v21_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v23_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v22_second _v23_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v24_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v25_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v26_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v27_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v26_second _v27_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v28_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v29_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v30_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v31_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v30_second _v31_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))

def midpointCollectsFourColumnsFromItsPairedChargedRows (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_row1column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_row1column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_row1column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_row1column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_row2column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v8_row2column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v9_row2column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v10_row2column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_row1column3 _v6_row1column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4)))) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring _v3_row1column1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_row1column3 _v6_row1column4)) _v7_row2column1
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column3 _v10_row2column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_row1column3 _v6_row1column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column3 _v10_row2column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v5_row1column3 _v6_row1column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v9_row2column3 _v10_row2column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v6_row1column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_row2column3 _v10_row2column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4))) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring _v4_row1column2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v6_row1column4) _v8_row2column2
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_row2column3 _v10_row2column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v6_row1column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_row2column3 _v10_row2column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v6_row1column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_row2column3 _v10_row2column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4)) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring _v5_row1column3
    _v6_row1column4 _v9_row2column3 _v10_row2column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4))))))))

def midpointTheSixRowTuplesGatherTheirFourExactFactorColumns (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_row1column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_row1column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_row1column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_row1column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_row2column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v8_row2column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v9_row2column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v10_row2column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v11_row3column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v12_row3column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v13_row3column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v14_row3column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v15_row4column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v16_row4column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v17_row4column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v18_row4column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v19_row5column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v20_row5column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v21_row5column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v22_row5column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v23_row6column1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v24_row6column2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v25_row6column3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v26_row6column4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v13_row3column3 _v14_row3column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row6column3 _v26_row6column4)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1) _v11_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1) _v23_row6column1))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2) _v12_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2) _v24_row6column2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3) _v13_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3) _v25_row6column3))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4) _v14_row3column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4) _v26_row6column4)))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v13_row3column3 _v14_row3column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row6column3 _v26_row6column4)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1) _v11_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2) _v12_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3) _v13_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4) _v14_row3column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1) _v23_row6column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2) _v24_row6column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3) _v25_row6column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4) _v26_row6column4)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1) _v11_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1) _v23_row6column1))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2) _v12_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2) _v24_row6column2))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3) _v13_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3) _v25_row6column3))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4) _v14_row3column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4) _v26_row6column4)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v13_row3column3 _v14_row3column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1) _v11_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2) _v12_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3) _v13_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4) _v14_row3column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row6column3 _v26_row6column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1) _v23_row6column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2) _v24_row6column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3) _v25_row6column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4) _v26_row6column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v13_row3column3 _v14_row3column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v13_row3column3 _v14_row3column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1) _v11_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2) _v12_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3) _v13_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4) _v14_row3column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v13_row3column3 _v14_row3column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v13_row3column3 _v14_row3column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_row1column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v5_row1column3 _v6_row1column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v7_row2column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v8_row2column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_row2column3 _v10_row2column4))))) (midpointCollectsFourColumnsFromItsPairedChargedRows _v1_K _v2_ring
    _v3_row1column1 _v4_row1column2 _v5_row1column3 _v6_row1column4 _v7_row2column1 _v8_row2column2 _v9_row2column3
    _v10_row2column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v11_row3column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v12_row3column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v13_row3column3 _v14_row3column4))))) (midpointCollectsFourColumnsFromItsPairedChargedRows _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4) _v11_row3column1 _v12_row3column2 _v13_row3column3 _v14_row3column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row6column3 _v26_row6column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row6column3 _v26_row6column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1) _v23_row6column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2) _v24_row6column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3) _v25_row6column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4) _v26_row6column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row6column3 _v26_row6column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row6column3 _v26_row6column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v16_row4column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v17_row4column3 _v18_row4column4))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v19_row5column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v20_row5column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v21_row5column3 _v22_row5column4))))) (midpointCollectsFourColumnsFromItsPairedChargedRows _v1_K _v2_ring
    _v15_row4column1 _v16_row4column2 _v17_row4column3 _v18_row4column4 _v19_row5column1 _v20_row5column2 _v21_row5column3
    _v22_row5column4))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v23_row6column1 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v24_row6column2 (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v25_row6column3 _v26_row6column4))))) (midpointCollectsFourColumnsFromItsPairedChargedRows _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4) _v23_row6column1 _v24_row6column2 _v25_row6column3 _v26_row6column4)))
    (midpointCollectsFourColumnsFromItsPairedChargedRows _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_row1column1 _v7_row2column1) _v11_row3column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_row1column2 _v8_row2column2) _v12_row3column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v5_row1column3 _v9_row2column3) _v13_row3column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_row1column4 _v10_row2column4) _v14_row3column4)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v15_row4column1 _v19_row5column1) _v23_row6column1)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v16_row4column2 _v20_row5column2) _v24_row6column2)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v17_row4column3 _v21_row5column3) _v25_row6column3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v18_row4column4 _v22_row5column4) _v26_row6column4)))

def midpointCollectsTheActualExposedRowsIntoItsFourColumns (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (midpointThePackedFourFactorRowTuples _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_sectorCounts
    _v7_wordCountPredecessor) (midpointThePackedGatheredFourColumns _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor
    _v5_radius _v6_sectorCounts _v7_wordCountPredecessor)) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_second _v11_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v14_second _v15_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v16_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v17_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v18_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v18_second _v19_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v21_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v23_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v22_second _v23_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v24_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v25_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v26_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v27_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v26_second _v27_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v28_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v29_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v30_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v31_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v30_second _v31_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (fun
    (_v32_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (midpointThePackedFourFactorRowTuples _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_sectorCounts
    _v7_wordCountPredecessor) _v32_replaceCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v33_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v33_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v34_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v35_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v36_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v35_second _v36_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v37_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v37_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v38_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v40_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v39_second _v40_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v41_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v41_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v42_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v43_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v44_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v43_second _v44_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v45_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v45_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v46_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v47_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v48_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v47_second _v48_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v49_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v49_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v50_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v51_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v52_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v51_second _v52_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v53_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v53_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v54_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v55_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v56_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v55_second _v56_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (fun
    (_v57_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v57_replaceCoordinate (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v58_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v58_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v59_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v60_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v61_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v60_second _v61_third)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v62_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v62_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v63_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v64_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v65_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v64_second _v65_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v66_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v66_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v67_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v68_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v69_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v68_second _v69_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v70_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v70_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v71_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v72_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v73_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v72_second _v73_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v74_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v74_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v75_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v76_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v77_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v76_second _v77_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v78_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v78_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v79_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v80_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v81_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v80_second _v81_third)))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))
    (midpointTheSixRowTuplesGatherTheirFourExactFactorColumns _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) ((fun (_v82_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v82_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v83_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v84_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v85_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v84_second _v85_third)))))))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v86_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v86_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v87_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v88_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v89_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v88_second _v89_third)))))))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v90_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v90_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v91_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v92_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v93_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v92_second _v93_third)))))))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring ((fun (_v94_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v94_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v95_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v96_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v97_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v96_second _v97_third))))))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring ((fun (_v98_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v98_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v99_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v100_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v101_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v100_second _v101_third))))))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v102_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v102_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v103_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v104_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v105_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v104_second _v105_third))))))))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (midpointThePackedFourFactorRowTuples _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_sectorCounts _v7_wordCountPredecessor) rfl)
    (midpointThePackedGatheredFourColumns _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor _v5_radius _v6_sectorCounts
    _v7_wordCountPredecessor) rfl)

def midpointMapsSixPackedRowRestrictionsTogether (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_source1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_source2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_source3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_source4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_source5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v8_source6 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v9_target1 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v10_target2 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v11_target3 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v12_target4 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v13_target5 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v14_target6 :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v15_restriction1 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v3_source1 _v9_target1)) (_v16_restriction2 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v4_source2 _v10_target2)) (_v17_restriction3 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v5_source3 _v11_target3)) (_v18_restriction4 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v6_source4 _v12_target4)) (_v19_restriction5 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v7_source5 _v13_target5)) (_v20_restriction6 :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v8_source6 _v14_target6)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_source1
    _v4_source2) _v5_source3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_source4 _v7_source5) _v8_source6))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v9_target1
    _v10_target2) _v11_target3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v12_target4 _v13_target5) _v14_target6))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_source1
    _v4_source2) _v5_source3) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v9_target1 _v10_target2) _v11_target3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v6_source4
    _v7_source5) _v8_source6) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v12_target4 _v13_target5) _v14_target6)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_source1 _v4_source2) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v9_target1 _v10_target2) _v5_source3 _v11_target3
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_source1 _v9_target1 _v4_source2 _v10_target2 _v15_restriction1 _v16_restriction2) _v17_restriction3)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_source4 _v7_source5) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring _v12_target4 _v13_target5) _v8_source6 _v14_target6
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v6_source4 _v12_target4 _v7_source5 _v13_target5 _v18_restriction4 _v19_restriction5) _v20_restriction6))

def midpointTheExactChargedCycleTensorAtItsIndex (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_cycle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)
    :=
  (xmlSumElim% ((fun (_v9_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =
    _v8_cycle)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v10_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v11_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v11_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v12_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v13_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v14_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v13_second _v14_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v8_cycle _v9_firstIndex))) ((fun (_v16_laterIndex : (PSigma (fun
    (_v15_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v15_tailOrdinal) = _v8_cycle)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.fst
    _v16_laterIndex)) (fun (_v17_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (xmlSumElim% ((fun (_v18_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) = (PSigma.fst _v16_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v19_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v20_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v21_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v23_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v22_second _v23_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (PSigma.fst _v16_laterIndex) _v18_firstIndex))) ((fun
    (_v25_laterIndex : (PSigma (fun (_v24_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v24_tailOrdinal) = (PSigma.fst _v16_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst _v25_laterIndex)) (fun (_v26_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (xmlSumElim% ((fun (_v27_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (PSigma.fst
    _v25_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v28_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v29_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v29_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v30_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v31_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v32_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v31_second _v32_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (PSigma.fst _v25_laterIndex) _v27_firstIndex))) ((fun
    (_v34_laterIndex : (PSigma (fun (_v33_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v33_tailOrdinal) = (PSigma.fst _v25_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst _v34_laterIndex)) (fun (_v35_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (xmlSumElim% ((fun (_v36_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (PSigma.fst
    _v34_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v37_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v38_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v38_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v39_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v40_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v41_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v40_second _v41_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.fst _v34_laterIndex) _v36_firstIndex))) ((fun
    (_v43_laterIndex : (PSigma (fun (_v42_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v42_tailOrdinal) = (PSigma.fst _v34_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v43_laterIndex)) (fun (_v44_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (xmlSumElim% ((fun (_v45_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst
    _v43_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v46_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v47_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v47_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v48_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v49_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v50_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v49_second _v50_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.fst _v43_laterIndex) _v45_firstIndex))) ((fun
    (_v52_laterIndex : (PSigma (fun (_v51_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v51_tailOrdinal) = (PSigma.fst _v43_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v52_laterIndex)) (fun (_v53_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (xmlSumElim% ((fun (_v54_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v52_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v55_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v56_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v57_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v58_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v59_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v58_second _v59_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))) (PSigma.fst _v52_laterIndex) _v54_firstIndex))) ((fun
    (_v61_laterIndex : (PSigma (fun (_v60_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v60_tailOrdinal) = (PSigma.fst _v52_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v61_laterIndex)) (fun (_v62_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)
    (PSigma.fst _v61_laterIndex)) (PSigma.fst _v52_laterIndex) (PSigma.snd _v61_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v52_laterIndex)))) (PSigma.fst _v43_laterIndex) (PSigma.snd _v52_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v43_laterIndex)))) (PSigma.fst _v34_laterIndex)
    (PSigma.snd _v43_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v34_laterIndex)))) (PSigma.fst _v25_laterIndex)
    (PSigma.snd _v34_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    _v25_laterIndex)))) (PSigma.fst _v16_laterIndex) (PSigma.snd _v25_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    _v16_laterIndex)))) _v8_cycle (PSigma.snd _v16_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v8_cycle)))

def midpointChargedOutputCycle1ExposesItsFourActualFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_second _v11_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v12_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v14_second _v15_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v17_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v18_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v18_second _v19_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))

opaque triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_left :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right)) (fun
    (_v5_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))))) =>
    _v5_coordinate) (fun (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))))) =>
    _v6_coordinate) (fun (_v7_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))))) =>
    _v7_coordinate) (fun (_v8_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))))) =>
    (fun (_v9_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))))) =>
    (fun (_v10_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))))) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) _v9_second)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) _v8_first)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) _v10_third)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) _v9_second)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) _v8_first)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) _v10_third)))) (fun (_v11_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right))
    _v8_first _v9_second _v10_third) _v11_replaceCoordinate)) (packedProductAtDecodedCoordinates _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v4_right) _v8_first
    _v9_second _v10_third) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_left _v4_right)) _v8_first _v9_second _v10_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) _v8_first _v9_second _v10_third) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K _v12_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) _v8_first _v9_second _v10_third))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) _v9_second)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) _v8_first)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) _v10_third)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) _v9_second)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) _v8_first)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) _v10_third))))
    (packedProductAtDecodedCoordinates _v1_K _v2_ring _v3_left _v4_right _v9_second _v8_first _v10_third)))))))

opaque triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapForward (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size)
    (fun (_v4_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => _v4_coordinate) (fun (_v5_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => _v5_coordinate) (fun (_v6_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => _v6_coordinate) (fun (_v7_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))))
    => (fun (_v8_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_size)))) => (fun (_v9_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))))
    => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)) (fun
    (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size)
    _v7_first _v8_second _v9_third) _v10_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_K _v2_ring
    _v3_size _v7_first _v8_second _v9_third) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    _v7_first _v8_second _v9_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v7_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third)) (fun
    (_v11_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)) _v11_replaceCoordinate))
    (xmlSumElim% ((fun (_v12_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_size _v7_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_size _v8_second))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_size _v8_second _v7_first) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size
    _v7_first _v9_third)) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)) _v13_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second) (fun
    (_v14_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v14_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v7_first)
    (theTriplingAuxiliaryDeltaIsSymmetricInItsTwoEndpoints _v1_K _v2_ring _v3_size _v7_first _v8_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_size _v8_second _v7_first) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size
    _v8_second _v9_third)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size
    _v7_first _v9_third) (fun (_v15_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v7_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_size _v8_second _v7_first) _v15_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size) _v7_first (fun (_v16_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v16_replaceCoordinate _v9_third))) rfl
    _v8_second (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v3_size _v7_first _v8_second _v12_leftCase))))))
    ((fun (_v17_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_size _v7_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_size _v8_second)) → False) : Prop)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v18_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_size _v7_first _v8_second) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size
    _v7_first _v9_third)) _v18_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)) (fun
    (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)) _v19_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second) (fun
    (_v20_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v20_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_K _v2_ring _v3_size _v7_first _v8_second)) (fun
    (_v21_sameCoordinate : (_v7_first = _v8_second)) => (_v17_rightCase (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size) _v7_first (fun (_v22_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_size _v7_first) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_size _v22_replaceCoordinate))) rfl _v8_second
    _v21_sameCoordinate))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_size _v8_second _v7_first) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size
    _v8_second _v9_third)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v7_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third)) (fun
    (_v23_replaceCoordinate : _v1_K) => (@Eq _v1_K _v23_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v7_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third)) (fun
    (_v24_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v7_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third))
    _v24_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size
    _v8_second _v7_first) (fun (_v25_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v7_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v25_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second) (fun
    (_v26_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size
    _v8_second _v7_first) _v26_replaceCoordinate)) (theTriplingAuxiliaryDeltaIsSymmetricInItsTwoEndpoints _v1_K _v2_ring _v3_size
    _v8_second _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_K _v2_ring _v3_size _v7_first _v8_second)) (fun
    (_v27_sameCoordinate : (_v7_first = _v8_second)) => (_v17_rightCase (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size) _v7_first (fun (_v28_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_size _v7_first) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_size _v28_replaceCoordinate))) rfl _v8_second
    _v27_sameCoordinate)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third)))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_size _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_size _v8_second))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    _v7_first _v8_second _v9_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    _v7_first _v8_second _v9_third) (fun (_v29_replaceCoordinate : _v1_K) => (@Eq _v1_K _v29_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    _v7_first _v8_second _v9_third))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v7_first)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v8_second _v9_third))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_K _v2_ring
    _v3_size _v8_second _v7_first _v9_third))))))))

opaque triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_copies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v4_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor) _v4_copies)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v5_trialBound)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor) _v5_trialBound)))
    (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapForward _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v6_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_previousTrial :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v6_previousTrialBound)) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor) _v6_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v6_previousTrialBound))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor) _v6_previousTrialBound)
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor)) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v6_previousTrialBound) _v3_tensor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v6_previousTrialBound))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor) _v6_previousTrialBound)
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor)
    _v7_previousTrial
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring _v3_tensor)))))) _v4_copies)

opaque triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_left :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right)) (fun
    (_v5_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right))))) =>
    _v5_coordinate) (fun (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right))))) =>
    _v6_coordinate) (fun (_v7_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right))))) =>
    _v7_coordinate) (fun (_v8_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right))))) => (fun
    (_v9_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right))))) => (fun
    (_v10_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right))))) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) _v8_first)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) _v10_third)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) _v9_second)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) _v8_first)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) _v10_third)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) _v9_second)))) (fun (_v11_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right)) _v8_first
    _v9_second _v10_third) _v11_replaceCoordinate)) (packedProductAtDecodedCoordinates _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_left) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v4_right) _v8_first
    _v9_second _v10_third) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_left _v4_right)) _v8_first _v9_second _v10_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) _v8_first _v9_second _v10_third) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K _v12_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) _v8_first _v9_second _v10_third))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) _v8_first)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) _v10_third)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) _v9_second)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) _v8_first)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) _v10_third)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) _v9_second))))
    (packedProductAtDecodedCoordinates _v1_K _v2_ring _v3_left _v4_right _v8_first _v10_third _v9_second)))))))

opaque triplingDiagonalIsUnchangedByTheLastTwoAxesSwapForward (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size)
    (fun (_v4_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => _v4_coordinate) (fun (_v5_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => _v5_coordinate) (fun (_v6_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => _v6_coordinate) (fun (_v7_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))))
    => (fun (_v8_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_size)))) => (fun (_v9_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))))
    => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)) (fun
    (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size)
    _v7_first _v8_second _v9_third) _v10_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_K _v2_ring
    _v3_size _v7_first _v8_second _v9_third) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    _v7_first _v8_second _v9_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)) (fun
    (_v11_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)) _v11_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    _v7_first _v8_second _v9_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    _v7_first _v8_second _v9_third) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K _v12_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_size))
    _v7_first _v8_second _v9_third))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v9_third)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_size _v7_first _v8_second))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_K _v2_ring
    _v3_size _v7_first _v9_third _v8_second))))))))

opaque triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_copies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v4_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor) _v4_copies)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v5_trialBound)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor) _v5_trialBound)))
    (triplingDiagonalIsUnchangedByTheLastTwoAxesSwapForward _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v6_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_previousTrial :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v6_previousTrialBound)) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor) _v6_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v6_previousTrialBound))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor) _v6_previousTrialBound)
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor)) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v6_previousTrialBound) _v3_tensor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring _v3_tensor _v6_previousTrialBound))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor) _v6_previousTrialBound)
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor)
    _v7_previousTrial
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring _v3_tensor)))))) _v4_copies)

def midpointChargedOutputCycle2ExposesItsFourActualFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_second _v11_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v14_second _v15_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v17_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v18_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v18_second _v19_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v21_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v23_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v22_second _v23_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v24_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v25_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v26_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v27_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v26_second _v27_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v28_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v29_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v30_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v31_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v30_second _v31_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v32_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v32_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v33_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v34_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v35_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v34_second _v35_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v36_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v36_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v37_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v38_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v39_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v38_second _v39_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v41_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v42_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v42_second _v43_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v44_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v44_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v45_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v46_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v47_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v46_second _v47_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v48_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v48_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v49_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v50_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v51_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v50_second _v51_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v52_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v52_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v53_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v54_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v55_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v54_second _v55_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v57_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v58_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v59_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v58_second _v59_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v60_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v60_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v61_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v62_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v63_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v62_second _v63_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (theActualTriplingRestrictionPermutesItsLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v64_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v64_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v65_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v66_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v67_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v66_second _v67_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v68_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v68_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v69_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v70_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v71_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v70_second _v71_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v72_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v72_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v73_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v74_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v75_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v74_second _v75_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v76_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v76_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v77_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v78_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v79_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v78_second _v79_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v80_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v80_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v81_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v82_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v83_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v82_second _v83_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v84_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v84_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v85_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v86_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v87_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v86_second _v87_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v88_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v88_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v89_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v90_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v91_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v90_second _v91_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v92_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v92_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v93_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v94_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v95_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v94_second _v95_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v96_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v96_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v97_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v98_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v99_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v98_second _v99_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v100_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v100_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v101_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v102_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v103_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v102_second _v103_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v104_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v105_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v106_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v107_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v106_second _v107_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v108_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v108_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v109_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v110_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v111_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v110_second _v111_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v112_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v113_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v114_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v115_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v114_second _v115_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v116_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v116_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v117_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v118_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v119_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v118_second _v119_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v120_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v120_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v121_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v122_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v123_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v122_second _v123_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v124_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v124_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v125_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v126_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v127_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v126_second _v127_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v128_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v128_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v129_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v130_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v131_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v130_second _v131_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v132_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v132_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v133_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v134_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v135_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v134_second _v135_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v136_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v136_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v137_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v138_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v139_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v138_second _v139_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v140_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v140_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v141_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v142_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v143_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v142_second _v143_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapForward _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring ((fun (_v144_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v144_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v145_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v146_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v147_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v146_second _v147_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v148_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v148_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v149_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v150_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v151_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v150_second _v151_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v152_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v152_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v153_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v154_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v155_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v154_second _v155_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v156_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v156_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v157_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v158_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v159_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v158_second _v159_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v160_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v160_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v161_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v162_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v163_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v162_second _v163_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v164_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v164_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v165_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v166_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v167_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v166_second _v167_third)))))))))) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v168_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v168_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v169_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v170_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v171_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v170_second _v171_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v172_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v172_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v173_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v174_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v175_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v174_second _v175_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v176_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v176_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v177_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v178_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v179_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v178_second _v179_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v180_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v180_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v181_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v182_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v183_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v182_second _v183_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v184_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v184_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v185_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v186_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v187_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v186_second _v187_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v188_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v188_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v189_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v190_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v191_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v190_second _v191_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v192_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v192_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v193_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v194_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v195_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v194_second _v195_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v196_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v196_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v197_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v198_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v199_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v198_second _v199_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (triplingDiagonalIsUnchangedByTheLastTwoAxesSwapForward _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor)) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v200_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v200_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v201_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v202_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v203_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v202_second _v203_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v204_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v204_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v205_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v206_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v207_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v206_second _v207_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v208_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v208_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v209_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v210_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v211_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v210_second _v211_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v212_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v212_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v213_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v214_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v215_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v214_second _v215_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v216_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v216_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v217_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v218_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v219_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v218_second _v219_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v220_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v220_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v221_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v222_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v223_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v222_second _v223_third))))))))))) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v224_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v224_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v225_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v226_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v227_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v226_second _v227_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v228_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v228_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v229_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v230_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v231_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v230_second _v231_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v232_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v232_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v233_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v234_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v235_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v234_second _v235_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v236_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v236_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v237_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v238_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v239_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v238_second _v239_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v240_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v240_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v241_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v242_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v243_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v242_second _v243_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))

def midpointChargedOutputCycle3ExposesItsFourActualFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_second _v11_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v14_second _v15_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v17_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v18_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v18_second _v19_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v21_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v23_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v22_second _v23_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v24_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v25_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v26_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v27_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v26_second _v27_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v28_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v29_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v30_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v31_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v30_second _v31_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v32_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v32_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v33_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v34_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v35_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v34_second _v35_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v36_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v36_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v37_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v38_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v39_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v38_second _v39_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v41_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v42_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v42_second _v43_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v44_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v44_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v45_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v46_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v47_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v46_second _v47_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v48_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v48_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v49_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v50_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v51_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v50_second _v51_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v52_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v52_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v53_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v54_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v55_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v54_second _v55_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v57_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v58_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v59_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v58_second _v59_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v60_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v60_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v61_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v62_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v63_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v62_second _v63_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v64_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v64_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v65_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v66_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v67_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v66_second _v67_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v68_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v68_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v69_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v70_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v71_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v70_second _v71_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v72_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v72_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v73_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v74_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v75_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v74_second _v75_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v76_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v76_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v77_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v78_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v79_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v78_second _v79_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v80_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v80_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v81_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v82_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v83_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v82_second _v83_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v84_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v84_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v85_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v86_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v87_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v86_second _v87_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v88_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v88_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v89_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v90_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v91_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v90_second _v91_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v92_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v92_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v93_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v94_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v95_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v94_second _v95_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v96_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v96_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v97_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v98_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v99_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v98_second _v99_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v100_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v100_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v101_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v102_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v103_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v102_second _v103_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v104_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v105_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v106_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v107_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v106_second _v107_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v108_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v108_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v109_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v110_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v111_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v110_second _v111_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v112_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v113_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v114_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v115_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v114_second _v115_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v116_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v116_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v117_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v118_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v119_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v118_second _v119_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (theActualTriplingRestrictionPermutesItsLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v120_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v120_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v121_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v122_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v123_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v122_second _v123_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v124_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v124_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v125_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v126_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v127_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v126_second _v127_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v128_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v128_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v129_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v130_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v131_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v130_second _v131_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v132_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v132_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v133_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v134_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v135_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v134_second _v135_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v136_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v136_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v137_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v138_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v139_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v138_second _v139_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v140_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v140_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v141_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v142_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v143_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v142_second _v143_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (triplingDiagonalIsUnchangedByTheLastTwoAxesSwapForward _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring ((fun (_v144_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v144_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v145_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v146_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v147_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v146_second _v147_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v148_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v148_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v149_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v150_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v151_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v150_second _v151_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v152_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v152_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v153_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v154_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v155_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v154_second _v155_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v156_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v156_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v157_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v158_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v159_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v158_second _v159_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v160_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v160_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v161_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v162_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v163_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v162_second _v163_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v164_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v164_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v165_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v166_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v167_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v166_second _v167_third)))))))))) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v168_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v168_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v169_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v170_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v171_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v170_second _v171_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v172_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v172_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v173_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v174_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v175_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v174_second _v175_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v176_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v176_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v177_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v178_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v179_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v178_second _v179_third))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v180_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v180_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v181_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v182_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v183_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v182_second _v183_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v184_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v184_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v185_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v186_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v187_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v186_second _v187_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v188_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v188_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v189_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v190_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v191_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v190_second _v191_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v192_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v192_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v193_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v194_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v195_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v194_second _v195_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v196_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v196_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v197_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v198_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v199_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v198_second _v199_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapForward _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor)) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v200_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v200_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v201_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v202_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v203_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v202_second _v203_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v204_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v204_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v205_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v206_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v207_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v206_second _v207_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v208_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v208_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v209_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v210_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v211_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v210_second _v211_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v212_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v212_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v213_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v214_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v215_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v214_second _v215_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v216_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v216_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v217_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v218_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v219_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v218_second _v219_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v220_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v220_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v221_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v222_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v223_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v222_second _v223_third))))))))))) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v224_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v224_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v225_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v226_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v227_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v226_second _v227_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v228_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v228_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v229_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v230_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v231_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v230_second _v231_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v232_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v232_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v233_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v234_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v235_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v234_second _v235_third)))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun (_v236_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v236_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v237_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v238_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v239_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v238_second _v239_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring ((fun
    (_v240_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v240_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v241_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v242_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v243_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v242_second _v243_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius)))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))

def midpointChargedOutputCycle4ExposesItsFourActualFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shorterPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_second _v11_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v14_second _v15_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v17_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v18_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v18_second _v19_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v21_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v23_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v22_second _v23_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v24_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v25_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v26_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v27_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v26_second _v27_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v28_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v29_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v30_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v31_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v30_second _v31_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v32_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v32_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v33_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v34_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v35_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v34_second _v35_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v36_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v36_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v37_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v38_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v39_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v38_second _v39_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v41_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v42_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v42_second _v43_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v44_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v44_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v45_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v46_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v47_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v46_second _v47_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v48_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v48_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v49_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v50_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v51_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v50_second _v51_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v52_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v52_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v53_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v54_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v55_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v54_second _v55_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v56_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v57_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v58_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v59_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v58_second _v59_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v60_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v60_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v61_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v62_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v63_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v62_second _v63_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (theActualTriplingRestrictionPermutesItsFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v64_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v64_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v65_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v66_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v67_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v66_second _v67_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v68_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v68_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v69_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v70_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v71_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v70_second _v71_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v72_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v72_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v73_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v74_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v75_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v74_second _v75_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v76_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v76_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v77_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v78_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v79_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v78_second _v79_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v80_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v80_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v81_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v82_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v83_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v82_second _v83_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v84_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v84_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v85_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v86_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v87_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v86_second _v87_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapForward _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward _v1_K _v2_ring ((fun (_v88_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v88_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v89_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v90_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v91_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v90_second _v91_third))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v92_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v92_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v93_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v94_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v95_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v94_second _v95_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v96_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v96_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v97_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v98_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v99_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v98_second _v99_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v100_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v100_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v101_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v102_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v103_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v102_second _v103_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v104_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v105_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v106_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v107_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v106_second _v107_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K
    _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v108_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v108_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v109_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v110_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v111_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v110_second _v111_third)))))))))) (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductForward
    _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v112_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v113_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v114_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v115_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v114_second _v115_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v116_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v116_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v117_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v118_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v119_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v118_second _v119_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v120_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v120_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v121_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v122_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v123_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v122_second _v123_third))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v124_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v124_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v125_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v126_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v127_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v126_second _v127_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_shorterPredecessor
    _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v128_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v128_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v129_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v130_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v131_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v130_second _v131_third))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius))) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_shorterPredecessor) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesForward _v1_K _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_shorterPredecessor _v5_radius) _v5_radius)) (_v6_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
