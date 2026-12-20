import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part10

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

theorem theActualInterpolationMapsMoveTheFiniteContractionAcrossNodes (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_coefficientRows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_nodes : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_transformation : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_K _v4_nodes) _v3_coefficientRows)) (_v6_coefficientValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    _v3_coefficientRows)) (_v7_nodeValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v4_nodes)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v8_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_coefficientRows (fun (_v9_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v9_coefficientRow)
    (_v5_transformation _v9_coefficientRow _v8_evaluationNode)))) (_v7_nodeValues _v8_evaluationNode)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_coefficientRows (fun (_v10_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v10_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v11_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_transformation _v10_coefficientRow _v11_evaluationNode) (_v7_nodeValues _v11_evaluationNode)))))))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_coefficientRows (fun
    (_v12_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v13_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v12_coefficientRow)
    (_v5_transformation _v12_coefficientRow _v13_evaluationNode)) (_v7_nodeValues _v13_evaluationNode)))))) (fun
    (_v14_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes
    (fun (_v15_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_coefficientRows (fun (_v16_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_coefficientRows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues
    _v16_coefficientRow) (_v5_transformation _v16_coefficientRow _v15_evaluationNode)))) (_v7_nodeValues _v15_evaluationNode))))
    _v14_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun
    (_v17_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_coefficientRows ((fun (_v18_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (fun (_v19_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_coefficientValues _v19_coefficientRow) (_v5_transformation _v19_coefficientRow _v18_evaluationNode))
    (_v7_nodeValues _v18_evaluationNode)))) _v17_evaluationNode)))) (fun (_v20_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v21_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_coefficientRows (fun (_v22_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v22_coefficientRow)
    (_v5_transformation _v22_coefficientRow _v21_evaluationNode)))) (_v7_nodeValues _v21_evaluationNode))))
    _v20_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v4_nodes (fun
    (_v23_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_coefficientRows (fun (_v24_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_coefficientRows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues
    _v24_coefficientRow) (_v5_transformation _v24_coefficientRow _v23_evaluationNode)))) (_v7_nodeValues _v23_evaluationNode)))
    (fun (_v25_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_coefficientRows ((fun (_v26_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (fun (_v27_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_coefficientValues _v27_coefficientRow) (_v5_transformation _v27_coefficientRow _v26_evaluationNode))
    (_v7_nodeValues _v26_evaluationNode)))) _v25_evaluationNode))) (fun (_v28_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul
    _v1_K _v2_ring _v3_coefficientRows (fun (_v29_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_coefficientRows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues
    _v29_coefficientRow) (_v5_transformation _v29_coefficientRow _v28_evaluationNode))) (_v7_nodeValues _v28_evaluationNode))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_coefficientRows (fun (_v30_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v31_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v30_coefficientRow)
    (_v5_transformation _v30_coefficientRow _v31_evaluationNode)) (_v7_nodeValues _v31_evaluationNode))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_K _v2_ring _v4_nodes _v3_coefficientRows (fun
    (_v32_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (fun (_v33_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_coefficientValues _v33_coefficientRow) (_v5_transformation _v33_coefficientRow _v32_evaluationNode))
    (_v7_nodeValues _v32_evaluationNode)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    _v3_coefficientRows (fun (_v34_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v34_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v35_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_transformation _v34_coefficientRow _v35_evaluationNode) (_v7_nodeValues _v35_evaluationNode)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v3_coefficientRows (fun (_v36_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v37_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v36_coefficientRow)
    (_v5_transformation _v36_coefficientRow _v37_evaluationNode)) (_v7_nodeValues _v37_evaluationNode))))) (fun
    (_v38_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v38_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v39_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_transformation _v38_coefficientRow _v39_evaluationNode) (_v7_nodeValues _v39_evaluationNode)))))) (fun
    (_v40_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_coefficientRows)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v41_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_coefficientValues _v40_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (_v5_transformation _v40_coefficientRow _v41_evaluationNode) (_v7_nodeValues _v41_evaluationNode))))) (fun
    (_v42_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes
    (fun (_v43_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_coefficientValues _v40_coefficientRow) (_v5_transformation _v40_coefficientRow _v43_evaluationNode))
    (_v7_nodeValues _v43_evaluationNode)))) _v42_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr
    _v1_K _v2_ring _v4_nodes (fun (_v44_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v6_coefficientValues _v40_coefficientRow) (_v5_transformation _v40_coefficientRow _v44_evaluationNode))
    (_v7_nodeValues _v44_evaluationNode))) (fun (_v45_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v40_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_transformation _v40_coefficientRow
    _v45_evaluationNode) (_v7_nodeValues _v45_evaluationNode)))) (fun (_v46_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc
    _v1_K _v2_ring (_v6_coefficientValues _v40_coefficientRow) (_v5_transformation _v40_coefficientRow _v46_evaluationNode)
    (_v7_nodeValues _v46_evaluationNode)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (_v6_coefficientValues _v40_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun
    (_v47_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_transformation _v40_coefficientRow
    _v47_evaluationNode) (_v7_nodeValues _v47_evaluationNode))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v40_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodes (fun (_v48_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_transformation _v40_coefficientRow _v48_evaluationNode) (_v7_nodeValues _v48_evaluationNode))))) (fun
    (_v49_replaceCoordinate : _v1_K) => (@Eq _v1_K _v49_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v6_coefficientValues _v40_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    _v4_nodes (fun (_v50_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_transformation _v40_coefficientRow
    _v50_evaluationNode) (_v7_nodeValues _v50_evaluationNode))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v4_nodes (fun (_v51_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v6_coefficientValues _v40_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_transformation _v40_coefficientRow
    _v51_evaluationNode) (_v7_nodeValues _v51_evaluationNode))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_K
    _v2_ring _v4_nodes (_v6_coefficientValues _v40_coefficientRow) (fun (_v52_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodes)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_transformation _v40_coefficientRow _v52_evaluationNode) (_v7_nodeValues _v52_evaluationNode)))))))))

def theMonomialHasAnExplicitNewtonBasisExpansion (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_monomialDegree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_K
    :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    _v1_K)) (fun (_v8_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v8_basis)) (fun (_v9_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previousTrial : (∀ (_v10_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), _v1_K)) => (fun (_v12_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v13_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v14_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial :
    _v1_K) => (_v11_previousTrial _v14_previousTrialBound))) _v12_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v12_basis)
    (_v11_previousTrial _v12_basis)))))) _v4_monomialDegree) _v5_basisOrder)

theorem monomialNewtonCoordinatesVanishAfterTheirActualDegree (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_monomialDegree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_beyond : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_monomialDegree) _v5_basisOrder)) : ((theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter
    _v4_monomialDegree _v5_basisOrder) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v8_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v9_beyondDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_trialBound) _v8_basis)), ((theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v7_trialBound
    _v8_basis) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))) (fun (_v10_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_beyondDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v10_basis)) => (xmlSumRec% ((fun (_v16_sectorDecision : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = _v10_basis))
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = _v10_basis) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v17_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = _v10_basis)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((fun (_v18_rightCase :
    (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = _v10_basis) → False) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (_v16_sectorDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v10_basis)) ((fun (_v12_insideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = _v10_basis)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_basis (fun (_v13_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v13_rewriteNatural)) _v11_beyondDegree rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v14_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rfl _v10_basis _v12_insideSector))))))) ((fun (_v15_outsideSector : (((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    _v10_basis) → False) : Prop)) => rfl))))) (fun (_v19_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v22_previousTrial : (∀ (_v20_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v21_beyondDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previousTrialBound) _v20_basis)), ((theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter
    _v19_previousTrialBound _v20_basis) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))) => (fun
    (_v23_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v24_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v25_beyondDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound)) _v24_trialBound)),
    ((theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound) _v24_trialBound) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) (fun (_v26_beyondDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim ((theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound)) _v26_beyondDegree)))) (fun
    (_v27_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_previousTrial : (∀
    (_v28_beyondDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previousTrialBound)) _v27_previousTrialBound)), ((theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound) _v27_previousTrialBound) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) => (fun (_v30_beyondDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v31_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v19_previousTrialBound _v27_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)) (theMonomialHasAnExplicitNewtonBasisExpansion
    _v1_K _v2_ring _v3_parameter _v19_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound)))) _v31_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)) (theMonomialHasAnExplicitNewtonBasisExpansion
    _v1_K _v2_ring _v3_parameter _v19_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (fun (_v32_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v19_previousTrialBound _v27_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)) (theMonomialHasAnExplicitNewtonBasisExpansion
    _v1_K _v2_ring _v3_parameter _v19_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound)))) _v32_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))) (fun (_v33_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion
    _v1_K _v2_ring _v3_parameter _v19_previousTrialBound _v27_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))) _v33_replaceCoordinate)) (@Eq.ndrec _v1_K
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v19_previousTrialBound _v27_previousTrialBound)
    (fun (_v34_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v19_previousTrialBound _v27_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v34_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v22_previousTrial _v27_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previousTrialBound) _v27_previousTrialBound _v30_beyondDegree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)) (theMonomialHasAnExplicitNewtonBasisExpansion
    _v1_K _v2_ring _v3_parameter _v19_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)) (fun (_v35_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))
    _v35_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v22_previousTrial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v36_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v19_previousTrialBound _v36_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v37_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v37_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v19_previousTrialBound _v19_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v19_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v19_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v19_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v38_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v38_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v19_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v19_previousTrialBound) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v19_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v39_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v19_previousTrialBound rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_rewriteNatural))) rfl _v19_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v19_previousTrialBound))))) _v30_beyondDegree))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))))))
    _v23_basis)))) _v4_monomialDegree) _v5_basisOrder _v6_beyond)

theorem theConstantMonomialReadsTheZeroNewtonBasisValue (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_lastBasisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_basisValues : (∀ (_v5_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), _v1_K)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v7_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v7_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v7_basis))))) = (_v6_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v6_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))
    (fun (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v9_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v9_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v9_basis))))) _v8_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v6_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    _v4_lastBasisOrder (fun (_v10_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun
    (_v11_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v11_basis)) (_v6_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v11_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v10_tailIndex))))) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v13_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v13_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v13_basis))))) _v12_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v14_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v14_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v14_basis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_lastBasisOrder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v15_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v16_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v16_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v16_basis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v15_tailIndex))))) (fun (_v17_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v18_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v18_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v18_basis))))) _v17_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_K _v2_ring _v4_lastBasisOrder (fun (_v19_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v19_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v19_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v6_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    _v4_lastBasisOrder (fun (_v20_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun
    (_v21_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v21_basis)) (_v6_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v21_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v20_tailIndex))))) (@Eq.ndrec _v1_K ((fun (_v22_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v22_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v22_basis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_lastBasisOrder)) (fun (_v23_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v24_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v24_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v24_basis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_lastBasisOrder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v25_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v26_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v26_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v26_basis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v25_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v23_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v27_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v28_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v28_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v28_basis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v27_tailIndex))))))) rfl (_v6_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (_v6_basisValues rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v6_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v29_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v30_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v30_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v30_basis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v29_tailIndex)))) (fun (_v31_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v6_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    _v4_lastBasisOrder (fun (_v32_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun
    (_v33_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v33_basis)) (_v6_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v33_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v32_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v6_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v31_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v34_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (fun (_v35_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v36_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v37_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v37_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v37_basis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v36_tailIndex)))) _v35_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v4_lastBasisOrder (fun (_v38_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v39_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v39_basis)) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v39_basis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v38_tailIndex))) (fun (_v40_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v41_suffix :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (_v6_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix)))) (fun (_v42_replaceCoordinate :
    _v1_K) => (@Eq _v1_K ((fun (_v43_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun
    (_v44_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v44_basis)) (_v6_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v44_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v43_tailIndex))) _v41_suffix) _v42_replaceCoordinate)) (@Eq.ndrec _v1_K (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix))) (fun
    (_v45_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix))) (_v6_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v45_replaceCoordinate (_v6_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (monomialNewtonCoordinatesVanishAfterTheirActualDegree
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v41_suffix)) (fun (_v46_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v46_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v41_suffix) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v41_suffix)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix)) (fun (_v47_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v41_suffix)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc _v4_lastBasisOrder
    _v41_suffix))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (_v6_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v41_suffix)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_const_zero _v1_K _v2_ring _v4_lastBasisOrder)))) (_v6_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_K
    _v2_ring (_v6_basisValues rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))

