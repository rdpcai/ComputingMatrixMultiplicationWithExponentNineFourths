import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions

opaque packedRestrictionIdentity (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_tensor : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring _v3_tensor
    _v3_tensor) :=
  (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionIdentity _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_tensor))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_tensor))

opaque packedRestrictionPullback (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_source : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_target :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_xMap : (∀ (_v5_x :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))))
    (_v8_yMap : (∀ (_v7_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_target))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_source)))) (_v10_zMap : (∀ (_v9_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source)))) (_v14_coefficients : (∀ (_v11_x :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))), (∀
    (_v12_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_target))), (∀ (_v13_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))),
    (((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_target) _v11_x _v12_y _v13_z) =
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source) (_v6_xMap _v11_x) (_v8_yMap _v12_y) (_v10_zMap
    _v13_z))))))) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring _v3_source _v4_target) :=
  ((fun (_v15_identity : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_K _v2_ring _v3_source _v3_source)) => ((fun (_v16_result :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring _v3_source
    _v4_target)) => _v16_result) (PSigma.mk (fun (_v17_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))) => (fun (_v18_input :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))) =>
    ((PSigma.fst _v15_identity) (_v6_xMap _v17_x) _v18_input))) (PSigma.mk (fun (_v19_y :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_target))) =>
    (fun (_v20_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_source))) => ((PSigma.fst (PSigma.snd _v15_identity)) (_v8_yMap _v19_y) _v20_input))) (PSigma.mk (fun (_v21_z :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))) =>
    (fun (_v22_input : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_source))) => ((PSigma.fst (PSigma.snd (PSigma.snd _v15_identity))) (_v10_zMap _v21_z) _v22_input))) (fun (_v23_x :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_target))) =>
    (fun (_v24_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_target))) => (fun (_v25_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_target))) => (@Eq.ndrec _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source) (_v6_xMap _v23_x) (_v8_yMap _v24_y) (_v10_zMap
    _v25_z)) (fun (_v26_endpoint : _v1_K) => (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_target)
    _v23_x _v24_y _v25_z) _v26_endpoint)) (_v14_coefficients _v23_x _v24_y _v25_z)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.restrict _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source)) _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_source))
    (PSigma.fst _v15_identity) (PSigma.fst (PSigma.snd _v15_identity)) (PSigma.fst (PSigma.snd (PSigma.snd _v15_identity)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_source)) (_v6_xMap _v23_x) (_v8_yMap _v24_y) (_v10_zMap
    _v25_z)) ((PSigma.snd (PSigma.snd (PSigma.snd _v15_identity))) (_v6_xMap _v23_x) (_v8_yMap _v24_y) (_v10_zMap
    _v25_z))))))))))) (packedRestrictionIdentity _v1_K _v2_ring _v3_source))

