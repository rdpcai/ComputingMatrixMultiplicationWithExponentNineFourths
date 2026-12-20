import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.CoordinateRestrictions

opaque restriction_to_packed_coordinates (_v1_K : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v6_firstEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v7_secondEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v8_thirdEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v9_tensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K _v2_X _v3_Y _v4_Z)) :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.Restriction _v1_K _v2_X _v3_Y _v4_Z
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration)) _v5_ring _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_tensor
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_K
    _v2_X _v3_Y _v4_Z _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_tensor))) :=
  (((fun (_v11_restrictionBuilder : (∀ (_v10_identityInput : (rdpc.MatrixMultiplicationExponent.TensorCalculus.Restriction _v1_K
    _v2_X _v3_Y _v4_Z _v2_X _v3_Y _v4_Z _v5_ring _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_tensor
    _v9_tensor)), (rdpc.MatrixMultiplicationExponent.TensorCalculus.Restriction _v1_K _v2_X _v3_Y _v4_Z
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration)) _v5_ring _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_tensor
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.ofTensor _v1_K
    _v2_X _v3_Y _v4_Z _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_tensor))))) => _v11_restrictionBuilder)
    (fun (_v12_identityRestriction : (rdpc.MatrixMultiplicationExponent.TensorCalculus.Restriction _v1_K _v2_X _v3_Y _v4_Z _v2_X
    _v3_Y _v4_Z _v5_ring _v6_firstEnumeration _v7_secondEnumeration _v8_thirdEnumeration _v9_tensor _v9_tensor)) => (PSigma.mk
    (fun (_v13_i : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => ((PSigma.fst _v12_identityRestriction) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v6_firstEnumeration _v13_i))) (PSigma.mk (fun (_v14_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => ((PSigma.fst (PSigma.snd
    _v12_identityRestriction)) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v14_j)))
    (PSigma.mk (fun (_v15_k : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v8_thirdEnumeration))) => ((PSigma.fst (PSigma.snd (PSigma.snd
    _v12_identityRestriction))) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v15_k))) (fun
    (_v16_i : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v6_firstEnumeration))) => (fun (_v17_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v7_secondEnumeration))) => (fun (_v18_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v8_thirdEnumeration))) => ((PSigma.snd (PSigma.snd (PSigma.snd _v12_identityRestriction)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v6_firstEnumeration _v16_i)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v7_secondEnumeration _v17_j)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v8_thirdEnumeration _v18_k))))))))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionIdentity _v1_K _v2_X _v3_Y _v4_Z _v5_ring _v6_firstEnumeration
    _v7_secondEnumeration _v8_thirdEnumeration _v9_tensor))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.StageExactification.CoordinateRestrictions

end