theorem aFiniteTriplingScalarSumSeparatesItsLastCoordinate (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_predecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_predecessor) _v4_values) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_predecessor (fun (_v5_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_predecessor)) => (_v4_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v3_predecessor _v5_earlier)))) (_v4_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v3_predecessor)))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_trialBound))),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_trialBound) _v7_values) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v6_trialBound (fun (_v8_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_trialBound)) => (_v7_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v6_trialBound _v8_earlier)))) (_v7_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v6_trialBound)))))) (fun (_v9_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_values)
    _v10_replaceCoordinate)) (@Eq.ndrec _v1_K (_v9_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_values) _v11_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_values) _v12_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v13_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (_v9_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v13_tailIndex))))) (fun (_v14_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v9_values) _v14_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_values) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (_v9_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v15_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v9_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v15_tailIndex)))) (fun (_v16_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v17_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (_v9_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v17_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v16_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_zero _v1_K _v2_ring (fun (_v18_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v18_tailIndex)))))) (_v9_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_K
    _v2_ring (_v9_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K _v19_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl
    (_v9_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v1_K _v2_ring (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v20_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v9_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v20_earlier)))) (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v21_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v21_replaceCoordinate (_v9_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v22_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (_v9_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v22_earlier)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v23_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (_v9_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v23_earlier)))) (fun (_v24_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v24_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v25_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v9_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v25_earlier)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_zero _v1_K _v2_ring (fun (_v26_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v9_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v26_earlier)))))))) (fun (_v27_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v30_previousTrial : (∀ (_v28_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v28_values) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v27_previousTrialBound (fun (_v29_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v27_previousTrialBound)) => (_v28_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v29_earlier)))) (_v28_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound)))))) => (fun (_v31_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound)))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun
    (_v32_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v33_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v33_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v32_earlier))))) ((fun (_v34_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v34_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound))) (fun (_v35_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)) _v31_values) _v35_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun (_v36_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v37_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v36_earlier)))) ((fun (_v38_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v38_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound)))) (fun (_v39_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)) _v31_values) _v39_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) (fun (_v40_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v40_tailIndex))))) (fun
    (_v41_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound)) _v31_values) _v41_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v31_values)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun (_v42_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v43_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v43_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v42_earlier)))) ((fun (_v44_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v44_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) (fun (_v45_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v45_tailIndex)))) (fun
    (_v46_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) (fun (_v47_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v47_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) _v46_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun (_v48_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v49_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v49_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v48_earlier)))) ((fun (_v50_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v50_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound))) (_v30_previousTrial (fun (_v51_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v51_tailIndex)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun
    (_v52_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v53_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v53_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v52_earlier))))) ((fun (_v54_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v54_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun
    (_v55_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v56_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v56_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v55_earlier))))) ((fun (_v57_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v57_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound))) (fun (_v58_replaceCoordinate : _v1_K) => (@Eq _v1_K _v58_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun (_v59_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v60_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v60_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v59_earlier))))) ((fun (_v61_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v61_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun (_v62_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v63_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v63_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v62_earlier)))) ((fun (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v64_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun
    (_v65_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v66_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v66_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v65_earlier)))) ((fun (_v67_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v67_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) (fun (_v68_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v68_earlier)))) (_v31_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun
    (_v69_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v70_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v70_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v69_earlier))))) (fun (_v71_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun (_v72_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v73_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v73_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v72_earlier))))) ((fun (_v74_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) _v74_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v71_replaceCoordinate ((fun
    (_v75_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v75_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v27_previousTrialBound))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) (fun (_v76_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v76_earlier)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) (fun (_v77_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v77_earlier)))) (fun (_v78_replaceCoordinate
    : _v1_K) => (@Eq _v1_K _v78_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) (fun (_v79_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v79_earlier)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v31_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v27_previousTrialBound (fun
    (_v80_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v27_previousTrialBound)) => ((fun (_v81_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound))) => (_v31_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v81_tailIndex)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v27_previousTrialBound _v80_earlier))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_K _v2_ring
    _v27_previousTrialBound (fun (_v82_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound))) => (_v31_values
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound) _v82_earlier)))))))))) _v3_predecessor)
    _v4_values)

theorem theFinalTriplingCodeHasTheLastNaturalOrdinal (_v1_predecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_predecessor)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v1_predecessor)) = _v1_predecessor) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_trialBound)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v2_trialBound)) = _v2_trialBound)) rfl (fun (_v3_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v4_previousTrial : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v3_previousTrialBound)) = _v3_previousTrialBound)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v3_previousTrialBound))) (fun (_v5_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previousTrialBound))) _v5_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v3_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v3_previousTrialBound)) (fun (_v6_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v3_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_rewriteNatural))) rfl
    _v3_previousTrialBound _v4_previousTrial)))) _v1_predecessor)