opaque packedDiagonalProductSplit (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_leftDimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rightDimension :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v4_rightDimension))) :=
  ((fun (_v9_classifyExactDiagonalCoefficient : (∀ (_v5_dimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v6_indexX : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_dimension)), (∀ (_v7_indexY :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_dimension)), (∀ (_v8_indexZ :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_dimension)), (Or (And (_v6_indexX = _v7_indexY) (_v6_indexX =
    _v8_indexZ)) (And (((And (_v6_indexX = _v7_indexY) (_v6_indexX = _v8_indexZ)) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v5_dimension) _v6_indexX _v7_indexY _v8_indexZ) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))))))) => ((packedRestrictionPullback _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v4_rightDimension))) (fun (_v10_packedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) => _v10_packedCoordinate) (fun
    (_v11_packedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => _v11_packedCoordinate) (fun (_v12_packedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension))) => _v12_packedCoordinate) (fun (_v13_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) => (fun (_v14_secondCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension))) => (fun (_v15_thirdCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))) => ((fun (_v22_typedProof :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v16_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v17_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v18_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v19_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v20_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v21_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate))) => _v22_typedProof)
    (Or.elim (_v9_classifyExactDiagonalCoefficient _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v23_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v24_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v25_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) (fun (_v30_leftDiagonal :
    (And ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v26_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v27_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v28_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v29_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))))) => (Or.elim
    (_v9_classifyExactDiagonalCoefficient _v4_rightDimension (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (PSigma (fun (_v31_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v32_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v33_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) (fun (_v38_rightDiagonal :
    (And ((PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v34_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) = (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v35_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate))) ((PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v36_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) = (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v37_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v39_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v40_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v41_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v42_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v43_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v44_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v45_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) _v39_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)) (fun (_v46_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v47_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v48_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v49_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v50_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v51_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v52_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) _v46_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v53_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v54_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v55_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) (fun
    (_v56_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v57_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v58_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v59_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v60_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v61_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v62_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) _v56_replaceCoordinate))
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v63_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v64_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v65_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) (fun
    (_v66_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v67_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v68_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v69_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v70_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v71_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v72_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v66_replaceCoordinate
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v73_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v74_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v75_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (@Eq.ndrec _v1_K (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v76_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v77_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (fun (_v78_replaceCoordinate : _v1_K) => (@Eq _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v79_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v80_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v81_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) _v78_replaceCoordinate))
    (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v82_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v83_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate))) (fun
    (_v84_replaceCoordinate : Bool) => (@Eq _v1_K (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v85_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v86_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v87_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v88_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (XMLPrimitives.ifThenElse
    _v84_replaceCoordinate (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v89_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v90_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v91_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v92_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)))) (And.left
    _v30_leftDiagonal))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v93_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v94_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) (fun
    (_v95_replaceCoordinate : Bool) => (@Eq _v1_K (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v96_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v97_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (XMLPrimitives.ifThenElse _v95_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v3_leftDimension (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v98_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v99_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) (And.right
    _v30_leftDiagonal))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)) (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring
    _v4_rightDimension) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v100_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v101_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v102_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) (fun
    (_v103_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v104_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v105_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v106_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) _v103_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v107_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v108_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (fun (_v109_replaceCoordinate : _v1_K) => (@Eq _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v110_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v111_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v112_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) _v109_replaceCoordinate))
    (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v113_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v114_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate))) (fun
    (_v115_replaceCoordinate : Bool) => (@Eq _v1_K (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v116_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v117_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate))) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v118_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v119_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (XMLPrimitives.ifThenElse
    _v115_replaceCoordinate (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v4_rightDimension (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v120_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v121_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v122_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v123_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)))) (And.left
    _v38_rightDiagonal))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v124_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v125_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) (fun
    (_v126_replaceCoordinate : Bool) => (@Eq _v1_K (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v127_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v128_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (XMLPrimitives.ifThenElse _v126_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v4_rightDimension (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v129_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v130_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) (And.right
    _v38_rightDiagonal)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring))) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate
    _v14_secondCoordinate _v15_thirdCoordinate) (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate
    _v14_secondCoordinate _v15_thirdCoordinate) (fun (_v131_replaceCoordinate : _v1_K) => (@Eq _v1_K _v131_replaceCoordinate
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (@Eq.ndrec _v1_K (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension) _v13_firstCoordinate _v15_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v132_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate
    _v14_secondCoordinate _v15_thirdCoordinate) _v132_replaceCoordinate)) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension) _v13_firstCoordinate _v14_secondCoordinate) (fun (_v133_replaceCoordinate : Bool) => (@Eq _v1_K
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v13_firstCoordinate
    _v14_secondCoordinate) (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v13_firstCoordinate
    _v15_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (XMLPrimitives.ifThenElse _v133_replaceCoordinate (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension) _v13_firstCoordinate _v15_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension) _v13_firstCoordinate _v14_secondCoordinate)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v134_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v135_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (fun
    (_v136_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate
    _v136_replaceCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v137_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v138_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (fun
    (_v139_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v139_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v140_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v141_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) rfl _v13_firstCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt (PSigma (fun (_v142_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) _v14_secondCoordinate
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun
    (_v143_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v144_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (fun
    (_v145_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v146_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v147_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) _v145_replaceCoordinate))
    (@Eq.ndrec (PSigma (fun (_v148_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (PSigma (fun (_v149_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate) (fun
    (_v151_replaceCoordinate : (PSigma (fun (_v150_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v152_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v153_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v154_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v151_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v155_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate) (@Eq.ndrec (PSigma (fun
    (_v156_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v158_typedCoordinate : (PSigma (fun
    (_v157_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v158_typedCoordinate) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v159_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v160_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) (fun
    (_v162_replaceCoordinate : (PSigma (fun (_v161_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => (@Eq (PSigma (fun
    (_v156_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v164_typedCoordinate : (PSigma (fun
    (_v163_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v164_typedCoordinate) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v165_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v166_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) _v162_replaceCoordinate))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v167_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (fun
    (_v168_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (@Eq (PSigma (fun
    (_v156_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v170_typedCoordinate : (PSigma (fun
    (_v169_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v170_typedCoordinate) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v171_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v172_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) ((fun
    (_v174_typedCoordinate : (PSigma (fun (_v173_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v174_typedCoordinate)
    (PSigma.mk _v168_replaceCoordinate (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v175_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))))) rfl
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v176_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (And.left
    _v30_leftDiagonal)) ((fun (_v178_typedCoordinate : (PSigma (fun (_v177_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension)))) => _v178_typedCoordinate) (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (PSigma (fun (_v179_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v180_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v181_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (fun
    (_v182_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)) => (@Eq (PSigma (fun
    (_v156_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v184_typedCoordinate : (PSigma (fun
    (_v183_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v184_typedCoordinate) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v185_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v186_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) ((fun
    (_v188_typedCoordinate : (PSigma (fun (_v187_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v188_typedCoordinate)
    (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v189_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) _v182_replaceCoordinate))))
    rfl (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v190_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (And.left
    _v38_rightDiagonal)))) _v14_secondCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt (PSigma (fun
    (_v191_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension) _v13_firstCoordinate _v15_thirdCoordinate) (fun (_v192_replaceCoordinate : Bool) => (@Eq _v1_K
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v13_firstCoordinate
    _v15_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (XMLPrimitives.ifThenElse _v192_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)))) rfl true ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension) _v13_firstCoordinate
    _v15_thirdCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v193_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v194_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (fun
    (_v195_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate
    _v195_replaceCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v196_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v197_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (fun
    (_v198_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v198_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v199_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v200_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) rfl _v13_firstCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt (PSigma (fun (_v201_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) _v15_thirdCoordinate
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun
    (_v202_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v203_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)) (fun
    (_v204_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v205_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v206_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) _v204_replaceCoordinate))
    (@Eq.ndrec (PSigma (fun (_v207_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (PSigma (fun (_v208_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate) (fun
    (_v210_replaceCoordinate : (PSigma (fun (_v209_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v211_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v212_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (PSigma (fun (_v213_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v210_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v214_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate) (@Eq.ndrec (PSigma (fun
    (_v215_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v217_typedCoordinate : (PSigma (fun
    (_v216_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v217_typedCoordinate) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v218_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v219_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) (fun
    (_v221_replaceCoordinate : (PSigma (fun (_v220_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => (@Eq (PSigma (fun
    (_v215_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v223_typedCoordinate : (PSigma (fun
    (_v222_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v223_typedCoordinate) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v224_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v225_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) _v221_replaceCoordinate))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v226_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (fun
    (_v227_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (@Eq (PSigma (fun
    (_v215_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v229_typedCoordinate : (PSigma (fun
    (_v228_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v229_typedCoordinate) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v230_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v231_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) ((fun
    (_v233_typedCoordinate : (PSigma (fun (_v232_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v233_typedCoordinate)
    (PSigma.mk _v227_replaceCoordinate (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v234_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))))) rfl
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v235_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)) (And.right
    _v30_leftDiagonal)) ((fun (_v237_typedCoordinate : (PSigma (fun (_v236_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension)))) => _v237_typedCoordinate) (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (PSigma (fun (_v238_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v239_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v240_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (fun
    (_v241_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)) => (@Eq (PSigma (fun
    (_v215_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension))) ((fun (_v243_typedCoordinate : (PSigma (fun
    (_v242_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v243_typedCoordinate) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v244_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v245_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)))) ((fun
    (_v247_typedCoordinate : (PSigma (fun (_v246_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))) => _v247_typedCoordinate)
    (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v248_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)) _v241_replaceCoordinate))))
    rfl (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v249_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)) (And.right
    _v38_rightDiagonal)))) _v15_thirdCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex_enumAt (PSigma (fun
    (_v250_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))))))))
    (fun (_v258_rightOffDiagonal : (And (((And ((PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v251_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) =
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v252_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate))) ((PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v253_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) = (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v254_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v255_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v256_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v257_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) => ((fun (_v265_typedProof :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v259_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v260_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v261_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v262_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v263_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v264_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate))) => _v265_typedProof)
    (Or.elim (_v9_classifyExactDiagonalCoefficient (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate) (fun (_v266_fullDiagonal : (And
    (_v13_firstCoordinate = _v14_secondCoordinate) (_v13_firstCoordinate = _v15_thirdCoordinate))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v267_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v268_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v269_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v270_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v271_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v272_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate)) ((And.left
    _v258_rightOffDiagonal) (And.intro (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate (fun
    (_v273_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => ((PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v274_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) =
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v275_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v273_replaceCoordinate)))) rfl
    _v14_secondCoordinate (And.left _v266_fullDiagonal)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate (fun
    (_v276_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => ((PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v277_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) =
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v278_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v276_replaceCoordinate)))) rfl
    _v15_thirdCoordinate (And.right _v266_fullDiagonal)))))) (fun (_v279_fullOffDiagonal : (And (((And (_v13_firstCoordinate =
    _v14_secondCoordinate) (_v13_firstCoordinate = _v15_thirdCoordinate)) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v280_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v281_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v282_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v283_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v284_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v285_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v286_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) _v280_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v287_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v288_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v289_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v290_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v291_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v292_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v293_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v294_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v295_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v296_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) _v290_replaceCoordinate))
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v297_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v298_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v299_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) (fun
    (_v300_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v301_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v302_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v303_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v304_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v305_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v306_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v307_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v308_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v309_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) _v300_replaceCoordinate)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (And.right _v258_rightOffDiagonal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v310_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v311_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v312_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate) (@Eq.ndrec _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate) (fun
    (_v313_replaceCoordinate : _v1_K) => (@Eq _v1_K _v313_replaceCoordinate
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (And.right _v279_fullOffDiagonal))))))))) (fun
    (_v321_leftOffDiagonal : (And (((And ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v314_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) =
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v315_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate))) ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v316_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v317_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v318_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v319_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v320_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) => ((fun (_v328_typedProof :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v322_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v323_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v324_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v325_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v326_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v327_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate))) => _v328_typedProof)
    (Or.elim (_v9_classifyExactDiagonalCoefficient (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension
    _v4_rightDimension) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate) (fun (_v329_fullDiagonal : (And
    (_v13_firstCoordinate = _v14_secondCoordinate) (_v13_firstCoordinate = _v15_thirdCoordinate))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v330_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v331_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v332_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v333_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v334_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v335_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) =
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate)) ((And.left
    _v321_leftOffDiagonal) (And.intro (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate (fun
    (_v336_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v337_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) =
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v338_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v336_replaceCoordinate)))) rfl
    _v14_secondCoordinate (And.left _v329_fullDiagonal)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate (fun
    (_v339_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension))) => ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun
    (_v340_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) =
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v341_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v339_replaceCoordinate)))) rfl
    _v15_thirdCoordinate (And.right _v329_fullDiagonal)))))) (fun (_v342_fullOffDiagonal : (And (((And (_v13_firstCoordinate =
    _v14_secondCoordinate) (_v13_firstCoordinate = _v15_thirdCoordinate)) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v343_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v344_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v345_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v346_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v347_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v348_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v349_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) _v343_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v350_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v351_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v352_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) (fun
    (_v353_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v354_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v355_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v356_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v357_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v358_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v359_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))) _v353_replaceCoordinate))
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v360_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v361_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v362_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))) (fun
    (_v363_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_leftDimension) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v364_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v365_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v366_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v367_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v368_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v369_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v363_replaceCoordinate
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v370_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v371_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v372_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (And.right _v321_leftOffDiagonal))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_rightDimension) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v373_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v13_firstCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v374_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v14_secondCoordinate)) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (PSigma (fun (_v375_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_leftDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_rightDimension) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v3_leftDimension)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin _v4_rightDimension)) _v15_thirdCoordinate)))))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate) (@Eq.ndrec _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate) (fun
    (_v376_replaceCoordinate : _v1_K) => (@Eq _v1_K _v376_replaceCoordinate
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_leftDimension _v4_rightDimension)) _v13_firstCoordinate _v14_secondCoordinate _v15_thirdCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (And.right _v342_fullOffDiagonal)))))))))))))) (fun
    (_v377_dimension : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v378_indexX :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v377_dimension)) => (fun (_v379_indexY :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v377_dimension)) => (fun (_v380_indexZ :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v377_dimension)) => ((fun (_v381_typedProof : (Or (And (_v378_indexX =
    _v379_indexY) (_v378_indexX = _v380_indexZ)) (And (((And (_v378_indexX = _v379_indexY) (_v378_indexX = _v380_indexZ)) → False)
    : Prop) (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v377_dimension) _v378_indexX _v379_indexY
    _v380_indexZ) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))) => _v381_typedProof) (Or.elim
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v377_dimension _v378_indexX _v379_indexY) (fun
    (_v382_middleIndexMatches : (_v378_indexX = _v379_indexY)) => (Or.elim
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v377_dimension _v378_indexX _v380_indexZ) (fun
    (_v383_lastIndexMatches : (_v378_indexX = _v380_indexZ)) => (@Or.inl (And (_v378_indexX = _v379_indexY) (_v378_indexX =
    _v380_indexZ)) (And (((And (_v378_indexX = _v379_indexY) (_v378_indexX = _v380_indexZ)) → False) : Prop)
    (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v377_dimension) _v378_indexX _v379_indexY
    _v380_indexZ) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (And.intro _v382_middleIndexMatches
    _v383_lastIndexMatches))) (fun (_v384_lastIndexDiffers : (((_v378_indexX = _v380_indexZ) → False) : Prop)) => (@Or.inr (And
    (_v378_indexX = _v379_indexY) (_v378_indexX = _v380_indexZ)) (And (((And (_v378_indexX = _v379_indexY) (_v378_indexX =
    _v380_indexZ)) → False) : Prop) (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v377_dimension)
    _v378_indexX _v379_indexY _v380_indexZ) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (And.intro
    (fun (_v385_notDiagonal : (And (_v378_indexX = _v379_indexY) (_v378_indexX = _v380_indexZ))) => (_v384_lastIndexDiffers
    (And.right _v385_notDiagonal))) (@Eq.ndrec _v1_K (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX _v380_indexZ)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (fun (_v386_replaceCoordinate : _v1_K) => (@Eq _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v377_dimension) _v378_indexX _v379_indexY
    _v380_indexZ) _v386_replaceCoordinate)) (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v377_dimension _v378_indexX _v379_indexY) (fun (_v387_replaceCoordinate : Bool) => (@Eq _v1_K (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX _v379_indexY)
    (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX
    _v380_indexZ) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (XMLPrimitives.ifThenElse _v387_replaceCoordinate (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX _v380_indexZ)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) rfl true ((And.right
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v377_dimension _v378_indexX _v379_indexY))
    _v382_middleIndexMatches)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec Bool
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX _v380_indexZ) (fun
    (_v388_replaceCoordinate : Bool) => (@Eq _v1_K (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX _v380_indexZ)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (XMLPrimitives.ifThenElse _v388_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) rfl false ((@Bool.rec (fun
    (_v389_comparisonValue : Bool) => (∀ (_v390_argument : (((_v389_comparisonValue = true) → False) : Prop)),
    (_v389_comparisonValue = false))) (fun (_v391_zeroComparison : (((false = true) → False) : Prop)) => rfl) (fun
    (_v392_impossibleComparison : (((true = true) → False) : Prop)) => (@False.elim (true = false) (_v392_impossibleComparison
    rfl))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX _v380_indexZ)) (fun
    (_v393_wouldReadEqual : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX _v380_indexZ)
    = true)) => (_v384_lastIndexDiffers ((And.left (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v377_dimension
    _v378_indexX _v380_indexZ)) _v393_wouldReadEqual))))))))))) (fun (_v394_middleIndexDiffers : (((_v378_indexX = _v379_indexY) →
    False) : Prop)) => (@Or.inr (And (_v378_indexX = _v379_indexY) (_v378_indexX = _v380_indexZ)) (And (((And (_v378_indexX =
    _v379_indexY) (_v378_indexX = _v380_indexZ)) → False) : Prop) (((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal
    _v1_K _v2_ring _v377_dimension) _v378_indexX _v379_indexY _v380_indexZ) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (And.intro (fun (_v395_notDiagonal : (And
    (_v378_indexX = _v379_indexY) (_v378_indexX = _v380_indexZ))) => (_v394_middleIndexDiffers (And.left _v395_notDiagonal)))
    (@Eq.ndrec Bool (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX _v379_indexY) (fun
    (_v396_replaceCoordinate : Bool) => ((XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual
    _v377_dimension _v378_indexX _v379_indexY) (XMLPrimitives.ifThenElse
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX _v380_indexZ)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) = (XMLPrimitives.ifThenElse
    _v396_replaceCoordinate (XMLPrimitives.ifThenElse (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension
    _v378_indexX _v380_indexZ) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)))) rfl false ((@Bool.rec (fun (_v397_comparisonValue : Bool) => (∀ (_v398_argument : (((_v397_comparisonValue
    = true) → False) : Prop)), (_v397_comparisonValue = false))) (fun (_v399_zeroComparison : (((false = true) → False) : Prop))
    => rfl) (fun (_v400_impossibleComparison : (((true = true) → False) : Prop)) => (@False.elim (true = false)
    (_v400_impossibleComparison rfl))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension _v378_indexX
    _v379_indexY)) (fun (_v401_wouldReadEqual : ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v377_dimension
    _v378_indexX _v379_indexY) = true)) => (_v394_middleIndexDiffers ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_spec _v377_dimension _v378_indexX _v379_indexY))
    _v401_wouldReadEqual)))))))))))))))

def packedProductRestriction (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_leftSource : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_leftTarget :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_rightSource :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v6_rightTarget :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v7_first :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v3_leftSource _v4_leftTarget)) (_v8_second :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v5_rightSource _v6_rightTarget)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_leftSource
    _v5_rightSource) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_leftTarget _v6_rightTarget)) :=
  ((fun (_v14_tripleProductExpansion : (∀ (_v9_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource)) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource)) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource))), (∀ (_v10_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) _v9_leftValues)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource) _v10_rightValues)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)) (fun (_v11_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (fun (_v12_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) => (fun (_v13_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v9_leftValues (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v11_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v12_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v13_depth)))
    (_v10_rightValues (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v11_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v12_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v13_depth)))))))))))) => ((fun (_v23_weightedCoefficientInterchange : (∀ (_v15_a : _v1_K), (∀
    (_v16_b : _v1_K), (∀ (_v17_c : _v1_K), (∀ (_v18_value : _v1_K), (∀ (_v19_d : _v1_K), (∀ (_v20_e : _v1_K), (∀ (_v21_f : _v1_K),
    (∀ (_v22_otherValue : _v1_K), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_a _v16_b) _v17_c) _v18_value)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v19_d _v20_e) _v21_f) _v22_otherValue)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_a _v19_d)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v16_b _v20_e))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v17_c _v21_f))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_value _v22_otherValue)))))))))))) => ((fun
    (_v24_result : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_leftSource _v5_rightSource)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_leftTarget
    _v6_rightTarget))) => _v24_result) (PSigma.mk (fun (_v25_targetIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget)))) => (fun (_v26_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v25_targetIndex)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v26_sourceIndex))) ((PSigma.fst
    _v8_second) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v25_targetIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v26_sourceIndex)))))) (PSigma.mk
    (fun (_v27_targetIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget)))) => (fun (_v28_sourceIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst (PSigma.snd _v7_first)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v27_targetIndex))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v28_sourceIndex))) ((PSigma.fst (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v27_targetIndex)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v28_sourceIndex))))))
    (PSigma.mk (fun (_v29_targetIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_leftTarget)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget)))) => (fun (_v30_sourceIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst (PSigma.snd
    (PSigma.snd _v7_first))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v6_rightTarget))) _v29_targetIndex)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v30_sourceIndex))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v6_rightTarget))) _v29_targetIndex)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v30_sourceIndex)))))) (fun
    (_v31_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget)))) => (fun (_v32_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget)))) => (fun (_v33_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v6_rightTarget)))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (fun (_v34_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (fun (_v35_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource))) => (fun (_v36_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v34_row) ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v35_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v36_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v34_row _v35_column _v36_depth))))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v6_rightTarget) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)))) (fun
    (_v37_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_leftTarget) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v6_rightTarget) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth))))
    _v37_endpoint)) (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_leftTarget) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth))) (fun
    (_v38_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_leftTarget) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v6_rightTarget) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v38_endpoint
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v6_rightTarget) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (fun (_v39_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (fun (_v40_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource))) => (fun (_v41_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v39_row) ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v40_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v41_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v39_row _v40_column _v41_depth))))))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)) (fun (_v42_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (fun (_v43_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) => (fun (_v44_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v42_row))) ((PSigma.fst
    _v8_second) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v42_row)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v43_column))) ((PSigma.fst (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v43_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v44_depth))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v44_depth)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_leftSource) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v42_row)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v43_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v44_depth))) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v42_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v43_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v44_depth))))))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (fun (_v45_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (fun (_v46_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource))) => (fun (_v47_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v45_row) ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v46_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v47_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v45_row _v46_column _v47_depth))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource) (fun (_v48_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))
    => (fun (_v49_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) => (fun (_v50_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v8_second) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v48_row) ((PSigma.fst
    (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v49_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v50_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource) _v48_row _v49_column _v50_depth))))))) (fun
    (_v51_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (fun (_v52_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (fun (_v53_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource))) => (fun (_v54_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v52_row) ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v53_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v54_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v52_row _v53_column _v54_depth))))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v6_rightTarget) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth))))
    _v51_endpoint)) (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v6_rightTarget) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth))) (fun
    (_v55_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (fun (_v56_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (fun (_v57_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource))) => (fun (_v58_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v56_row) ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v57_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v58_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v56_row _v57_column _v58_depth))))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v6_rightTarget) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (fun (_v59_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (fun (_v60_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource))) => (fun (_v61_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v59_row) ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v60_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v61_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v59_row _v60_column _v61_depth))))))
    _v55_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource) (fun (_v62_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))
    => (fun (_v63_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) => (fun (_v64_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v8_second) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v62_row) ((PSigma.fst
    (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v63_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v64_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource) _v62_row _v63_column _v64_depth))))))
    ((PSigma.snd (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)) (fun (_v65_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (fun (_v66_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) => (fun (_v67_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v65_row))) ((PSigma.fst
    _v8_second) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v65_row)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v66_column))) ((PSigma.fst (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v66_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v67_depth))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v67_depth)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_leftSource) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v65_row)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v66_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v67_depth))) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v65_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v66_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v67_depth))))))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)) (fun (_v68_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (fun (_v69_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) => (fun (_v70_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v71_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (fun (_v72_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource))) => (fun (_v73_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v71_row) ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v72_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v73_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v71_row _v72_column _v73_depth)))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v68_row)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v69_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v70_depth))) ((fun (_v74_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) => (fun (_v75_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))
    => (fun (_v76_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((PSigma.fst _v8_second) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v31_row)) _v74_row) ((PSigma.fst (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) _v75_column))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v76_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource) _v74_row _v75_column _v76_depth)))))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v68_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v69_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v70_depth)))))))) (fun (_v77_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (fun (_v78_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (fun (_v79_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource))) => (fun (_v80_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v78_row) ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v79_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v80_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v78_row _v79_column _v80_depth))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource) (fun (_v81_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))
    => (fun (_v82_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) => (fun (_v83_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v8_second) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v81_row) ((PSigma.fst
    (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v82_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v83_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource) _v81_row _v82_column _v83_depth)))))))
    _v77_endpoint)) (_v14_tripleProductExpansion (fun (_v84_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource))) => (fun (_v85_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)))
    => (fun (_v86_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v31_row)) _v84_row) ((PSigma.fst (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) _v85_column))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v86_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v84_row _v85_column _v86_depth))))) (fun
    (_v87_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_rightSource))) => (fun (_v88_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) => (fun (_v89_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v8_second) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v87_row)
    ((PSigma.fst (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v88_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v89_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource) _v87_row _v88_column _v89_depth))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)) (fun (_v90_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (fun (_v91_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) => (fun (_v92_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v90_row))) ((PSigma.fst
    _v8_second) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v90_row)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v91_column))) ((PSigma.fst (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v91_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v92_depth))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v92_depth)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_leftSource) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v90_row)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v91_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v92_depth))) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v90_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v91_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v92_depth))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree_congr _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)) (fun (_v93_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))) => (fun (_v94_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)))) => (fun (_v95_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v96_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (fun (_v97_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource))) => (fun (_v98_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) _v96_row) ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) _v97_column)) ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v98_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource) _v96_row _v97_column _v98_depth)))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v93_row)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v94_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v95_depth))) ((fun (_v99_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) => (fun (_v100_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))
    => (fun (_v101_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((PSigma.fst _v8_second) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v31_row)) _v99_row) ((PSigma.fst (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) _v100_column))
    ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) _v101_depth))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource) _v99_row _v100_column _v101_depth)))))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v93_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v94_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v95_depth))))))) (fun (_v102_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))) => (fun (_v103_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)))) => (fun (_v104_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v102_row))) ((PSigma.fst
    _v8_second) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v102_row)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst
    (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v103_column))) ((PSigma.fst (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v103_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((PSigma.fst (PSigma.snd (PSigma.snd _v7_first)))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v104_depth))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v104_depth)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_leftSource) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v102_row)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v103_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v104_depth))) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v102_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v103_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v104_depth)))))))) (fun (_v105_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))) => (fun (_v106_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)))) => (fun (_v107_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)))) => (_v23_weightedCoefficientInterchange
    ((PSigma.fst _v7_first) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v6_rightTarget))) _v31_row)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v105_row))) ((PSigma.fst (PSigma.snd _v7_first)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v6_rightTarget))) _v32_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v106_column))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v7_first))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v107_depth))) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_leftSource)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v105_row)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v106_column)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v107_depth))) ((PSigma.fst _v8_second) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v6_rightTarget))) _v31_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v105_row))) ((PSigma.fst
    (PSigma.snd _v8_second)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v6_rightTarget))) _v32_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v106_column))) ((PSigma.fst (PSigma.snd (PSigma.snd _v8_second))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_leftTarget) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v6_rightTarget))) _v33_depth)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v107_depth)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_rightSource) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v105_row)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v106_column)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)))
    _v107_depth))))))))))))))))))) (fun (_v108_a : _v1_K) => (fun (_v109_b : _v1_K) => (fun (_v110_c : _v1_K) => (fun (_v111_value
    : _v1_K) => (fun (_v112_d : _v1_K) => (fun (_v113_e : _v1_K) => (fun (_v114_f : _v1_K) => (fun (_v115_otherValue : _v1_K) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v108_a _v109_b) _v110_c)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v112_d _v113_e) _v114_f)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v111_value
    _v115_otherValue)) (fun (_v116_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v108_a _v109_b) _v110_c) _v111_value) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v112_d _v113_e) _v114_f) _v115_otherValue)) _v116_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.mul_interchange _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v108_a _v109_b) _v110_c) _v111_value (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v112_d _v113_e) _v114_f) _v115_otherValue)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v108_a _v112_d)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v109_b _v113_e))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v110_c _v114_f))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v111_value _v115_otherValue)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v108_a _v109_b) _v110_c)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v112_d _v113_e) _v114_f)) (fun (_v117_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v108_a _v109_b) _v110_c)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v112_d _v113_e) _v114_f)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v111_value
    _v115_otherValue)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v117_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v111_value _v115_otherValue)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v108_a _v112_d)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v109_b _v113_e))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v110_c _v114_f))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.mul_three_pairs _v1_K _v2_ring _v108_a _v109_b _v110_c _v112_d
    _v113_e _v114_f))))))))))))) (fun (_v118_leftValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource)) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource)) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource))) => (fun (_v119_rightValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)) (fun (_v120_pairedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v121_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (fun (_v122_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_leftSource) (fun (_v123_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues _v121_row _v122_column
    _v123_depth)))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v120_pairedRow))) ((fun (_v124_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_rightSource) (fun (_v125_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource) (fun (_v126_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues _v124_row _v125_column
    _v126_depth)))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v120_pairedRow)))))) (fun (_v127_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) _v118_leftValues)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource) _v119_rightValues))
    _v127_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.sum_mul_sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource) (fun (_v128_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_leftSource) (fun (_v129_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_leftSource) (fun (_v130_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues _v128_row _v129_column
    _v130_depth)))))) (fun (_v131_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_rightSource) (fun (_v132_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource) (fun (_v133_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues _v131_row _v132_column
    _v133_depth))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)) (fun (_v134_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (fun (_v135_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) => (fun (_v136_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v118_leftValues (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v134_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v135_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v136_depth)))
    (_v119_rightValues (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v134_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v135_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v136_depth)))))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (fun (_v137_pairedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)) (fun (_v138_pairedColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v139_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (fun (_v140_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v137_pairedRow)) _v139_column
    _v140_depth)))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v138_pairedColumn))) ((fun (_v141_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource) (fun (_v142_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v137_pairedRow)) _v141_column
    _v142_depth)))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v138_pairedColumn)))))))) (fun (_v143_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)) (fun (_v144_pairedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v145_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (fun (_v146_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_leftSource) (fun (_v147_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues _v145_row _v146_column
    _v147_depth)))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v144_pairedRow))) ((fun (_v148_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_rightSource) (fun (_v149_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource) (fun (_v150_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues _v148_row _v149_column
    _v150_depth)))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v144_pairedRow)))))) _v143_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (fun (_v151_pairedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v152_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (fun (_v153_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_leftSource) (fun (_v154_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues _v152_row _v153_column
    _v154_depth)))))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v151_pairedRow))) ((fun (_v155_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_rightSource) (fun (_v156_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource) (fun (_v157_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues _v155_row _v156_column
    _v157_depth)))))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v151_pairedRow))))) (fun (_v158_pairedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)) (fun (_v159_pairedColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v160_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (fun (_v161_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v158_pairedRow)) _v160_column
    _v161_depth)))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v159_pairedColumn))) ((fun (_v162_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource) (fun (_v163_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v158_pairedRow)) _v162_column
    _v163_depth)))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v159_pairedColumn))))))) (fun (_v164_pairedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.sum_mul_sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource) (fun (_v165_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_leftSource) (fun (_v166_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v164_pairedRow)) _v165_column
    _v166_depth)))) (fun (_v167_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource) (fun (_v168_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v164_pairedRow)) _v167_column
    _v168_depth))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.TripleSums.sumThree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)) (fun (_v169_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (fun (_v170_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) => (fun (_v171_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v118_leftValues (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v169_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v170_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v171_depth)))
    (_v119_rightValues (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v169_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v170_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v171_depth)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)) (fun (_v172_pairedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)) (fun (_v173_pairedColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v174_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (fun (_v175_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v172_pairedRow)) _v174_column
    _v175_depth)))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v173_pairedColumn))) ((fun (_v176_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource) (fun (_v177_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v172_pairedRow)) _v176_column
    _v177_depth)))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v173_pairedColumn))))))) (fun (_v178_pairedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)) (fun (_v179_pairedColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)) (fun (_v180_pairedDepth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)))) => ((fun (_v181_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (fun (_v182_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) => (fun (_v183_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v118_leftValues (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v181_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v182_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v183_depth)))
    (_v119_rightValues (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v181_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v182_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v183_depth))))))) _v178_pairedRow _v179_pairedColumn _v180_pairedDepth)))))) (fun (_v184_pairedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)) (fun (_v185_pairedColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v186_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (fun (_v187_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v184_pairedRow)) _v186_column
    _v187_depth)))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v185_pairedColumn))) ((fun (_v188_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_rightSource) (fun (_v189_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v184_pairedRow)) _v188_column
    _v189_depth)))) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v185_pairedColumn))))) (fun (_v190_pairedColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)) (fun (_v191_pairedDepth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource)))) => ((fun (_v192_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource)))) => (fun (_v193_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource)))) => (fun (_v194_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v118_leftValues (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v192_row)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v193_column)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) _v194_depth)))
    (_v119_rightValues (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v5_rightSource))) _v192_row)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource))) _v193_column)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource))) _v194_depth))))))) _v184_pairedRow _v190_pairedColumn _v191_pairedDepth)))) (fun (_v195_pairedColumn
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v5_rightSource)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.sum_mul_sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v5_rightSource) (fun (_v196_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_leftSource))) => (_v118_leftValues (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v184_pairedRow)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v195_pairedColumn))
    _v196_depth)) (fun (_v197_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_rightSource))) => (_v119_rightValues (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_rightSource))) _v184_pairedRow)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_leftSource) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_rightSource))) _v195_pairedColumn))
    _v197_depth))))))))))))

theorem packedProductCoefficient (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_left : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_xLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))) (_v6_yLeft :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)))
    (_v7_zLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left))) (_v8_xRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))) (_v9_yRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (_v10_zRight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) :
    (((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (PSigma.mk _v5_xLeft _v8_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (PSigma.mk _v6_yLeft _v9_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) (PSigma.mk _v7_zLeft _v10_zRight))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v5_xLeft _v6_yLeft _v7_zLeft) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right)
    _v8_xRight _v9_yRight _v10_zRight))) :=
  (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v12_typedCoordinate : (PSigma (fun
    (_v11_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v12_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight)))) (fun (_v13_endpoint :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v15_typedCoordinate : (PSigma (fun
    (_v14_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v15_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v17_typedCoordinate : (PSigma (fun
    (_v16_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v17_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) ((fun (_v19_typedCoordinate : (PSigma (fun
    (_v18_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_right))))) => _v19_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight))))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v21_typedCoordinate : (PSigma (fun
    (_v20_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v21_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v23_typedCoordinate : (PSigma (fun
    (_v22_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v23_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) ((fun (_v25_typedCoordinate : (PSigma (fun
    (_v24_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_right))))) => _v25_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight))))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) (PSigma.fst _v13_endpoint) (PSigma.fst ((fun (_v27_typedCoordinate : (PSigma (fun (_v26_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))))) =>
    _v27_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))) (PSigma.fst ((fun (_v29_typedCoordinate : (PSigma (fun
    (_v28_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_right))))) => _v29_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right) (PSigma.snd _v13_endpoint) (PSigma.snd ((fun
    (_v31_typedCoordinate : (PSigma (fun (_v30_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))))) => _v31_typedCoordinate) (PSigma.mk _v6_yLeft
    _v9_yRight))) (PSigma.snd ((fun (_v33_typedCoordinate : (PSigma (fun (_v32_firstCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))))) =>
    _v33_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v35_typedCoordinate : (PSigma (fun
    (_v34_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v35_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight)))) (fun (_v36_endpoint :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v38_typedCoordinate : (PSigma (fun
    (_v37_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v38_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v40_typedCoordinate : (PSigma (fun
    (_v39_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v40_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) ((fun (_v42_typedCoordinate : (PSigma (fun
    (_v41_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_right))))) => _v42_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight))))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v44_typedCoordinate : (PSigma (fun
    (_v43_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v44_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v46_typedCoordinate : (PSigma (fun
    (_v45_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v46_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) ((fun (_v48_typedCoordinate : (PSigma (fun
    (_v47_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_right))))) => _v48_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight))))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v50_typedCoordinate : (PSigma (fun
    (_v49_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v50_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.fst _v36_endpoint) (PSigma.fst
    ((fun (_v52_typedCoordinate : (PSigma (fun (_v51_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))))) => _v52_typedCoordinate) (PSigma.mk _v7_zLeft
    _v10_zRight)))) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v54_typedCoordinate : (PSigma (fun
    (_v53_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v54_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.snd _v36_endpoint) (PSigma.snd
    ((fun (_v56_typedCoordinate : (PSigma (fun (_v55_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))))) => _v56_typedCoordinate) (PSigma.mk _v7_zLeft
    _v10_zRight))))))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) ((fun (_v58_typedCoordinate : (PSigma (fun
    (_v57_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_right))))) => _v58_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight)))) (fun (_v59_endpoint :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v61_typedCoordinate : (PSigma (fun
    (_v60_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v61_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v63_typedCoordinate : (PSigma (fun
    (_v62_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v63_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) ((fun (_v65_typedCoordinate : (PSigma (fun
    (_v64_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_right))))) => _v65_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight))))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v67_typedCoordinate : (PSigma (fun
    (_v66_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v67_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v69_typedCoordinate : (PSigma (fun
    (_v68_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v69_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) ((fun (_v71_typedCoordinate : (PSigma (fun
    (_v70_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_right))))) => _v71_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight))))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v73_typedCoordinate : (PSigma (fun
    (_v72_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v73_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v75_typedCoordinate : (PSigma (fun
    (_v74_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v75_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))))) (PSigma.fst _v59_endpoint))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v77_typedCoordinate : (PSigma (fun
    (_v76_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v77_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v79_typedCoordinate : (PSigma (fun
    (_v78_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v79_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))))) (PSigma.snd _v59_endpoint))))) rfl ((fun
    (_v81_typedCoordinate : (PSigma (fun (_v80_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))))) => _v81_typedCoordinate) (PSigma.mk _v7_zLeft
    _v10_zRight)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_right))) ((fun (_v83_typedCoordinate : (PSigma (fun
    (_v82_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_right))))) => _v83_typedCoordinate) (PSigma.mk _v7_zLeft _v10_zRight)))) ((fun (_v85_typedCoordinate : (PSigma (fun
    (_v84_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v85_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_right))) ((fun (_v87_typedCoordinate : (PSigma (fun
    (_v86_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v4_right))))) => _v87_typedCoordinate) (PSigma.mk _v6_yLeft _v9_yRight)))) ((fun (_v89_typedCoordinate : (PSigma (fun
    (_v88_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v89_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_right))) ((fun (_v91_typedCoordinate : (PSigma (fun
    (_v90_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v3_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K _v4_right))))) => _v91_typedCoordinate) (PSigma.mk _v5_xLeft _v8_xRight))))

opaque packedProductSwapLast (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_left : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_middle :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_left _v5_right) _v4_middle)) :=
  (packedRestrictionPullback _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v3_left _v5_right) _v4_middle) (fun (_v6_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right) _v4_middle)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) _v6_x)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) _v6_x)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) _v6_x))))))) (fun (_v7_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right) _v4_middle)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) _v7_y)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) _v7_y)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) _v7_y))))))) (fun (_v8_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right) _v4_middle)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) _v8_z)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) _v8_z)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) _v8_z))))))) (fun (_v9_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right) _v4_middle)))) => (fun (_v10_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right) _v4_middle)))) => (fun (_v11_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right) _v4_middle)))) => ((fun (_v12_xLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))) => (fun (_v13_yLeft :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))) => (fun
    (_v14_zLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left))) => (fun (_v15_xMiddle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) => (fun (_v16_yMiddle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) =>
    (fun (_v17_zMiddle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_middle))) => (fun (_v18_xRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) => (fun (_v19_yRight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) =>
    (fun (_v20_zRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle)
    _v15_xMiddle _v16_yMiddle _v17_zMiddle)) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight
    _v19_yRight _v20_zRight)) (fun (_v21_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    _v21_endpoint)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_right) _v18_xRight _v19_yRight _v20_zRight))) (fun (_v22_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    _v22_endpoint)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))) (fun (_v23_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    _v23_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle)) (fun
    (_v24_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) _v24_endpoint)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)) (fun
    (_v25_endpoint : _v1_K) => (@Eq _v1_K _v25_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle)
    _v15_xMiddle _v16_yMiddle _v17_zMiddle)) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight
    _v19_yRight _v20_zRight)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_right) _v18_xRight _v19_yRight _v20_zRight))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle)) _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle)) _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v20_zRight)))
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle)) _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle)) _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v20_zRight)))
    (fun (_v26_endpoint : _v1_K) => (@Eq _v1_K _v26_endpoint ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle)) _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle)) _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v20_zRight)))))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)) (fun
    (_v27_endpoint : _v1_K) => (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle)) _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle)) _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v20_zRight)))
    _v27_endpoint)) (packedProductCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v18_xRight
    _v19_yRight _v20_zRight) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle)
    _v15_xMiddle _v16_yMiddle _v17_zMiddle)) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight
    _v19_yRight _v20_zRight)) (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle))) (fun
    (_v28_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v28_endpoint
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle)
    _v15_xMiddle _v16_yMiddle _v17_zMiddle)) (packedProductCoefficient _v1_K _v2_ring _v3_left _v4_middle _v12_xLeft _v13_yLeft
    _v14_zLeft _v15_xMiddle _v16_yMiddle _v17_zMiddle)))))))))))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) _v9_x)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) _v10_y)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) _v11_z)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) _v9_x)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) _v10_y)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) _v11_z)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v4_middle))) _v9_x)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v4_middle))) _v10_y)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v4_middle))) _v11_z)))))))))