theorem theMonomialPowerStepCoevolvesWithTheNewtonBasis (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_lastBasisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_basisValues : (∀ (_v6_order : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), _v1_K)) (_v8_nextDegreeFits :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v4_lastBasisOrder)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v9_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v9_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v9_basis))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v10_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v5_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v10_basis)) ((fun (_v11_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_basisOrder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v11_basisOrder) (_v7_basisValues _v11_basisOrder))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v10_basis)))))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v12_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v13_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v14_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v14_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v13_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v13_basis))))) _v12_basis) ((fun (_v15_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v16_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v16_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v15_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v15_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v15_basis))))) _v12_basis)))) (fun (_v17_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v18_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v18_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v18_basis))))) _v17_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v19_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v20_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v20_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v19_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v19_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v21_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v22_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v22_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v21_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v21_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v21_basis))))))) (fun (_v23_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v24_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v24_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v24_basis))))) _v23_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v25_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v26_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v27_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v28_previousTrial :
    _v1_K) => ((fun (_v29_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v29_basisOrder))
    _v27_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v25_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v25_basis))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v30_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v31_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v31_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v30_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v30_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v30_basis))))))) (fun (_v32_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v33_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v33_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v33_basis))))) _v32_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v34_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v35_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v36_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v37_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v38_previousTrial :
    _v1_K) => ((fun (_v39_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v39_basisOrder))
    _v37_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v35_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v35_basis)))) _v34_basis) ((fun (_v40_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v41_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v41_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v40_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v40_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v40_basis))))) _v34_basis)))) (fun (_v42_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v43_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v43_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v43_basis))))) _v42_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v44_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v44_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v44_basis)))) (fun (_v45_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v46_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v47_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v48_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v49_previousTrial :
    _v1_K) => ((fun (_v50_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v50_basisOrder))
    _v48_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v46_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v46_basis)))) _v45_basis) ((fun (_v51_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v52_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v52_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v51_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v51_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v51_basis))))) _v45_basis))) (fun (_v53_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v54_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v55_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v56_previousTrial :
    _v1_K) => ((fun (_v57_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v57_basisOrder))
    _v55_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v58_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v58_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)))) (fun (_v59_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v60_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v61_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v62_previousTrial : _v1_K) => ((fun (_v63_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v63_basisOrder)) _v61_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) ((fun (_v64_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v64_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)))) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) _v59_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v65_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v66_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v67_previousTrial :
    _v1_K) => ((fun (_v68_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v68_basisOrder))
    _v66_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) ((fun (_v69_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v69_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis)))) (fun (_v70_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v71_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v72_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v73_previousTrial :
    _v1_K) => ((fun (_v74_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v74_basisOrder))
    _v72_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) ((fun (_v75_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v75_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)))) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) _v70_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.right_distrib
    _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v76_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v77_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v78_previousTrial :
    _v1_K) => ((fun (_v79_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v79_basisOrder))
    _v77_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) ((fun (_v80_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v80_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v81_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v82_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v83_previousTrial : _v1_K) => ((fun (_v84_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v84_basisOrder)) _v82_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v85_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v85_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) ((fun (_v86_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v86_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))) (fun (_v87_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v88_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v89_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v90_previousTrial : _v1_K) => ((fun (_v91_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v91_basisOrder)) _v89_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) ((fun (_v92_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v92_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v93_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v94_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v95_previousTrial : _v1_K) => ((fun (_v96_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v96_basisOrder)) _v94_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v87_replaceCoordinate
    (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun
    (_v97_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v5_degree _v97_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis)) ((fun (_v98_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v98_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))))) ((fun (_v99_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v100_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v101_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v102_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v103_previousTrial :
    _v1_K) => ((fun (_v104_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v104_basisOrder))
    _v102_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v100_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v100_basis)))) _v99_basis) ((fun (_v105_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v106_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v106_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v105_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v105_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v105_basis))))) _v99_basis))) _v53_basis) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v107_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v107_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))) (fun (_v108_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v109_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v110_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v111_previousTrial : _v1_K) => ((fun (_v112_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v112_basisOrder)) _v110_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v113_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v113_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v114_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v115_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v116_previousTrial :
    _v1_K) => ((fun (_v117_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v117_basisOrder))
    _v115_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis))) _v108_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v118_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v118_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring ((fun (_v119_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v119_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v53_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v53_basis)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v120_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v121_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v122_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v123_previousTrial :
    _v1_K) => ((fun (_v124_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v124_basisOrder))
    _v122_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v120_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v120_basis))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v125_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v126_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v126_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v125_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v125_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v125_basis))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v127_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v128_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v129_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v130_previousTrial :
    _v1_K) => ((fun (_v131_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v131_basisOrder))
    _v129_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v127_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v127_basis)))) (fun (_v132_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v133_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v133_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v132_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v132_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v132_basis))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v134_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v135_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v135_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v134_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v134_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v136_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v137_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v137_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v136_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v136_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v136_basis))))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v138_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v139_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v140_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v141_previousTrial :
    _v1_K) => ((fun (_v142_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v142_basisOrder))
    _v140_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v138_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v138_basis))))) (fun (_v143_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v144_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v145_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v146_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v147_previousTrial :
    _v1_K) => ((fun (_v148_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v148_basisOrder))
    _v146_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v144_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v144_basis))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v149_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v150_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v150_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v149_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v149_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v149_basis))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    _v143_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v151_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v152_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v152_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v151_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v151_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v151_basis))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v153_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v154_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v154_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v153_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v153_basis)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v155_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v156_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v156_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v155_earlier)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v155_earlier)))))) (fun (_v157_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v158_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v159_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v160_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v161_previousTrial : _v1_K) => ((fun (_v162_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v162_basisOrder)) _v160_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v158_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v158_basis))))) _v157_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v163_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v164_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v165_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v166_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v167_previousTrial :
    _v1_K) => ((fun (_v168_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v168_basisOrder))
    _v166_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v164_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v164_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v163_tailIndex)))) (fun (_v169_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v170_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v171_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v172_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v173_previousTrial :
    _v1_K) => ((fun (_v174_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v174_basisOrder))
    _v172_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v170_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v170_basis))))) _v169_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v175_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v176_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v177_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v178_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v179_previousTrial :
    _v1_K) => ((fun (_v180_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v180_basisOrder))
    _v178_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v176_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v176_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v175_tailIndex))))) (fun (_v181_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v182_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v183_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v184_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v185_previousTrial :
    _v1_K) => ((fun (_v186_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v186_basisOrder))
    _v184_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v182_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v182_basis))))) _v181_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v187_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v188_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v189_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v190_previousTrial :
    _v1_K) => ((fun (_v191_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v191_basisOrder))
    _v189_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v187_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v187_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_lastBasisOrder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v192_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v193_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v194_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v195_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v196_previousTrial :
    _v1_K) => ((fun (_v197_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v197_basisOrder))
    _v195_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v193_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v193_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v192_tailIndex))))) (fun (_v198_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v199_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v200_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v201_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v202_previousTrial :
    _v1_K) => ((fun (_v203_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v203_basisOrder))
    _v201_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v199_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v199_basis))))) _v198_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_K
    _v2_ring _v4_lastBasisOrder (fun (_v204_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v205_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v206_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v207_previousTrial : _v1_K) => ((fun (_v208_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v208_basisOrder)) _v206_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v204_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v204_basis))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v4_lastBasisOrder (fun (_v209_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_lastBasisOrder)) => ((fun (_v210_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v211_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v212_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v213_previousTrial : _v1_K) => ((fun (_v214_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v214_basisOrder)) _v212_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v210_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v210_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v209_tailIndex))))) (@Eq.ndrec _v1_K ((fun (_v215_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v216_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v217_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v218_previousTrial : _v1_K) => ((fun (_v219_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v219_basisOrder)) _v217_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v215_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v215_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_lastBasisOrder)) (fun
    (_v220_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun
    (_v221_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v222_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v223_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v224_previousTrial :
    _v1_K) => ((fun (_v225_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v225_basisOrder))
    _v223_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v221_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v221_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v4_lastBasisOrder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v226_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v227_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v228_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v229_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v230_previousTrial :
    _v1_K) => ((fun (_v231_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v231_basisOrder))
    _v229_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v227_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v227_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v226_tailIndex))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v220_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v232_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v233_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v234_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v235_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v236_previousTrial :
    _v1_K) => ((fun (_v237_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v237_basisOrder))
    _v235_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v233_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v233_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v232_tailIndex))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (_v7_basisValues
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    _v4_lastBasisOrder (fun (_v238_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun
    (_v239_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v240_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v241_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v242_previousTrial :
    _v1_K) => ((fun (_v243_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v243_basisOrder))
    _v241_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v239_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v239_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v238_tailIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v244_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v245_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v246_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v247_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v248_previousTrial :
    _v1_K) => ((fun (_v249_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v249_basisOrder))
    _v247_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v245_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v245_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v244_tailIndex)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun
    (_v250_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v251_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v251_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder
    _v250_earlier)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v250_earlier))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v4_lastBasisOrder (fun (_v252_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v253_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v254_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v255_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v256_previousTrial :
    _v1_K) => ((fun (_v257_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v257_basisOrder))
    _v255_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v253_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v253_basis)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder
    _v252_tailIndex))) (fun (_v258_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v259_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v259_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder
    _v258_earlier)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v258_earlier))))) (fun (_v260_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v260_earlier)) (fun (_v261_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v262_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v263_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v264_previousTrial :
    _v1_K) => ((fun (_v265_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v265_basisOrder))
    _v263_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v260_earlier))) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v4_lastBasisOrder _v260_earlier)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v266_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v267_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v268_previousTrial : _v1_K) => ((fun (_v269_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v269_basisOrder)) _v267_previousTrialBound))) _v261_rewriteNatural) (_v7_basisValues
    _v261_rewriteNatural)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v260_earlier))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc _v4_lastBasisOrder _v260_earlier)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v270_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v271_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v271_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v270_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v270_basis)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v272_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v273_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v273_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v272_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v272_basis)))))) (fun (_v274_replaceCoordinate :
    _v1_K) => (@Eq _v1_K _v274_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v275_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v276_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v276_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v275_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v275_basis)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v277_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v278_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v278_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v277_earlier)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v277_earlier)))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v279_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v280_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v280_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v279_earlier)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v279_earlier)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun
    (_v281_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v282_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v283_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v283_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v282_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v282_basis)))))) _v281_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v284_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v285_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v285_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v284_earlier)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v284_earlier)))))) ((fun (_v286_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v287_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v287_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v286_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v286_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder))) (fun (_v288_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v289_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v290_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v290_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v289_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v289_basis)))))) _v288_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v291_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v292_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v293_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v293_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v292_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v292_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v4_lastBasisOrder _v291_earlier)))) ((fun (_v294_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v295_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v295_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v294_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v294_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder))) (fun (_v296_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v297_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v298_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v298_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v297_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v297_basis)))))) _v296_replaceCoordinate))
    (aFiniteTriplingScalarSumSeparatesItsLastCoordinate _v1_K _v2_ring _v4_lastBasisOrder (fun (_v299_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v300_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v300_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v299_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v299_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v4_lastBasisOrder (fun (_v301_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v302_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v302_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder
    _v301_earlier)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v301_earlier)))))) ((fun (_v303_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v304_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v304_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v303_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v303_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder
    (fun (_v305_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v306_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v307_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v307_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v306_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v306_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v4_lastBasisOrder _v305_earlier)))) (fun (_v308_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v4_lastBasisOrder (fun (_v309_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) =>
    ((fun (_v310_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v311_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v311_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v310_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v310_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v4_lastBasisOrder _v309_earlier)))) ((fun (_v312_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v313_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v313_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v312_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v312_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v308_replaceCoordinate ((fun
    (_v314_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v315_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v315_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v314_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v314_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun
    (_v316_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v317_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v317_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder
    _v316_earlier)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v316_earlier))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v4_lastBasisOrder (fun (_v318_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => ((fun (_v319_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v320_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v320_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v319_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v319_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v4_lastBasisOrder _v318_earlier))) (fun (_v321_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v322_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v322_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder
    _v321_earlier)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v321_earlier))))) (fun (_v323_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v4_lastBasisOrder _v323_earlier)) (fun (_v324_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v325_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v325_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v4_lastBasisOrder _v323_earlier))) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    _v4_lastBasisOrder _v323_earlier))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun
    (_v326_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v5_degree _v326_basisOrder)) _v324_rewriteNatural) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v324_rewriteNatural))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v323_earlier)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    _v4_lastBasisOrder _v323_earlier)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v327_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v328_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v328_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v327_earlier)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v327_earlier)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    ((fun (_v329_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v330_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v330_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v329_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v329_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder)) (fun (_v331_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v332_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v333_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v333_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v332_earlier)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v332_earlier)))))) ((fun (_v334_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v335_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v335_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v334_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v334_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v336_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v337_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v337_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v336_earlier)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v336_earlier)))))) _v331_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v338_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v338_basisOrder)) _v4_lastBasisOrder) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) (fun (_v339_replaceCoordinate : _v1_K) => (@Eq
    _v1_K ((fun (_v340_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v341_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v341_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v340_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v340_basis)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder)) _v339_replaceCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder)) (fun (_v342_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v343_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v343_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder))) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v4_lastBasisOrder))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v344_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v344_basisOrder)) _v342_rewriteNatural) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v342_rewriteNatural))))) rfl _v4_lastBasisOrder
    (theFinalTriplingCodeHasTheLastNaturalOrdinal _v4_lastBasisOrder)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) (fun (_v345_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v346_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v346_basisOrder)) _v4_lastBasisOrder) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) _v345_replaceCoordinate)) (@Eq.ndrec _v1_K ((fun
    (_v347_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v5_degree _v347_basisOrder)) _v4_lastBasisOrder) (fun (_v348_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v349_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v349_basisOrder)) _v4_lastBasisOrder) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v348_replaceCoordinate (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (monomialNewtonCoordinatesVanishAfterTheirActualDegree
    _v1_K _v2_ring _v3_parameter _v5_degree _v4_lastBasisOrder _v8_nextDegreeFits))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v350_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v351_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v351_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v350_earlier)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v350_earlier)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_lastBasisOrder (fun (_v352_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_lastBasisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v353_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v353_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_lastBasisOrder _v352_earlier)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_lastBasisOrder _v352_earlier)))))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v354_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v355_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v356_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v356_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v355_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v355_basis))))) _v354_basis) ((fun (_v357_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v358_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v358_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v357_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v357_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v357_basis))))) _v354_basis)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v359_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v360_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v361_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v361_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v360_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v360_basis))))) _v359_basis) ((fun (_v362_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v363_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v363_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v362_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v362_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v362_basis))))) _v359_basis)))) (fun (_v364_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v364_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v365_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v366_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v367_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v367_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v366_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v366_basis))))) _v365_basis) ((fun (_v368_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v369_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v369_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v368_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v368_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v368_basis))))) _v365_basis)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v370_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v371_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v371_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v370_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v370_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) (fun (_v372_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v373_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v373_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v372_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v372_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v372_basis))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v374_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v375_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v375_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v374_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v374_basis))))) (fun (_v376_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v377_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v377_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v376_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v376_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v376_basis)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v378_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v379_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v379_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v378_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v378_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v378_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v378_basis))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) (fun (_v380_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v381_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v382_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v382_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v381_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v381_basis))))) _v380_basis) ((fun (_v383_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v384_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v384_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v383_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v383_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v383_basis))))) _v380_basis))) (fun (_v385_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v386_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v386_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v385_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v385_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v385_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v385_basis)))))) (fun (_v387_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) => (@Eq.ndrec _v1_K ((fun (_v388_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v389_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v389_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v388_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v388_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v388_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v388_basis)))))) _v387_basis) (fun (_v390_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v390_replaceCoordinate ((fun (_v391_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v392_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v392_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v391_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v391_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v391_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v391_basis)))))) _v387_basis))) rfl ((fun (_v393_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v394_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v395_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v395_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v394_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v394_basis))))) _v393_basis) ((fun (_v396_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v397_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring
    _v3_parameter _v5_degree _v397_basisOrder)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v396_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v396_basis)) (_v7_basisValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v396_basis))))) _v393_basis))) _v387_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib
    _v1_K _v2_ring ((fun (_v398_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v5_degree _v398_basisOrder))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v387_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v387_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasisOrder) _v387_basis)) (_v7_basisValues (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasisOrder) _v387_basis))))))))

theorem theNewtonEvaluationShiftIsMultiplicationByItsPoint (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_point : _v1_K) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring ((fun (_v6_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint
    _v1_K _v2_ring _v3_parameter _v6_basis _v5_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_degree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree) ((fun (_v7_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v7_basis _v5_point)) _v4_degree))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v4_degree _v5_point) _v5_point)) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v4_degree _v5_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v4_degree))) (fun (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v4_degree _v5_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point))) _v8_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree))) (fun (_v9_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v4_degree _v5_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point))) _v9_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter _v4_degree) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree
    _v5_point)) (fun (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v4_degree _v5_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree)))) _v10_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter _v4_degree) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree
    _v5_point))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v4_degree _v5_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v4_degree))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree))) (fun (_v11_replaceCoordinate :
    _v1_K) => (@Eq _v1_K _v11_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v4_degree _v5_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v4_degree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v4_degree _v5_point) _v5_point) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v4_degree)) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v4_degree _v5_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v4_degree _v5_point) _v12_replaceCoordinate))) rfl _v5_point (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring _v5_point (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)) _v13_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree))) (fun (_v14_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v4_degree)) _v14_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v4_degree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)) (fun (_v15_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point _v15_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_degree)))) _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_K _v2_ring _v5_point))))

theorem theExactNewtonExpansionEvaluatesTheOriginalMonomial (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_lastBasis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_degreeFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_degree _v4_lastBasis)) (_v7_point : _v1_K) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v8_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v5_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v8_basis)) ((fun (_v9_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v9_basis
    _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) _v8_basis))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_point _v5_degree)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v11_withinDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_trialBound _v4_lastBasis)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v12_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v10_trialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v12_basis)) ((fun (_v13_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v13_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v12_basis))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_point _v10_trialBound)))) (fun (_v14_withinDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastBasis)) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v15_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v16_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v16_basis)) ((fun (_v17_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v17_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v16_basis))))) _v15_replaceCoordinate))
    (theConstantMonomialReadsTheZeroNewtonBasisValue _v1_K _v2_ring _v3_parameter _v4_lastBasis (fun (_v18_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v18_basis _v7_point))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_point
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v7_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_replaceCoordinate : _v1_K) => (@Eq
    _v1_K _v19_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_point
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero _v1_K _v2_ring _v7_point)))) (fun (_v20_previousTrialBound
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v24_previousTrial : (∀ (_v21_withinDegree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v20_previousTrialBound _v4_lastBasis)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v22_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v22_basis)) ((fun (_v23_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v23_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v22_basis))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_point _v20_previousTrialBound)))) => (fun
    (_v25_withinDegree : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound) _v4_lastBasis)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v7_point _v20_previousTrialBound) _v7_point) (fun (_v26_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v27_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v27_basis)) ((fun (_v28_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v28_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v27_basis))))) _v26_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v29_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v29_basis)) ((fun (_v30_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v30_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v29_basis))))) _v7_point) (fun (_v31_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v32_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v32_basis)) ((fun (_v33_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v33_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v32_basis))))) _v31_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v34_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v34_basis)) ((fun (_v35_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v35_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v34_basis))) _v7_point))) (fun (_v36_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v37_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v37_basis)) ((fun (_v38_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v38_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v37_basis))))) _v36_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v39_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v39_basis)) ((fun (_v40_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun
    (_v41_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v41_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_basisOrder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v40_basisOrder) ((fun (_v42_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v42_basis _v7_point)) _v40_basisOrder))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v39_basis))))) (fun (_v43_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v44_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v44_basis)) ((fun (_v45_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v45_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v44_basis))))) _v43_replaceCoordinate))
    (theMonomialPowerStepCoevolvesWithTheNewtonBasis _v1_K _v2_ring _v3_parameter _v4_lastBasis _v20_previousTrialBound (fun
    (_v46_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v46_basis _v7_point)) _v25_withinDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v47_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v47_basis)) ((fun (_v48_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v48_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v47_basis))) _v7_point)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v49_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v49_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v50_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v50_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v49_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v49_basis)) ((fun (_v51_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v51_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v49_basis)))))) (fun (_v52_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v52_basis)) ((fun (_v53_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v53_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v52_basis))) _v7_point)) (fun (_v54_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v54_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v55_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v55_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis)) _v7_point)) (fun (_v56_replaceCoordinate :
    _v1_K) => (@Eq _v1_K ((fun (_v57_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v57_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v58_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v58_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v57_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v57_basis)) ((fun (_v59_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v59_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v57_basis)))))) _v54_basis) _v56_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v60_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v60_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v54_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v54_basis)) ((fun (_v61_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v61_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis)))) (fun (_v62_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion
    _v1_K _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v63_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v63_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v54_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v54_basis)) ((fun (_v64_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v64_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis)) _v62_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v65_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v65_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis)) _v7_point)
    (theNewtonEvaluationShiftIsMultiplicationByItsPoint _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v54_basis) _v7_point)) ((fun (_v66_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v66_basis)) ((fun (_v67_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v67_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v66_basis))) _v7_point)) _v54_basis) (@Eq.ndrec _v1_K
    ((fun (_v68_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v68_basis)) ((fun (_v69_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v69_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v68_basis))) _v7_point)) _v54_basis) (fun
    (_v70_replaceCoordinate : _v1_K) => (@Eq _v1_K _v70_replaceCoordinate ((fun (_v71_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v71_basis)) ((fun (_v72_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v72_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v71_basis))) _v7_point)) _v54_basis))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v73_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v73_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis)) _v7_point))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis)) ((fun (_v74_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v74_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v54_basis)) _v7_point))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v75_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v75_basis)) ((fun (_v76_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v76_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v75_basis))))) _v7_point) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v77_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v77_basis)) ((fun (_v78_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v78_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v77_basis))))) _v7_point) (fun (_v79_replaceCoordinate
    : _v1_K) => (@Eq _v1_K _v79_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v80_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v80_basis)) ((fun (_v81_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v81_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v80_basis))))) _v7_point))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v82_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v82_basis)) ((fun (_v83_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v83_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v82_basis))) _v7_point)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v84_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v84_basis)) ((fun (_v85_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v85_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v84_basis)))) _v7_point)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v7_point _v20_previousTrialBound) _v7_point) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v86_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v86_basis)) ((fun (_v87_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v87_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v86_basis))))) (fun (_v88_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v89_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v89_basis)) ((fun (_v90_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    _v90_basis _v7_point)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v89_basis))))) _v7_point)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v88_replaceCoordinate _v7_point))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_point _v20_previousTrialBound) (_v24_previousTrial
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound) _v4_lastBasis (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v91_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v20_previousTrialBound _v91_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v92_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v92_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v20_previousTrialBound _v20_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v20_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v20_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v20_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v93_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v93_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v20_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v20_previousTrialBound) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v20_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v94_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v20_previousTrialBound rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v94_rewriteNatural))) rfl _v20_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v20_previousTrialBound)))) _v25_withinDegree))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound)) (fun (_v95_replaceCoordinate : _v1_K) => (@Eq
    _v1_K _v95_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v7_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v7_point _v20_previousTrialBound) _v7_point) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_succ _v1_K
    _v2_ring _v7_point _v20_previousTrialBound)))))) _v5_degree) _v6_degreeFits)

theorem successorDegreesHaveTheSameNewtonMonomialIndicator (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_second)) = (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v3_first _v4_second)) :=
  (xmlSumRec% ((fun (_v9_sectorDecision : (xmlCoproduct% ((_v3_first = _v4_second)) ((((_v3_first = _v4_second) → False) :
    Prop)))) => ((theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_second)) = (xmlSumElim% ((fun (_v10_leftCase :
    (_v3_first = _v4_second)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((fun (_v11_rightCase :
    (((_v3_first = _v4_second) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    (_v9_sectorDecision))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v3_first _v4_second)) ((fun
    (_v5_insideSector : (_v3_first = _v4_second)) => (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_first (fun (_v6_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_first) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_rewriteNatural))) rfl _v4_second _v5_insideSector)))) ((fun
    (_v7_outsideSector : (((_v3_first = _v4_second) → False) : Prop)) => (theNewtonMonomialIndicatorIsZeroAtADifferentDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_second) (fun (_v8_sameSuccessor :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_first) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_second))) => (_v7_outsideSector (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_injective _v3_first _v4_second
    _v8_sameSuccessor)))))))

def triplingNewtonBasisHasActualFinitePolynomialCoefficients (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_coefficientDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    _v1_K :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_coefficient : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    _v1_K)) (fun (_v8_coefficient : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v8_coefficient)) (fun (_v9_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previousTrial : (∀ (_v10_coefficient :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), _v1_K)) => (fun (_v12_coefficient :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v13_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v14_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial :
    _v1_K) => (_v11_previousTrial _v14_previousTrialBound))) _v12_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v9_previousTrialBound)
    (_v11_previousTrial _v12_coefficient))))))) _v4_basisOrder) _v5_coefficientDegree)

theorem theNewtonCoefficientShiftIsTheExactMonomialShift (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_coefficientDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v6_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v6_basis _v5_coefficientDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_basis) ((fun (_v7_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v7_basis _v5_coefficientDegree))
    _v4_basis))) = (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v9_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_previousTrial :
    _v1_K) => ((fun (_v11_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v4_basis _v11_degree))
    _v9_previousTrialBound))) _v5_coefficientDegree)) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v12_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v13_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_previousTrial :
    _v1_K) => ((fun (_v15_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v4_basis _v15_degree))
    _v13_previousTrialBound))) _v5_coefficientDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun
    (_v16_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v17_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v18_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v19_previousTrial : _v1_K) => ((fun (_v20_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v20_degree)) _v18_previousTrialBound))) _v5_coefficientDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v21_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v21_degree)) _v5_coefficientDegree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v22_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v22_degree)) _v5_coefficientDegree))) _v16_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v23_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v24_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v25_previousTrial : _v1_K) => ((fun (_v26_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v26_degree)) _v24_previousTrialBound))) _v5_coefficientDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v27_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v27_degree)) _v5_coefficientDegree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v28_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v28_degree)) _v5_coefficientDegree)))) (fun (_v29_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v30_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v31_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v32_previousTrial :
    _v1_K) => ((fun (_v33_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v4_basis _v33_degree))
    _v31_previousTrialBound))) _v5_coefficientDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_basis) ((fun (_v34_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v4_basis _v34_degree))
    _v5_coefficientDegree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v35_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v35_degree)) _v5_coefficientDegree))) _v29_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v36_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v37_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v38_previousTrial :
    _v1_K) => ((fun (_v39_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v4_basis _v39_degree))
    _v37_previousTrialBound))) _v5_coefficientDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v4_basis) ((fun (_v40_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v4_basis _v40_degree))
    _v5_coefficientDegree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v41_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v41_degree)) _v5_coefficientDegree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v42_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v43_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v44_previousTrial :
    _v1_K) => ((fun (_v45_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v4_basis _v45_degree))
    _v43_previousTrialBound))) _v5_coefficientDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v46_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v46_degree)) _v5_coefficientDegree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v47_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v47_degree)) _v5_coefficientDegree))) (fun (_v48_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v49_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v50_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v51_previousTrial : _v1_K) => ((fun (_v52_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v52_degree)) _v50_previousTrialBound))) _v5_coefficientDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v53_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v53_degree)) _v5_coefficientDegree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v54_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v54_degree)) _v5_coefficientDegree)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v55_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v56_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v57_previousTrial :
    _v1_K) => ((fun (_v58_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v4_basis _v58_degree))
    _v56_previousTrialBound))) _v5_coefficientDegree) _v48_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_basis) ((fun (_v59_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v59_degree)) _v5_coefficientDegree))))) (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat
    (fun (_v60_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v61_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v62_previousTrial : _v1_K) => ((fun (_v63_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v4_basis _v63_degree)) _v61_previousTrialBound))) _v5_coefficientDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_K _v2_ring
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v64_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v65_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v66_previousTrial :
    _v1_K) => ((fun (_v67_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v4_basis _v67_degree))
    _v65_previousTrialBound))) _v5_coefficientDegree)))