opaque packedRestrictionCompose (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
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

opaque packedProductUnassociate (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_left : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_middle :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)) :=
  (packedRestrictionPullback _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right) (fun (_v6_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) _v6_x)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.mk (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) _v6_x)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) _v6_x))))))) (fun (_v7_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) _v7_y)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.mk (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) _v7_y)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) _v7_y))))))) (fun (_v8_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) _v8_z)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.mk (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) _v8_z)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) _v8_z))))))) (fun (_v9_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)))) => (fun (_v10_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)))) => (fun (_v11_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)))) => ((fun (_v12_xLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))) => (fun (_v13_yLeft :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))) => (fun
    (_v14_zLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left))) => (fun (_v15_xMiddle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) => (fun (_v16_yMiddle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) =>
    (fun (_v17_zMiddle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_middle))) => (fun (_v18_xRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) => (fun (_v19_yRight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) =>
    (fun (_v20_zRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_right) _v18_xRight _v19_yRight _v20_zRight))) (fun (_v21_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))
    _v21_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v12_xLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.mk _v15_xMiddle _v18_xRight))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v13_yLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.mk _v16_yMiddle _v19_yRight))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v14_zLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.mk _v17_zMiddle _v20_zRight))))) (@Eq.ndrec
    _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v12_xLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.mk _v15_xMiddle _v18_xRight))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v13_yLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.mk _v16_yMiddle _v19_yRight))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v14_zLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.mk _v17_zMiddle _v20_zRight))))) (fun
    (_v22_endpoint : _v1_K) => (@Eq _v1_K _v22_endpoint ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v12_xLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.mk _v15_xMiddle _v18_xRight))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v13_yLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.mk _v16_yMiddle _v19_yRight))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v14_zLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.mk _v17_zMiddle _v20_zRight))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.mk _v15_xMiddle _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.mk _v16_yMiddle _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.mk _v17_zMiddle _v20_zRight)))) (fun
    (_v23_endpoint : _v1_K) => (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v12_xLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.mk _v15_xMiddle _v18_xRight))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v13_yLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.mk _v16_yMiddle _v19_yRight))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (PSigma.mk _v14_zLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.mk _v17_zMiddle _v20_zRight))))) _v23_endpoint))
    (packedProductCoefficient _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right) _v12_xLeft _v13_yLeft _v14_zLeft (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.mk _v15_xMiddle _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.mk _v16_yMiddle _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.mk _v17_zMiddle _v20_zRight)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))) (@Eq.ndrec
    _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.mk _v15_xMiddle _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.mk _v16_yMiddle _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.mk _v17_zMiddle _v20_zRight))) (fun
    (_v24_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.mk _v15_xMiddle _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.mk _v16_yMiddle _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.mk _v17_zMiddle _v20_zRight))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) _v24_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle
    _v17_zMiddle) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))
    (packedProductCoefficient _v1_K _v2_ring _v4_middle _v5_right _v15_xMiddle _v16_yMiddle _v17_zMiddle _v18_xRight _v19_yRight
    _v20_zRight)))))))))))))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) _v9_x)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) _v10_y)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) _v11_z)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) _v9_x)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) _v10_y)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) _v11_z)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) _v9_x)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) _v10_y)) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) _v11_z)))))))