theorem theExactNewtonExpansionRecoversEachMonomialCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_lastBasis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_degreeFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_degree _v4_lastBasis)) (_v7_coefficientDegree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v8_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v5_degree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v8_basis)) ((fun (_v9_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v9_basis _v7_coefficientDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v8_basis))))) = (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v5_degree _v7_coefficientDegree)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v11_withinBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_trialBound _v4_lastBasis)), (∀ (_v12_coefficient :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v13_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v10_trialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v13_basis)) ((fun (_v14_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v14_basis _v12_coefficient)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v13_basis))))) = (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v10_trialBound _v12_coefficient))))) (fun (_v15_withinBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastBasis)) =>
    (fun (_v16_coefficient : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (theConstantMonomialReadsTheZeroNewtonBasisValue
    _v1_K _v2_ring _v3_parameter _v4_lastBasis (fun (_v17_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v17_basis _v16_coefficient))))) (fun
    (_v18_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v23_previousTrial : (∀
    (_v19_withinBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v18_previousTrialBound _v4_lastBasis)), (∀
    (_v20_coefficient : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v21_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v21_basis)) ((fun (_v22_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v22_basis _v20_coefficient)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v21_basis))))) = (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v18_previousTrialBound _v20_coefficient))))) => (fun (_v24_withinBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound) _v4_lastBasis)) => (fun (_v25_coefficient : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v26_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v27_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v27_basis)) ((fun (_v28_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v28_basis _v26_trialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v27_basis))))) = (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound) _v26_trialBound))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v29_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v30_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v30_basis)) ((fun (_v31_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v31_basis
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v30_basis))))) _v29_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v32_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (fun (_v33_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v34_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v34_basis)) ((fun (_v35_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v35_basis
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v34_basis))))) _v33_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v36_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v36_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) (fun (_v37_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v38_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v38_basis)) ((fun (_v39_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v39_basis
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v38_basis))))) _v37_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v40_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v40_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v41_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v41_basis rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v40_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v40_basis)) ((fun (_v42_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v42_basis rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v40_basis))))))) (fun (_v43_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v44_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v44_basis)) ((fun (_v45_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v45_basis
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v44_basis))))) _v43_replaceCoordinate))
    (theMonomialPowerStepCoevolvesWithTheNewtonBasis _v1_K _v2_ring _v3_parameter _v4_lastBasis _v18_previousTrialBound (fun
    (_v46_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter _v46_basis rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v24_withinBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v47_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v47_basis))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v48_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v49_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v50_previousTrial :
    _v1_K) => ((fun (_v51_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v47_basis) _v51_degree)) _v49_previousTrialBound))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v52_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v52_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v53_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v53_basis rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v52_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v52_basis)) ((fun (_v54_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v54_basis rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v52_basis)))))) (fun (_v55_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v55_basis))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v56_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v57_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v58_previousTrial :
    _v1_K) => ((fun (_v59_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v55_basis) _v59_degree)) _v57_previousTrialBound))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v60_basis
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v61_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v61_basis rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v60_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v60_basis)) ((fun (_v62_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v62_basis rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v60_basis)))) (fun (_v63_replaceCoordinate : _v1_K) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v60_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v64_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v64_basis rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v60_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v60_basis)) ((fun (_v65_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v65_basis rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v60_basis))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v60_basis)) _v63_replaceCoordinate))) rfl (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v66_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v67_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v68_previousTrial :
    _v1_K) => ((fun (_v69_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v60_basis) _v69_degree)) _v67_previousTrialBound))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (theNewtonCoefficientShiftIsTheExactMonomialShift _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v60_basis) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v70_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v71_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v71_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (fun (_v72_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v73_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v73_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_const_zero _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v74_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v74_replaceCoordinate (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v75_zeroSuccessor :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    _v18_previousTrialBound _v75_zeroSuccessor))))) (fun (_v76_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v79_previousTrial :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v77_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v77_basis)) ((fun (_v78_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v78_basis _v76_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v77_basis))))) = (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound) _v76_previousTrialBound))) => (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v18_previousTrialBound _v76_previousTrialBound) (fun (_v80_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v81_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v81_basis)) ((fun (_v82_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v82_basis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v81_basis))))) _v80_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v83_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v83_basis)) ((fun (_v84_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v84_basis _v76_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v83_basis))))) (fun (_v85_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v86_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v86_basis)) ((fun (_v87_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v87_basis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v86_basis))))) _v85_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v88_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v88_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v89_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v89_basis (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v88_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v88_basis)) ((fun (_v90_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v90_basis (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v88_basis))))))) (fun (_v91_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v92_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v92_basis)) ((fun (_v93_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v93_basis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v92_basis))))) _v91_replaceCoordinate)) (theMonomialPowerStepCoevolvesWithTheNewtonBasis _v1_K _v2_ring _v3_parameter
    _v4_lastBasis _v18_previousTrialBound (fun (_v94_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter _v94_basis
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound))) _v24_withinBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastBasis) (fun (_v95_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v95_basis))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v96_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v97_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v98_previousTrial :
    _v1_K) => ((fun (_v99_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v95_basis) _v99_degree)) _v97_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v76_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) (fun (_v100_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v100_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v101_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v101_basis (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v100_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v100_basis)) ((fun (_v102_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v102_basis (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v100_basis)))))) (fun (_v103_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_parameter _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v103_basis))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v104_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v105_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v106_previousTrial :
    _v1_K) => ((fun (_v107_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v103_basis) _v107_degree)) _v105_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v76_previousTrialBound)))) (fun (_v108_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v109_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v109_basis (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v108_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v108_basis)) ((fun (_v110_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v110_basis (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v108_basis)))) (fun (_v111_replaceCoordinate : _v1_K) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v108_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v112_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v112_basis (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v108_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis) _v108_basis)) ((fun (_v113_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_parameter _v113_basis (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v108_basis))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_parameter _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v108_basis)) _v111_replaceCoordinate))) rfl (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v114_trialBound
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v115_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v116_previousTrial :
    _v1_K) => ((fun (_v117_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v108_basis) _v117_degree)) _v115_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v76_previousTrialBound)) (theNewtonCoefficientShiftIsTheExactMonomialShift _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastBasis)
    _v108_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound))))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v18_previousTrialBound _v76_previousTrialBound) (_v23_previousTrial
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound) _v4_lastBasis (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v118_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v18_previousTrialBound _v118_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v119_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v119_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v18_previousTrialBound _v18_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v18_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v18_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v18_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v120_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v120_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v18_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v121_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v18_previousTrialBound rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v121_rewriteNatural))) rfl _v18_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v18_previousTrialBound)))) _v24_withinBound) _v76_previousTrialBound))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v18_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)) (fun
    (_v122_replaceCoordinate : _v1_K) => (@Eq _v1_K _v122_replaceCoordinate (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v76_previousTrialBound)))) rfl (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v18_previousTrialBound _v76_previousTrialBound) (successorDegreesHaveTheSameNewtonMonomialIndicator _v1_K
    _v2_ring _v18_previousTrialBound _v76_previousTrialBound))))) _v25_coefficient))))) _v5_degree) _v6_degreeFits
    _v7_coefficientDegree)

theorem theDivisionFreeTriplingMomentIsTheExactConvolutionCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_unitParameter : _v1_K) (_v4_lastNode :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_monomialDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_degreeFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_monomialDegree _v4_lastNode)) (_v7_outputDegree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_unit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v1_K _v2_ring _v3_unitParameter)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v9_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v10_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v11_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v11_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v11_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v11_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v11_coefficientRow)))))) _v10_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v12_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v13_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v14_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v12_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v13_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v15_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v13_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v12_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v12_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v13_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v13_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v12_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v13_basis)))))) _v10_coefficientRow _v9_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v9_node)) _v5_monomialDegree)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_monomialDegree _v7_outputDegree))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v16_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v16_basis)) ((fun (_v17_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter _v17_basis _v7_outputDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v16_basis)))))) (fun (_v18_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v19_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v20_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v21_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v21_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v21_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v21_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v21_coefficientRow)))))) _v20_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v22_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v23_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v24_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v22_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v23_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v25_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v23_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v22_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v22_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v23_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v23_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v22_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v23_basis)))))) _v20_coefficientRow _v19_node)))) ((fun (_v26_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v26_node)) _v5_monomialDegree)) _v19_node))))
    _v18_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v27_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v28_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v28_basis))) _v27_coefficientRow) (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v27_coefficientRow) _v7_outputDegree))))) (fun (_v29_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v30_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v31_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v32_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v32_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v32_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v32_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v32_coefficientRow)))))) _v31_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v33_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v34_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v35_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v33_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v34_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v36_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v34_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v33_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v33_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v34_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v34_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v33_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v34_basis)))))) _v31_coefficientRow _v30_node)))) ((fun (_v37_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v37_node)) _v5_monomialDegree)) _v30_node))))
    _v29_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v38_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v39_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v39_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v39_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v39_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v39_coefficientRow)))))) _v38_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v40_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v41_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v42_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v43_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v41_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v42_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v44_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v42_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v41_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v41_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v42_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v42_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v41_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v42_basis)))))) _v38_coefficientRow _v40_evaluationNode) ((fun (_v45_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v45_node)) _v5_monomialDegree))
    _v40_evaluationNode))))))) (fun (_v46_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v47_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v48_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v49_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v49_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v49_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v49_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v49_coefficientRow)))))) _v48_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v50_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v51_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v52_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v50_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v51_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v53_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v51_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v50_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v50_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v51_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v51_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v50_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v51_basis)))))) _v48_coefficientRow _v47_node)))) ((fun (_v54_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v54_node)) _v5_monomialDegree)) _v47_node))))
    _v46_replaceCoordinate)) (theActualInterpolationMapsMoveTheFiniteContractionAcrossNodes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v55_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v56_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v57_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v55_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v56_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v58_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v56_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v55_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v55_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v56_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v56_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v55_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v56_basis))))))) (fun (_v59_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v59_coefficientRow) _v7_outputDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v59_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v59_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v59_coefficientRow)))))) (fun (_v60_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v60_node)) _v5_monomialDegree))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v61_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v62_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v62_basis))) _v61_coefficientRow) (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v61_coefficientRow) _v7_outputDegree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v63_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v64_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v64_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v64_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v64_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v64_coefficientRow)))))) _v63_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v65_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v66_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v67_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v68_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v66_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v67_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v69_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v67_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v66_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v66_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v67_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v67_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v66_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v67_basis)))))) _v63_coefficientRow _v65_evaluationNode) ((fun (_v70_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v70_node)) _v5_monomialDegree))
    _v65_evaluationNode)))))) (fun (_v71_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v72_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v72_basis))) _v71_coefficientRow)
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v71_coefficientRow) _v7_outputDegree)))) (fun (_v73_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree) ((fun (_v74_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v74_basis))) _v73_basis))) (fun (_v75_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v76_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v77_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v77_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v77_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v77_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v77_coefficientRow)))))) _v76_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v78_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v79_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v80_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v81_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v79_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v80_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v82_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v80_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v79_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v79_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v80_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v80_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v79_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v80_basis)))))) _v76_coefficientRow _v78_evaluationNode) ((fun (_v83_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v83_node)) _v5_monomialDegree))
    _v78_evaluationNode)))))) _v73_basis) _v75_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree)) ((fun (_v84_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v84_basis))) _v73_basis)) (fun (_v85_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v86_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v87_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v87_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v87_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v87_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v87_coefficientRow)))))) _v86_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v88_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v89_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v90_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v91_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v89_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v90_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v92_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v90_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v89_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v89_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v90_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v90_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v89_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v90_basis)))))) _v86_coefficientRow _v88_evaluationNode) ((fun (_v93_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v93_node)) _v5_monomialDegree))
    _v88_evaluationNode)))))) _v73_basis) _v85_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)) ((fun (_v94_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v94_basis))) _v73_basis)) (fun (_v95_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v96_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v97_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v97_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v97_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v97_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v97_coefficientRow)))))) _v96_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v98_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v99_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v100_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v101_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v99_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v100_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v102_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v100_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v99_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v99_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v100_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v100_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v99_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v100_basis)))))) _v96_coefficientRow _v98_evaluationNode) ((fun (_v103_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v103_node)) _v5_monomialDegree))
    _v98_evaluationNode)))))) _v73_basis) _v95_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) ((fun (_v104_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v104_basis))) _v73_basis))) (fun (_v105_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v106_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v107_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v107_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v107_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v107_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v107_coefficientRow)))))) _v106_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v108_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v109_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v110_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v111_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v109_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v110_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v112_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v110_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v109_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v109_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v110_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v110_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v109_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v110_basis)))))) _v106_coefficientRow _v108_evaluationNode) ((fun (_v113_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v113_node)) _v5_monomialDegree))
    _v108_evaluationNode)))))) _v73_basis) _v105_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v114_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v115_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v116_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v117_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v115_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v116_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v118_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v116_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v115_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v115_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v116_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v116_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v115_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v116_basis)))))) _v73_basis _v114_column) ((fun (_v119_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v120_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v121_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v121_basis))) _v120_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v120_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v119_node))))))) _v114_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis)))))) (fun (_v122_replaceCoordinate : _v1_K)
    => (@Eq _v1_K ((fun (_v123_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v124_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v124_coefficientRow) _v7_outputDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v124_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v124_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v124_coefficientRow)))))) _v123_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v125_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v126_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v127_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v128_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v126_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v127_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v129_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v127_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v126_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v126_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v127_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v127_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v126_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v127_basis)))))) _v123_coefficientRow _v125_evaluationNode) ((fun (_v130_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v130_node)) _v5_monomialDegree))
    _v125_evaluationNode)))))) _v73_basis) _v122_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v131_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v132_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v133_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v134_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v132_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v133_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v135_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v133_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v132_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v132_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v133_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v133_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v132_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v133_basis)))))) _v73_basis _v131_column) ((fun (_v136_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v137_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v138_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v138_basis))) _v137_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v137_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v136_node))))))) _v131_column)))))) (fun (_v139_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v140_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v141_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v141_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v141_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v141_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v141_coefficientRow)))))) _v140_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v142_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v143_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v144_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v145_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v143_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v144_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v146_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v144_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v143_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v143_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v144_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v144_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v143_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v144_basis)))))) _v140_coefficientRow _v142_evaluationNode) ((fun (_v147_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v147_node)) _v5_monomialDegree))
    _v142_evaluationNode)))))) _v73_basis) _v139_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v148_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v149_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v150_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v151_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v149_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v150_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v152_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v150_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v149_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v149_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v150_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v150_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v149_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v150_basis)))))) _v73_basis _v148_column) ((fun (_v153_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v154_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v155_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v155_basis))) _v154_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v154_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v153_node))))))) _v148_column))))) (fun (_v156_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v157_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v158_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v158_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v158_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v158_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v158_coefficientRow)))))) _v157_coefficientRow) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v159_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v160_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v161_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v162_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v160_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v161_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v163_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v161_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v160_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v160_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v161_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v161_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v160_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v161_basis)))))) _v157_coefficientRow _v159_evaluationNode) ((fun (_v164_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v164_node)) _v5_monomialDegree))
    _v159_evaluationNode)))))) _v73_basis) _v156_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v165_evaluationNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v166_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v167_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v168_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v166_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v167_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v169_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v167_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v166_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v166_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v167_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v167_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v166_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v167_basis)))))) _v73_basis _v165_evaluationNode) ((fun (_v170_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v170_node)) _v5_monomialDegree)) _v165_evaluationNode)))) (fun (_v171_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v172_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v172_coefficientRow) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v172_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v172_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v172_coefficientRow)))))) _v73_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v173_evaluationNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v174_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v175_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v176_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v174_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v175_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v177_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v175_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v174_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v174_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v175_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v175_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v174_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v175_basis)))))) _v73_basis _v173_evaluationNode) ((fun (_v178_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v178_node)) _v5_monomialDegree)) _v173_evaluationNode))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v179_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v179_coefficientRow) _v7_outputDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v179_coefficientRow) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v179_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v179_coefficientRow)))))) _v73_basis) _v171_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v180_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v181_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v182_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v183_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v181_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v182_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v184_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v182_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v181_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v181_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v182_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v182_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v181_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v182_basis)))))) _v73_basis _v180_column) ((fun (_v185_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v186_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v187_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v187_basis))) _v186_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v186_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v185_node))))))) _v180_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v188_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v189_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v190_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v191_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v189_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v190_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v192_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v190_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v189_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v189_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v190_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v190_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v189_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v190_basis)))))) _v73_basis _v188_node) ((fun (_v193_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v193_node)) _v5_monomialDegree)) _v188_node))) (fun (_v194_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v195_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v196_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v197_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v195_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v196_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v198_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v196_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v195_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v195_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v196_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v196_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v195_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v196_basis)))))) _v73_basis _v194_node) ((fun (_v199_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v200_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v201_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v201_basis))) _v200_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v200_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v199_node))))))) _v194_node))) (fun (_v202_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (@Eq.ndrec _v1_K ((fun (_v203_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v203_node)) _v5_monomialDegree)) _v202_node) (fun
    (_v204_replaceCoordinate : _v1_K) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun
    (_v205_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (fun (_v206_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (xmlSumElim% ((fun (_v207_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v205_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v206_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v208_rightCase
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v206_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v205_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v205_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v206_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v206_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v205_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v206_basis)))))) _v73_basis _v202_node) ((fun (_v209_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v209_node)) _v5_monomialDegree)) _v202_node)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun
    (_v210_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (fun (_v211_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (xmlSumElim% ((fun (_v212_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v210_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v211_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v213_rightCase
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v211_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v210_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v210_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v211_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v211_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v210_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v211_basis)))))) _v73_basis _v202_node) _v204_replaceCoordinate))) rfl ((fun (_v214_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v215_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v216_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v216_basis))) _v215_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v215_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v214_node))))))) _v202_node) (@Eq.ndrec _v1_K ((fun (_v217_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v218_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v219_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v219_basis))) _v218_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v218_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v217_node))))))) _v202_node) (fun (_v220_replaceCoordinate : _v1_K) => (@Eq _v1_K _v220_replaceCoordinate ((fun (_v221_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v222_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v223_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v223_basis))) _v222_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v222_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v221_node))))))) _v202_node))) rfl ((fun (_v224_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v224_node)) _v5_monomialDegree)) _v202_node) (theExactNewtonExpansionEvaluatesTheOriginalMonomial _v1_K _v2_ring
    _v3_unitParameter _v4_lastNode _v5_monomialDegree _v6_degreeFits (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v202_node))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v225_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v226_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v227_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v228_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v226_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v227_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v229_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v227_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v226_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v226_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v227_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v227_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v226_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v227_basis)))))) _v73_basis _v225_column) ((fun (_v230_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v231_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v232_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v232_basis))) _v231_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v231_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v230_node))))))) _v225_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v233_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v234_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v235_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v236_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v234_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v235_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v237_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v235_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v234_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v234_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v235_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v235_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v234_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v235_basis)))))) _v73_basis _v233_column) ((fun (_v238_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v239_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v240_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v240_basis))) _v239_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v239_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v238_node))))))) _v233_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v241_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v242_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v243_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v244_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v242_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v243_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v245_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v243_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v242_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v242_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v243_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v243_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v242_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v243_basis)))))) _v73_basis _v241_column) ((fun (_v246_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v247_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v248_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v248_basis))) _v247_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v247_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v246_node))))))) _v241_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v249_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v250_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v251_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v252_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v250_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v251_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v253_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v251_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v250_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v250_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v251_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v251_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v250_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v251_basis)))))) _v73_basis _v249_column) ((fun (_v254_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v255_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v256_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v256_basis))) _v255_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v255_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v254_node))))))) _v249_column))))) (fun (_v257_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v258_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v259_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v260_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v261_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v259_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v260_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v262_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v260_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v259_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v259_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v260_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v260_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v259_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v260_basis)))))) _v73_basis _v258_column) ((fun (_v263_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v264_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v265_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v265_basis))) _v264_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v264_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v263_node))))))) _v258_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) _v257_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v266_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v267_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v268_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v269_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v267_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v268_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v270_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v268_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v267_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v267_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v268_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v268_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v267_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v268_basis)))))) _v73_basis _v266_column) ((fun (_v271_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v272_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v273_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v273_basis))) _v272_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v272_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v271_node))))))) _v266_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v274_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v275_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v276_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v277_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v275_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v276_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v278_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v276_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v275_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v275_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v276_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v276_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v275_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v276_basis)))))) _v73_basis _v274_column) ((fun (_v279_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v280_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v281_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v281_basis))) _v280_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v280_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v279_node))))))) _v274_column))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode) ((fun (_v282_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v282_basis))) _v73_basis))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v283_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v284_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v285_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v286_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v284_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v285_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v287_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v285_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v284_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v284_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v285_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v285_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v284_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v285_basis)))))) _v73_basis _v283_column) ((fun (_v288_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v289_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v290_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v290_basis))) _v289_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v289_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v288_node))))))) _v283_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis))))) (fun (_v291_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v292_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v293_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v294_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v295_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v293_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v294_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v296_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v294_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v293_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_unitParameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v293_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v294_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v294_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v293_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v294_basis)))))) _v73_basis _v292_column) ((fun (_v297_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v298_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v299_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v299_basis))) _v298_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v298_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v297_node))))))) _v292_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree) _v291_replaceCoordinate)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) ((fun (_v300_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v300_basis))) _v73_basis)) (clearedInterpolationRecoversTheExactNewtonCoordinateWithNoDivision _v1_K _v2_ring
    _v3_unitParameter _v4_lastNode (fun (_v301_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v301_basis))) _v73_basis
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v4_lastNode
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis)) _v8_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode)) ((fun (_v302_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v302_basis))) _v73_basis)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)) ((fun (_v303_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v303_basis))) _v73_basis)) (fun (_v304_replaceCoordinate : _v1_K) => (@Eq _v1_K _v304_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)) ((fun (_v305_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v305_basis))) _v73_basis)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode) ((fun (_v306_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v306_basis))) _v73_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) ((fun (_v307_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v307_basis))) _v73_basis)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree)) ((fun (_v308_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v308_basis))) _v73_basis)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode)) (fun (_v309_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)) ((fun (_v310_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v310_basis))) _v73_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v309_replaceCoordinate ((fun
    (_v311_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v311_basis))) _v73_basis)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode) (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) ((fun (_v312_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v312_basis))) _v73_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) ((fun (_v313_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v313_basis))) _v73_basis))) ((fun (_v314_coefficientRow
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v315_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v315_basis))) _v314_coefficientRow) (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v314_coefficientRow) _v7_outputDegree)))) _v73_basis)
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) ((fun (_v316_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v316_basis))) _v73_basis)) (fun (_v317_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v73_basis) _v7_outputDegree) ((fun (_v318_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v318_basis))) _v73_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode) _v317_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun
    (_v319_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v319_basis))) _v73_basis) (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v73_basis) _v7_outputDegree) ((fun (_v320_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v320_basis))) _v73_basis)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v321_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v321_basis)) ((fun (_v322_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter _v322_basis _v7_outputDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v321_basis)))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v323_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v323_basis)) ((fun (_v324_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_unitParameter _v324_basis _v7_outputDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v323_basis)))))) (fun (_v325_replaceCoordinate : _v1_K)
    => (@Eq _v1_K _v325_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v326_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v326_basis)) ((fun (_v327_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_unitParameter _v327_basis _v7_outputDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v326_basis)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v328_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v329_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v329_basis))) _v328_coefficientRow)
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v328_coefficientRow) _v7_outputDegree))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (fun (_v330_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v331_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v331_basis))) _v330_basis) (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v330_basis) _v7_outputDegree)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_monomialDegree _v7_outputDegree)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v332_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K _v2_ring _v3_unitParameter _v5_monomialDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v332_basis)) ((fun (_v333_basis : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_unitParameter _v333_basis _v7_outputDegree))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v332_basis))))) (fun (_v334_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v335_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theMonomialHasAnExplicitNewtonBasisExpansion _v1_K
    _v2_ring _v3_unitParameter _v5_monomialDegree (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v335_basis)) ((fun (_v336_basis :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring
    _v3_unitParameter _v336_basis _v7_outputDegree)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v335_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) _v334_replaceCoordinate))) rfl
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v5_monomialDegree _v7_outputDegree)
    (theExactNewtonExpansionRecoversEachMonomialCoefficient _v1_K _v2_ring _v3_unitParameter _v4_lastNode _v5_monomialDegree
    _v6_degreeFits _v7_outputDegree)))