opaque packedProductAssociate (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_left : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_middle :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v3_left (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_middle _v5_right))) :=
  (packedRestrictionPullback _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v3_left (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v4_middle _v5_right)) (fun (_v6_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v6_x)) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v6_x)))))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v6_x))))))) (fun (_v7_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v7_y)) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v7_y)))))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v7_y))))))) (fun (_v8_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v8_z)) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v8_z)))))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v8_z))))))) (fun (_v9_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))))) => (fun (_v10_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))))) => (fun (_v11_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))))) => ((fun (_v12_xLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))) => (fun (_v13_yLeft :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))) => (fun
    (_v14_zLeft : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left))) => (fun (_v15_xMiddle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) => (fun (_v16_yMiddle :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) =>
    (fun (_v17_zMiddle : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K _v4_middle))) => (fun (_v18_xRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) => (fun (_v19_yRight :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) =>
    (fun (_v20_zRight : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle)
    _v15_xMiddle _v16_yMiddle _v17_zMiddle)) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight
    _v19_yRight _v20_zRight)) (fun (_v21_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_right) _v18_xRight _v19_yRight _v20_zRight))) _v21_endpoint)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)) (fun
    (_v22_endpoint : _v1_K) => (@Eq _v1_K _v22_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle)
    _v15_xMiddle _v16_yMiddle _v17_zMiddle)) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight
    _v19_yRight _v20_zRight)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    _v5_right) _v18_xRight _v19_yRight _v20_zRight))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle)) _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle)) _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v20_zRight)))
    (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle)) _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle)) _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v20_zRight)))
    (fun (_v23_endpoint : _v1_K) => (@Eq _v1_K _v23_endpoint ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle)) _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle)) _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v20_zRight)))))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle) _v15_xMiddle _v16_yMiddle _v17_zMiddle))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)) (fun
    (_v24_endpoint : _v1_K) => (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle)) _v18_xRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle)) _v19_yRight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v5_right))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v20_zRight)))
    _v24_endpoint)) (packedProductCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle) _v5_right (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)) _v18_xRight
    _v19_yRight _v20_zRight) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle)
    _v15_xMiddle _v16_yMiddle _v17_zMiddle)) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight
    _v19_yRight _v20_zRight)) (@Eq.ndrec _v1_K ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle))) (fun
    (_v25_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v3_left
    _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle))) (PSigma.mk _v12_xLeft _v15_xMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle))) (PSigma.mk _v13_yLeft _v16_yMiddle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle))) (PSigma.mk _v14_zLeft _v17_zMiddle)))
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v25_endpoint
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v5_right) _v18_xRight _v19_yRight _v20_zRight)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K _v3_left) _v12_xLeft _v13_yLeft _v14_zLeft) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v4_middle)
    _v15_xMiddle _v16_yMiddle _v17_zMiddle)) (packedProductCoefficient _v1_K _v2_ring _v3_left _v4_middle _v12_xLeft _v13_yLeft
    _v14_zLeft _v15_xMiddle _v16_yMiddle _v17_zMiddle)))))))))))))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v9_x)) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v10_y)) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v11_z)) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v9_x)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v10_y)))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v11_z)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v9_x)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v10_y)))) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v4_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v5_right))) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v3_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring _v4_middle
    _v5_right)))) _v11_z)))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions

end