theorem triplingPositiveAndInversePowersCancelOverTheOriginalRing (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_unit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v3_parameter)) (_v5_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v5_exponent)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_trialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_trialBound)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v7_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v8_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v9_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v9_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero _v1_K _v2_ring _v3_parameter))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v10_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero
    _v1_K _v2_ring (PSigma.fst _v4_unit)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring))) (fun (_v11_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v12_previousTrial : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v11_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v11_previousTrialBound)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst _v4_unit) _v3_parameter) (fun
    (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) _v13_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_parameter (PSigma.fst _v4_unit)) (fun
    (_v14_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) _v14_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_parameter (PSigma.fst _v4_unit))) (fun
    (_v15_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) _v15_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v11_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_parameter (PSigma.fst _v4_unit))) (fun
    (_v16_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) _v16_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v11_previousTrialBound)
    _v3_parameter) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v11_previousTrialBound) (PSigma.fst
    _v4_unit))) (fun (_v17_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) _v17_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v11_previousTrialBound)
    _v3_parameter) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) (fun (_v18_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) _v18_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)) (fun (_v19_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v19_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v11_previousTrialBound) _v3_parameter) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_succ _v1_K
    _v2_ring _v3_parameter _v11_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v11_previousTrialBound) _v3_parameter) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v11_previousTrialBound)
    (PSigma.fst _v4_unit))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst
    _v4_unit) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)) (fun (_v20_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v11_previousTrialBound) _v3_parameter) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (PSigma.fst _v4_unit) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v11_previousTrialBound)
    _v3_parameter) _v20_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v11_previousTrialBound) (PSigma.fst
    _v4_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_succ _v1_K _v2_ring (PSigma.fst _v4_unit)
    _v11_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v11_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (PSigma.fst _v4_unit) _v11_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v3_parameter (PSigma.fst _v4_unit))) (exchangeTheMiddleScalarFactorsOfTwoProducts _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v11_previousTrialBound) _v3_parameter
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v11_previousTrialBound) (PSigma.fst
    _v4_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v3_parameter (PSigma.fst _v4_unit))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v11_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v11_previousTrialBound)) (fun
    (_v21_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v11_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (PSigma.fst _v4_unit) _v11_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v3_parameter (PSigma.fst _v4_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v21_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_parameter (PSigma.fst
    _v4_unit))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v12_previousTrial))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_parameter (PSigma.fst _v4_unit))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v3_parameter (PSigma.fst _v4_unit)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (PSigma.fst _v4_unit) _v3_parameter) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring _v3_parameter
    (PSigma.fst _v4_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (PSigma.snd _v4_unit))))
    _v5_exponent)

theorem theTriplingSignedPhaseUsesOnlyAnExplicitParameterInverse (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_unit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v3_parameter)) (_v5_positiveExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_negativeExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_gapSquared : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_balance : (_v5_positiveExponent =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_negativeExponent _v7_gapSquared))) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter _v5_positiveExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (PSigma.fst _v4_unit) _v6_negativeExponent)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_parameter _v7_gapSquared)) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter _v7_gapSquared)) (fun (_v9_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v5_positiveExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst
    _v4_unit) _v6_negativeExponent)) _v9_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)) (fun
    (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v5_positiveExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    _v10_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v7_gapSquared)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    _v6_negativeExponent)) (fun (_v11_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v5_positiveExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst
    _v4_unit) _v6_negativeExponent)) _v11_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_negativeExponent _v7_gapSquared))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent)) (fun
    (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v5_positiveExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    _v12_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v5_positiveExponent) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v5_positiveExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v13_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_negativeExponent _v7_gapSquared)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_positiveExponent (fun (_v14_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v5_positiveExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v14_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_negativeExponent _v7_gapSquared)
    _v8_balance)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v7_gapSquared)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit)
    _v6_negativeExponent)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_negativeExponent _v7_gapSquared)) (fun (_v15_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_negativeExponent _v7_gapSquared))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v7_gapSquared)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add _v1_K _v2_ring _v3_parameter _v6_negativeExponent
    _v7_gapSquared))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst
    _v4_unit) _v6_negativeExponent)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v7_gapSquared)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_parameter _v7_gapSquared))) (fun (_v16_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    _v16_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v7_gapSquared) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst
    _v4_unit) _v6_negativeExponent))) (fun (_v17_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    _v17_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v7_gapSquared) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst
    _v4_unit) _v6_negativeExponent)) (fun (_v18_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v6_negativeExponent) _v18_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_parameter _v7_gapSquared)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)) (fun
    (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K _v19_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (PSigma.fst _v4_unit) _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v7_gapSquared))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter _v7_gapSquared)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v6_negativeExponent)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v4_unit) _v6_negativeExponent)) (fun
    (_v20_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter _v6_negativeExponent) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst
    _v4_unit) _v6_negativeExponent)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v7_gapSquared)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v20_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (triplingPositiveAndInversePowersCancelOverTheOriginalRing _v1_K _v2_ring _v3_parameter _v4_unit _v6_negativeExponent)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v7_gapSquared)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter _v7_gapSquared)))

theorem triplingCopyContractionEvaluatesTheExactGroupSeparationPhase (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_lastCopy :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_unit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness
    _v1_K _v2_ring _v3_parameter)) (_v6_group : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_third :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_degreeFits : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second) _v4_lastCopy)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v11_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v12_copy :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v12_copy)) _v7_first))) _v11_copy) ((fun (_v13_copy :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v13_copy)) _v8_second))) _v11_copy)) ((fun (_v14_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v15_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v16_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v16_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v16_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v16_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v16_coefficientRow)))))) _v15_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v17_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v18_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v19_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v17_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v18_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v20_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v18_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v17_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v17_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v18_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v18_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v17_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v18_basis)))))) _v15_coefficientRow _v14_copy)))))) _v11_copy)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) (fun (_v21_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v22_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v23_copy :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v23_copy)) _v7_first))) _v22_copy) ((fun (_v24_copy :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v24_copy)) _v8_second))) _v22_copy)) ((fun (_v25_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v26_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v27_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v27_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v27_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v27_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v27_coefficientRow)))))) _v26_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v28_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v29_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v30_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v28_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v29_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v31_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v29_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v28_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v28_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v29_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v29_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v28_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v29_basis)))))) _v26_coefficientRow _v25_copy)))))) _v22_copy)))) _v21_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v32_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v33_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v34_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v34_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v34_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v34_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v34_coefficientRow)))))) _v33_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v35_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v36_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v37_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v35_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v36_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v38_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v36_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v35_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v35_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v36_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v36_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v35_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v36_basis)))))) _v33_coefficientRow _v32_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v32_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)))))) (fun (_v39_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v40_copy :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v41_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v41_copy)) _v7_first))) _v40_copy) ((fun (_v42_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v42_copy)) _v8_second))) _v40_copy)) ((fun (_v43_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v44_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v45_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v45_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v45_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v45_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v45_coefficientRow)))))) _v44_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v46_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v47_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v48_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v46_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v47_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v49_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v47_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v46_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v46_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v47_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v47_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v46_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v47_basis)))))) _v44_coefficientRow _v43_copy)))))) _v40_copy)))) _v39_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v50_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v51_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v52_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v52_coefficientRow) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v52_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v52_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v52_coefficientRow)))))) _v51_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v53_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v54_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v55_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v53_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v54_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v56_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v54_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v53_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v53_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v54_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v54_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v53_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v54_basis)))))) _v51_coefficientRow _v50_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v50_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)))))) (fun (_v57_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v58_copy :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v59_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v59_copy)) _v7_first))) _v58_copy) ((fun (_v60_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v60_copy)) _v8_second))) _v58_copy)) ((fun (_v61_copy : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v62_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v63_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v63_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v63_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v63_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v63_coefficientRow)))))) _v62_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v64_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v65_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v66_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v64_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v65_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v67_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v65_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v64_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v64_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v65_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v65_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v64_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v65_basis)))))) _v62_coefficientRow _v61_copy)))))) _v58_copy)))) _v57_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v68_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v68_node)) _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v68_node)) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v69_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v70_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v70_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v70_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v70_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v70_coefficientRow)))))) _v69_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v71_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v72_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v73_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v71_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v72_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v74_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v72_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v71_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v71_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v72_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v72_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v71_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v72_basis)))))) _v69_coefficientRow _v68_node))))))) (fun (_v75_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v76_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v77_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v77_coefficientRow) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v77_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v77_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v77_coefficientRow)))))) _v76_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v78_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v79_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v80_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v78_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v79_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v81_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v79_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v78_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v78_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v79_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v79_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v78_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v79_basis)))))) _v76_coefficientRow _v75_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v75_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second))))) (fun (_v82_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v82_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v83_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v84_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v84_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v84_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v84_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v84_coefficientRow)))))) _v83_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v85_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v86_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v87_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v85_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v86_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v88_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v86_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v85_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v85_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v86_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v86_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v85_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v86_basis)))))) _v83_coefficientRow _v82_node)))))) (fun (_v89_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v90_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v91_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v91_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v91_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v91_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v91_coefficientRow)))))) _v90_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v92_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v93_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v94_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v92_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v93_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v95_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v93_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v92_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v92_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v93_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v93_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v92_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v93_basis)))))) _v90_coefficientRow _v82_node)))))) _v89_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v96_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v97_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v97_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v97_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v97_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v97_coefficientRow)))))) _v96_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v98_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v99_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v100_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v98_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v99_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v101_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v99_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v98_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v98_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v99_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v99_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v98_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v99_basis)))))) _v96_coefficientRow _v82_node)))))) (fun (_v102_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v103_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v104_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v104_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v104_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v104_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v104_coefficientRow)))))) _v103_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v105_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v106_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v107_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v105_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v106_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v108_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v106_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v105_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v105_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v106_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v106_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v105_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v106_basis)))))) _v103_coefficientRow _v82_node)))))) _v102_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group) _v8_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v109_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v110_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v110_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v110_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v110_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v110_coefficientRow)))))) _v109_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v111_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v112_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v113_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v111_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v112_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v114_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v112_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v111_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v111_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v112_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v112_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v111_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v112_basis)))))) _v109_coefficientRow _v82_node)))))) (fun (_v115_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v116_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v117_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v117_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v117_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v117_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v117_coefficientRow)))))) _v116_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v118_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v119_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v120_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v118_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v119_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v121_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v119_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v118_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v118_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v119_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v119_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v118_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v119_basis)))))) _v116_coefficientRow _v82_node)))))) _v115_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group) _v8_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v122_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v123_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v123_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v123_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v123_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v123_coefficientRow)))))) _v122_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v124_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v125_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v126_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v124_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v125_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v127_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v125_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v124_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v124_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v125_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v125_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v124_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v125_basis)))))) _v122_coefficientRow _v82_node)))))) (fun (_v128_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v129_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v130_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v130_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v130_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v130_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v130_coefficientRow)))))) _v129_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v131_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v132_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v133_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v131_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v132_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v134_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v132_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v131_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v131_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v132_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v132_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v131_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v132_basis)))))) _v129_coefficientRow _v82_node)))))) _v128_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second))) (fun (_v135_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v136_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v137_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v137_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v137_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v137_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v137_coefficientRow)))))) _v136_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v138_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v139_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v140_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v138_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v139_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v141_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v139_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v138_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v138_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v139_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v139_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v138_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v139_basis)))))) _v136_coefficientRow _v82_node)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v135_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v142_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v143_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v143_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v143_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v143_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v143_coefficientRow)))))) _v142_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v144_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v145_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v146_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v144_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v145_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v147_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v145_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v144_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v144_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v145_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v145_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v144_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v145_basis)))))) _v142_coefficientRow _v82_node)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group) _v8_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second))) (exchangeTheMiddleScalarFactorsOfTwoProducts _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group) _v8_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v148_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v149_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v149_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v149_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v149_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v149_coefficientRow)))))) _v148_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v150_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v151_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v152_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v150_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v151_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v153_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v151_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v150_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v150_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v151_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v151_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v150_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v151_basis)))))) _v148_coefficientRow _v82_node)))))) (exchangeTheMiddleScalarFactorsOfTwoProducts _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v82_node)) _v7_first)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v82_node)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v154_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v155_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v155_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v155_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v155_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v155_coefficientRow)))))) _v154_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v156_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v157_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v158_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v156_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v157_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v159_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v157_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v156_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v156_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v157_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v157_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v156_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v157_basis)))))) _v154_coefficientRow _v82_node)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v160_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v161_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v161_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v161_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v161_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v161_coefficientRow)))))) _v160_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v162_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v163_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v164_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v162_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v163_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v165_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v163_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v162_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v162_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v163_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v163_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v162_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v163_basis)))))) _v160_coefficientRow _v82_node)))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group) _v8_second))) (fun (_v166_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group) _v8_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v167_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v168_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v168_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v168_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v168_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v168_coefficientRow)))))) _v167_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v169_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v170_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v171_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v169_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v170_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v172_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v170_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v169_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v169_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v170_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v170_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v169_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v170_basis)))))) _v167_coefficientRow _v82_node)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v166_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v173_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v174_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v174_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v174_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v174_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v174_coefficientRow)))))) _v173_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v175_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v176_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v177_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v175_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v176_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v178_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v176_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v175_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v175_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v176_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v176_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v175_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v176_basis)))))) _v173_coefficientRow _v82_node)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first
    _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group
    _v6_group) _v8_second))) (fun (_v179_replaceCoordinate : _v1_K) => (@Eq _v1_K _v179_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group) _v8_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group) _v8_second)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v82_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v180_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v181_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v181_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v181_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v181_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v181_coefficientRow)))))) _v180_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v182_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v183_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v184_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v182_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v183_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v185_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v183_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v182_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v182_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v183_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v183_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v182_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v183_basis)))))) _v180_coefficientRow _v82_node)))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second)) (fun (_v186_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v187_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v188_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v188_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v188_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v188_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v188_coefficientRow)))))) _v187_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v189_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v190_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v191_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v189_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v190_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v192_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v190_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v189_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v189_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v190_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v190_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v189_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v190_basis)))))) _v187_coefficientRow _v82_node)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v186_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v193_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v194_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v194_coefficientRow) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v194_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v194_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v194_coefficientRow)))))) _v193_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v195_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v196_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v197_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v195_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v196_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v198_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v196_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v195_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v195_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v196_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v196_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v195_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v196_basis)))))) _v193_coefficientRow _v82_node)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v82_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)) (fun (_v199_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v199_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) _v7_first _v8_second)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v200_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v201_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v201_coefficientRow) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v201_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v201_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v201_coefficientRow)))))) _v200_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v202_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v203_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v204_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v202_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v203_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v205_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v203_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v202_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v202_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v203_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v203_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v202_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v203_basis)))))) _v200_coefficientRow _v82_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v206_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v207_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v207_coefficientRow) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v207_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v207_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v207_coefficientRow)))))) _v206_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v208_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v209_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v210_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v208_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v209_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v211_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v209_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v208_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v208_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v209_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v209_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v208_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v209_basis)))))) _v206_coefficientRow _v82_node))))) (fun (_v212_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v82_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v213_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v214_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v214_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v214_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v214_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v214_coefficientRow)))))) _v213_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v215_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v216_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v217_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v215_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v216_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v218_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v216_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v215_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v215_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v216_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v216_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v215_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v216_basis)))))) _v213_coefficientRow _v82_node)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) _v212_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v219_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v220_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v220_coefficientRow) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v220_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v220_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v220_coefficientRow)))))) _v219_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v221_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v222_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v223_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v221_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v222_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v224_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v222_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v221_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v221_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v222_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v222_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v221_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v222_basis)))))) _v219_coefficientRow _v82_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v82_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v225_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v226_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v226_coefficientRow) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v226_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v226_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v226_coefficientRow)))))) _v225_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v227_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v228_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v229_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v227_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v228_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v230_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v228_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v227_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v227_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v228_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v228_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v227_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v228_basis)))))) _v225_coefficientRow _v82_node))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v231_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v232_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v233_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v233_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v233_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v233_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v233_coefficientRow)))))) _v232_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v234_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v235_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v236_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v234_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v235_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v237_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v235_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v234_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v234_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v235_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v235_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v234_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v235_basis)))))) _v232_coefficientRow _v231_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v231_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v238_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v239_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v240_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v240_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v240_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v240_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v240_coefficientRow)))))) _v239_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v241_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v242_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v243_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v241_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v242_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v244_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v242_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v241_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v241_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v242_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v242_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v241_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v242_basis)))))) _v239_coefficientRow _v238_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v238_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)))))) (fun (_v245_replaceCoordinate :
    _v1_K) => (@Eq _v1_K _v245_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v246_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v247_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v248_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v248_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v248_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v248_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v248_coefficientRow)))))) _v247_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v249_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v250_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v251_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v249_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v250_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v252_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v250_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v249_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v249_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v250_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v250_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v249_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v250_basis)))))) _v247_coefficientRow _v246_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v246_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v253_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v254_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v255_coefficientRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v255_coefficientRow) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v255_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v255_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v255_coefficientRow)))))) _v254_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v256_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v257_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v258_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v256_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v257_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v259_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v257_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v256_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v256_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v257_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v257_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v256_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v257_basis)))))) _v254_coefficientRow _v253_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v253_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (fun (_v260_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v261_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v262_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v262_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v262_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v262_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v262_coefficientRow)))))) _v261_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v263_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v264_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v265_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v263_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v264_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v266_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v264_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v263_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v263_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v264_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v264_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v263_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v264_basis)))))) _v261_coefficientRow _v260_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v260_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) (fun (_v267_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v268_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v269_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v269_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v269_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v269_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v269_coefficientRow)))))) _v268_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v270_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v271_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v272_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v270_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v271_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v273_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v271_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v270_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v270_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v271_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v271_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v270_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v271_basis)))))) _v268_coefficientRow _v267_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v267_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second))))) (fun (_v274_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v275_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v276_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v277_coefficientRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisHasActualFinitePolynomialCoefficients
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v277_coefficientRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v277_coefficientRow) _v5_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v277_coefficientRow) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v277_coefficientRow)))))) _v276_coefficientRow) (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) (fun (_v278_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy))) =>
    (fun (_v279_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy))) => (xmlSumElim% ((fun (_v280_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v278_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v279_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v281_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v279_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v278_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v278_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastCopy) _v279_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v279_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy) _v278_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v279_basis)))))) _v276_coefficientRow _v275_node)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastCopy)
    _v275_node)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) _v274_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastCopy) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first
    _v8_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))
    (theDivisionFreeTriplingMomentIsTheExactConvolutionCoefficient _v1_K _v2_ring _v3_parameter _v4_lastCopy
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second) _v10_degreeFits
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third) _v5_unit)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))) (xmlSumElim% ((fun (_v282_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v9_third))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v283_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) _v283_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)) (fun (_v284_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) _v284_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (fun (_v285_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) _v285_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (fun (_v286_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) _v286_replaceCoordinate)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (fun (_v287_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) _v287_replaceCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third) _v282_leftCase))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (fun (_v288_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v288_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastCopy) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first))))
    (theTriplingSignedPhaseUsesOnlyAnExplicitParameterInverse _v1_K _v2_ring _v3_parameter _v5_unit
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group
    _v6_group) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group
    _v6_group) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))
    (matchingInterpolationDegreesGiveTheExactNaturalSquarePhase _v6_group _v7_first _v8_second _v9_third _v282_leftCase))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v289_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) _v289_replaceCoordinate))) rfl
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastCopy) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v290_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v290_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v291_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)) _v291_replaceCoordinate))) rfl
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (fun (_v292_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v292_replaceCoordinate (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_first _v8_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third) _v282_leftCase)))))) ((fun (_v293_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v9_third)) → False) : Prop)) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v294_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) _v294_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v295_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_first _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_group _v6_group) _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) _v295_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (fun (_v296_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) _v296_replaceCoordinate)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (fun (_v297_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy) _v297_replaceCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third) _v293_rightCase))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v298_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))) _v298_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_first _v7_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v8_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring (PSigma.fst _v5_unit)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_group _v6_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v6_group)
    _v9_third)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))) (fun (_v299_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v299_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v300_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))) _v300_replaceCoordinate)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)) (fun (_v301_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy)) _v301_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first _v8_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third) _v293_rightCase))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v7_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v7_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v7_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastCopy))))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_first
    _v8_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_group _v9_third)))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
