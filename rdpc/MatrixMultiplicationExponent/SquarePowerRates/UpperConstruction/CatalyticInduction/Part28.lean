import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part27

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

opaque theReversedSecondTriplingCycleHasTheExactSectorStage (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_largeSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_smallSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor) ((fun (_v6_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v6_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v7_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v8_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v9_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v10_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v9_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v9_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v11_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second)))) ((fun (_v12_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v8_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second)))))) ((fun (_v13_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v9_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v9_third))))) => (xmlSumElim%
    ((fun (_v14_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v15_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v9_third))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (PSigma.mk (fun (_v16_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v17_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v16_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v18_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v19_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v20_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v21_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v22_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v21_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v21_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v23_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v21_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second)))) ((fun (_v24_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v20_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v20_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second)))))) ((fun (_v25_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v21_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v21_third))))) => (xmlSumElim%
    ((fun (_v26_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v20_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v20_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v27_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v21_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v21_third))))))) _v16_degree _v17_firstIndex))) ((fun (_v29_laterIndex : (PSigma (fun
    (_v28_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v28_tailOrdinal) = _v16_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v29_laterIndex)) (fun (_v30_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v31_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v32_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v33_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v34_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v33_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v33_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v35_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v32_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v32_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v36_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v32_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v32_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v31_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v33_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v32_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v32_second)))))) ((fun (_v37_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v33_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v33_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v33_third))))))) _v16_degree (PSigma.snd _v29_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_degree)))) (PSigma.mk (fun (_v38_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v40_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => rfl))) (fun (_v41_parameter :
    _v1_K) => (fun (_v42_unit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v41_parameter)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor) ((fun (_v43_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v43_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v44_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v45_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v46_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v47_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v44_first) ((fun (_v48_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v49_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v48_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v48_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v50_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v48_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v48_locallyScaledCoordinate))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v48_locallyScaledCoordinate)))))
    _v45_second)) ((fun (_v51_locallyScaledCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v52_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v51_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v51_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    _v41_parameter)) ((fun (_v53_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v51_locallyScaledCoordinate)) _v5_smallSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v51_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v51_locallyScaledCoordinate))))) _v46_third)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor) _v44_first _v45_second
    _v46_third))))))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue
    _v1_K _v2_ring ((fun (_v54_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v54_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (fun (_v55_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v56_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v57_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v58_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v57_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v57_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (xmlSumElim% ((fun (_v59_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v57_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v56_second)))) ((fun (_v60_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v56_second)))))) ((fun (_v61_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v57_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v57_third))))) => (xmlSumElim%
    ((fun (_v62_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v63_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v56_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v56_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v57_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v56_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v56_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v57_third))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v64_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v65_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v64_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v66_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v67_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v68_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v69_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v70_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v69_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v69_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v71_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v69_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second)))) ((fun (_v72_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v68_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v68_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second)))))) ((fun (_v73_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v69_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v69_third))))) => (xmlSumElim%
    ((fun (_v74_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v68_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v68_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v75_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v69_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v69_third))))))) _v64_degree _v65_firstIndex))) ((fun (_v77_laterIndex : (PSigma (fun
    (_v76_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v76_tailOrdinal) = _v64_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v77_laterIndex)) (fun (_v78_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v79_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v80_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v81_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v82_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v81_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v81_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v83_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v80_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v80_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v84_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v80_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v80_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v79_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v81_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v80_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v80_second)))))) ((fun (_v85_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v81_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v81_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v81_third))))))) _v64_degree (PSigma.snd _v77_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v64_degree)))) _v41_parameter)
    (triplingCoordinateWeightsGiveTheExactPackedRestriction _v1_K _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor) (fun (_v86_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v87_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v88_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v87_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v87_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v89_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v87_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v87_locallyScaledCoordinate))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v87_locallyScaledCoordinate)))))
    (fun (_v90_locallyScaledCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v91_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v90_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v90_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    _v41_parameter)) ((fun (_v92_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v90_locallyScaledCoordinate)) _v5_smallSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v90_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v90_locallyScaledCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring ((fun (_v93_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v93_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (fun (_v94_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v95_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v96_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v97_locallyScaledCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v94_first) ((fun
    (_v98_locallyScaledCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v99_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v98_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v98_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v100_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v98_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v98_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v98_locallyScaledCoordinate))))) _v95_second)) ((fun (_v101_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v102_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v101_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v101_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v103_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v101_locallyScaledCoordinate))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v101_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v101_locallyScaledCoordinate))))) _v96_third)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor) _v94_first _v95_second
    _v96_third))))))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue
    _v1_K _v2_ring ((fun (_v104_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v104_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (fun (_v105_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v106_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v107_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v108_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v107_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v107_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (xmlSumElim% ((fun (_v109_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v107_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v106_second)))) ((fun (_v110_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v106_second)))))) ((fun (_v111_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v107_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v107_third))))) => (xmlSumElim%
    ((fun (_v112_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v113_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v106_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v106_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v107_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v106_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v106_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v107_third))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v114_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v115_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v114_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v116_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v117_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v118_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v119_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v120_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v119_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v119_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v121_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v119_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second)))) ((fun (_v122_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v118_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v118_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second)))))) ((fun (_v123_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v119_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v119_third))))) => (xmlSumElim%
    ((fun (_v124_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v118_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v118_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v125_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v119_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v119_third))))))) _v114_degree _v115_firstIndex))) ((fun (_v127_laterIndex : (PSigma (fun
    (_v126_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v126_tailOrdinal) = _v114_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v127_laterIndex)) (fun (_v128_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v129_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v130_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v131_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v132_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v131_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v131_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v133_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v130_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v130_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v134_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v130_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v130_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v129_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v131_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v130_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v130_second)))))) ((fun (_v135_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v131_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v131_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v131_third))))))) _v114_degree (PSigma.snd _v127_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v114_degree)))) _v41_parameter) (fun (_v136_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => _v136_basis) (fun
    (_v137_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => _v137_basis) (fun
    (_v138_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => _v138_basis) (fun
    (_v139_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v140_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v141_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v142_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v143_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v144_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v145_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))) (fun (_v146_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring ((fun
    (_v147_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v147_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v148_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v149_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v150_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v151_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v150_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v150_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v152_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v150_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second)))) ((fun (_v153_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v149_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v149_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second)))))) ((fun (_v154_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v150_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v150_third))))) => (xmlSumElim%
    ((fun (_v155_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v149_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v149_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v156_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v150_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v150_third))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v157_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v158_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v157_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v159_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v160_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v161_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v162_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v163_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v162_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v162_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v164_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v162_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second)))) ((fun (_v165_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v161_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v161_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second)))))) ((fun (_v166_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v162_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v162_third))))) => (xmlSumElim%
    ((fun (_v167_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v161_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v161_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v168_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v162_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v162_third))))))) _v157_degree _v158_firstIndex))) ((fun (_v170_laterIndex : (PSigma (fun
    (_v169_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v169_tailOrdinal) = _v157_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v170_laterIndex)) (fun (_v171_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v172_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v173_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v174_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v175_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v174_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v174_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v176_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v173_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v173_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v177_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v173_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v173_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v172_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v174_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v173_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v173_second)))))) ((fun (_v178_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v174_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v174_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v174_third))))))) _v157_degree (PSigma.snd _v170_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v157_degree)))) _v41_parameter) _v139_first _v140_second _v141_third)
    _v146_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v179_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v180_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (xmlSumElim% ((fun (_v181_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v182_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))) (fun (_v183_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring ((fun
    (_v184_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v184_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v185_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v186_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v187_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v188_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v187_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v187_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v189_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v187_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second)))) ((fun (_v190_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v186_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v186_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second)))))) ((fun (_v191_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v187_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v187_third))))) => (xmlSumElim%
    ((fun (_v192_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v186_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v186_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v193_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v187_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v187_third))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v194_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v195_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v194_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v196_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v197_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v198_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v199_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v200_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v199_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v199_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v201_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v199_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second)))) ((fun (_v202_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v198_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v198_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second)))))) ((fun (_v203_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v199_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v199_third))))) => (xmlSumElim%
    ((fun (_v204_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v198_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v198_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v205_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v199_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v199_third))))))) _v194_degree _v195_firstIndex))) ((fun (_v207_laterIndex : (PSigma (fun
    (_v206_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v206_tailOrdinal) = _v194_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v207_laterIndex)) (fun (_v208_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v209_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v210_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v211_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v212_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v211_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v211_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v213_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v210_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v210_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v214_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v210_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v210_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v209_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v211_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v210_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v210_second)))))) ((fun (_v215_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v211_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v211_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v211_third))))))) _v194_degree (PSigma.snd _v207_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v194_degree)))) _v41_parameter) _v139_first _v140_second _v141_third)
    _v183_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun
    (_v216_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((fun
    (_v217_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v218_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    _v217_degree)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v219_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v220_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v221_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v222_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v223_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v222_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v222_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v224_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v222_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second)))) ((fun (_v225_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v221_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v221_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second)))))) ((fun (_v226_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v222_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v222_third))))) => (xmlSumElim%
    ((fun (_v227_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v221_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v221_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v228_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v222_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v222_third))))))) _v217_degree _v218_firstIndex))) ((fun (_v230_laterIndex : (PSigma (fun
    (_v229_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v229_tailOrdinal) = _v217_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v230_laterIndex)) (fun (_v231_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v232_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v233_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v234_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v235_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v234_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v234_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v236_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v233_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v233_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v237_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v233_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v233_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v232_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v234_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v233_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v233_second)))))) ((fun (_v238_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v234_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v234_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v234_third))))))) _v217_degree (PSigma.snd _v230_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v217_degree)))) _v216_degree _v139_first _v140_second _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((fun (_v239_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((fun
    (_v240_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v241_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    _v240_degree)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v242_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v243_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v244_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v245_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v246_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v245_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v245_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v247_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v245_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second)))) ((fun (_v248_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v244_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v244_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second)))))) ((fun (_v249_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v245_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v245_third))))) => (xmlSumElim%
    ((fun (_v250_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v244_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v244_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v251_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v245_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v245_third))))))) _v240_degree _v241_firstIndex))) ((fun (_v253_laterIndex : (PSigma (fun
    (_v252_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v252_tailOrdinal) = _v240_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v253_laterIndex)) (fun (_v254_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v255_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v256_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v257_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v258_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v257_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v257_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v259_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v256_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v256_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v260_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v256_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v256_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v255_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v257_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v256_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v256_second)))))) ((fun (_v261_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v257_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v257_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v257_third))))))) _v240_degree (PSigma.snd _v253_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v240_degree)))) _v239_degree _v139_first _v140_second _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v41_parameter)) (fun (_v262_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring ((fun
    (_v263_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v263_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v264_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v265_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v266_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v267_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v266_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v266_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v268_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v266_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second)))) ((fun (_v269_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v265_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v265_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second)))))) ((fun (_v270_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v266_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v266_third))))) => (xmlSumElim%
    ((fun (_v271_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v265_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v265_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v272_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v266_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v266_third))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v273_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v274_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v273_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v275_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v276_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v277_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v278_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v279_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v278_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v278_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v280_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v278_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second)))) ((fun (_v281_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v277_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v277_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second)))))) ((fun (_v282_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v278_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v278_third))))) => (xmlSumElim%
    ((fun (_v283_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v277_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v277_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v284_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v278_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v278_third))))))) _v273_degree _v274_firstIndex))) ((fun (_v286_laterIndex : (PSigma (fun
    (_v285_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v285_tailOrdinal) = _v273_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v286_laterIndex)) (fun (_v287_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v288_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v289_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v290_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v291_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v290_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v290_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v292_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v289_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v289_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v293_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v289_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v289_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v288_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v290_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v289_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v289_second)))))) ((fun (_v294_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v290_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v290_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v290_third))))))) _v273_degree (PSigma.snd _v286_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v273_degree)))) _v41_parameter) _v139_first _v140_second _v141_third)
    _v262_replaceCoordinate)) (triplingDegreeOneEvaluationReadsTheTwoCoefficientLayers _v1_K _v2_ring (fun (_v295_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((fun
    (_v296_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v297_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    _v296_degree)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v298_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v299_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v300_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v301_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v302_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v301_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v301_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v303_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v301_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second)))) ((fun (_v304_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v300_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v300_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second)))))) ((fun (_v305_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v301_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v301_third))))) => (xmlSumElim%
    ((fun (_v306_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v300_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v300_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v307_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v301_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v301_third))))))) _v296_degree _v297_firstIndex))) ((fun (_v309_laterIndex : (PSigma (fun
    (_v308_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v308_tailOrdinal) = _v296_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v309_laterIndex)) (fun (_v310_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v311_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v312_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v313_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v314_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v313_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v313_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v315_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v312_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v312_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v316_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v312_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v312_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v311_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v313_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v312_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v312_second)))))) ((fun (_v317_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v313_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v313_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v313_third))))))) _v296_degree (PSigma.snd _v309_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v296_degree)))) _v295_degree _v139_first _v140_second _v141_third))
    _v41_parameter) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v318_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v319_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (xmlSumElim% ((fun (_v320_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v321_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))) (triplingRescalingEvaluatesTheTwoExactCoefficientLayers _v1_K _v2_ring
    _v3_firstPredecessor _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first) _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v139_first)) _v41_parameter _v42_unit (triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v322_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v323_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v324_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v325_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (xmlSumElim% ((fun (_v326_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v327_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (xmlSumElim% ((fun (_v328_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v329_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (fun (_v330_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v331_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v332_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (xmlSumElim% ((fun (_v333_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v334_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v330_replaceCoordinate (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (xmlSumElim% ((fun (_v335_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v336_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v337_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v338_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (xmlSumElim% ((fun (_v339_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v340_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))) (xmlSumElim% ((fun (_v341_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v342_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (fun (_v343_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v344_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v345_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (xmlSumElim% ((fun (_v346_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v347_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) _v343_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v348_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v349_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)))) (xmlSumElim% ((fun (_v350_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v351_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (fun (_v352_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v353_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v354_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (xmlSumElim% ((fun (_v355_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v356_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) _v352_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (xmlSumElim% ((fun (_v357_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v358_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (fun (_v359_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v360_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v361_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (xmlSumElim% ((fun (_v362_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v363_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v359_replaceCoordinate (xmlSumElim% ((fun (_v364_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v365_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))))) rfl (xmlSumElim% ((fun (_v366_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v367_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (xmlSumElim%
    ((fun (_v368_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v369_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim%
    ((fun (_v370_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v371_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))) (xmlSumElim% ((fun (_v372_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v373_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (xmlSumElim%
    ((fun (_v374_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v375_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)))) (xmlSumElim% ((fun (_v376_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v377_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (xmlSumElim% ((fun (_v378_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v379_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v380_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v381_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (xmlSumElim% ((fun (_v382_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v383_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v384_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v385_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (fun (_v386_replaceCoordinate : _v1_K) => (@Eq _v1_K _v386_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v387_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v388_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v389_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v390_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim%
    ((fun (_v391_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v392_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))) (xmlSumElim% ((fun (_v393_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v394_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v395_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v396_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (fun (_v397_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v398_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v399_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v400_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v401_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v397_replaceCoordinate (xmlSumElim% ((fun (_v402_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    _v41_parameter)) ((fun (_v403_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))))) rfl
    (xmlSumElim% ((fun (_v404_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v405_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (xmlSumElim%
    ((fun (_v406_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v407_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K ((fun
    (_v408_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v408_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v409_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v410_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v411_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v412_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v409_first) ((fun (_v413_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v414_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v413_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v413_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v415_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v413_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v413_locallyScaledCoordinate))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v413_locallyScaledCoordinate)))))
    _v410_second)) ((fun (_v416_locallyScaledCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v417_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v416_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v416_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    _v41_parameter)) ((fun (_v418_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v416_locallyScaledCoordinate)) _v5_smallSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v416_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v416_locallyScaledCoordinate))))) _v411_third))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedSecondCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor) _v409_first _v410_second _v411_third))))))))) _v139_first _v140_second
    _v141_third) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (fun (_v419_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v420_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v421_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v422_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v423_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v424_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v425_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v426_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v427_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third))))) _v419_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor) _v139_first _v140_second
    _v141_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third)) (fun
    (_v428_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v428_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third))))))))))))))

opaque theReversedThirdTriplingCycleHasTheExactSectorStage (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_largeSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_smallSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor) ((fun (_v6_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v6_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v7_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v8_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v9_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v10_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v11_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v9_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first)))) ((fun (_v12_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v7_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first)))))) ((fun (_v13_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v8_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v8_second))))) => (xmlSumElim%
    ((fun (_v14_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v15_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v9_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v7_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v8_second))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (PSigma.mk (fun (_v16_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v17_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v16_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v18_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v19_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v20_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v21_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v22_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v20_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v20_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v23_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v21_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first)))) ((fun (_v24_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v19_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v19_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first)))))) ((fun (_v25_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v20_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v20_second))))) => (xmlSumElim%
    ((fun (_v26_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v19_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v19_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v27_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v21_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v19_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v20_second))))))) _v16_degree _v17_firstIndex))) ((fun (_v29_laterIndex : (PSigma (fun
    (_v28_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v28_tailOrdinal) = _v16_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v29_laterIndex)) (fun (_v30_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v31_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v32_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v33_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v34_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v32_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v32_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v35_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v31_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v31_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v36_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v31_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v31_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v33_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v32_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v31_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v31_first)))))) ((fun (_v37_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v32_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v32_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v32_second))))))) _v16_degree (PSigma.snd _v29_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_degree)))) (PSigma.mk (fun (_v38_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v40_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => rfl))) (fun (_v41_parameter :
    _v1_K) => (fun (_v42_unit : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v41_parameter)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor) ((fun (_v43_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v43_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v44_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v45_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v46_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v47_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v48_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v47_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v47_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v49_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v47_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v47_locallyScaledCoordinate))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v47_locallyScaledCoordinate)))))
    _v44_first) ((fun (_v50_locallyScaledCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v51_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v50_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v50_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    _v41_parameter)) ((fun (_v52_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v50_locallyScaledCoordinate)) _v5_smallSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v50_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v50_locallyScaledCoordinate))))) _v45_second)) ((fun (_v53_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v46_third))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor) _v44_first _v45_second _v46_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring ((fun
    (_v54_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v54_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v55_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v56_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v57_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v58_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v59_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v57_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v56_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first)))) ((fun (_v60_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v55_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v55_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first)))))) ((fun (_v61_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v56_second))))) => (xmlSumElim%
    ((fun (_v62_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v55_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v55_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v63_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v57_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v56_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v55_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v56_second))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v64_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v65_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v64_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v66_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v67_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v68_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v69_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v70_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v68_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v68_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v71_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v69_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first)))) ((fun (_v72_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v67_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v67_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first)))))) ((fun (_v73_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v68_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v68_second))))) => (xmlSumElim%
    ((fun (_v74_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v67_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v67_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v75_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v69_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v67_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v68_second))))))) _v64_degree _v65_firstIndex))) ((fun (_v77_laterIndex : (PSigma (fun
    (_v76_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v76_tailOrdinal) = _v64_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v77_laterIndex)) (fun (_v78_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v79_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v80_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v81_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v82_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v80_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v80_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v83_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v79_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v79_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v84_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v79_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v79_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v81_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v80_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v79_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v79_first)))))) ((fun (_v85_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v80_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v80_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v80_second))))))) _v64_degree (PSigma.snd _v77_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v64_degree)))) _v41_parameter)
    (triplingCoordinateWeightsGiveTheExactPackedRestriction _v1_K _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor) (fun (_v86_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v87_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v86_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v86_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v88_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v86_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v86_locallyScaledCoordinate))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v86_locallyScaledCoordinate)))))
    (fun (_v89_locallyScaledCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v90_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v89_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v89_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    _v41_parameter)) ((fun (_v91_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v89_locallyScaledCoordinate)) _v5_smallSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v89_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v89_locallyScaledCoordinate))))) (fun (_v92_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring ((fun (_v93_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v93_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (fun (_v94_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v95_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v96_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v97_locallyScaledCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v98_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v97_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v97_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v99_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v97_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v97_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v97_locallyScaledCoordinate))))) _v94_first) ((fun (_v100_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v101_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v100_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v100_locallyScaledCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v102_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v100_locallyScaledCoordinate))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v100_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v100_locallyScaledCoordinate))))) _v95_second)) ((fun (_v103_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v96_third))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor) _v94_first _v95_second _v96_third)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring ((fun
    (_v104_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v104_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v105_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v106_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v107_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v108_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v109_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v107_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v106_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first)))) ((fun (_v110_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v105_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v105_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first)))))) ((fun (_v111_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v106_second))))) => (xmlSumElim%
    ((fun (_v112_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v105_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v105_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v113_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v107_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v106_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v105_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v106_second))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v114_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v115_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v114_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v116_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v117_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v118_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v119_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v120_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v118_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v118_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v121_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v119_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first)))) ((fun (_v122_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v117_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v117_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first)))))) ((fun (_v123_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v118_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v118_second))))) => (xmlSumElim%
    ((fun (_v124_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v117_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v117_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v125_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v119_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v117_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v118_second))))))) _v114_degree _v115_firstIndex))) ((fun (_v127_laterIndex : (PSigma (fun
    (_v126_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v126_tailOrdinal) = _v114_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v127_laterIndex)) (fun (_v128_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v129_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v130_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v131_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v132_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v130_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v130_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v133_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v129_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v129_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v134_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v129_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v129_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v131_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v130_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v129_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v129_first)))))) ((fun (_v135_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v130_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v130_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v130_second))))))) _v114_degree (PSigma.snd _v127_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v114_degree)))) _v41_parameter) (fun (_v136_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => _v136_basis) (fun (_v137_basis
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => _v137_basis) (fun (_v138_basis
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => _v138_basis) (fun (_v139_first
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v140_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v141_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v142_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v143_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v144_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v145_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))) (fun (_v146_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring ((fun
    (_v147_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v147_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v148_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v149_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v150_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v151_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v149_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v149_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v152_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v150_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first)))) ((fun (_v153_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v148_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v148_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first)))))) ((fun (_v154_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v149_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v149_second))))) => (xmlSumElim%
    ((fun (_v155_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v148_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v148_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v156_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v150_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v148_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v149_second))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v157_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v158_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v157_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v159_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v160_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v161_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v162_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v163_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v161_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v161_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v164_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v162_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first)))) ((fun (_v165_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v160_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v160_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first)))))) ((fun (_v166_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v161_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v161_second))))) => (xmlSumElim%
    ((fun (_v167_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v160_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v160_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v168_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v162_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v160_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v161_second))))))) _v157_degree _v158_firstIndex))) ((fun (_v170_laterIndex : (PSigma (fun
    (_v169_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v169_tailOrdinal) = _v157_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v170_laterIndex)) (fun (_v171_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v172_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v173_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v174_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v175_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v173_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v173_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v176_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v172_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v172_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v177_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v172_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v172_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v174_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v173_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v172_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v172_first)))))) ((fun (_v178_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v173_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v173_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v173_second))))))) _v157_degree (PSigma.snd _v170_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v157_degree)))) _v41_parameter) _v139_first _v140_second _v141_third)
    _v146_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v179_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v180_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v181_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v182_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))) (fun (_v183_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring ((fun
    (_v184_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v184_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v185_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v186_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v187_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v188_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v186_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v186_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v189_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v187_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first)))) ((fun (_v190_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v185_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v185_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first)))))) ((fun (_v191_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v186_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v186_second))))) => (xmlSumElim%
    ((fun (_v192_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v185_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v185_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v193_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v187_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v185_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v186_second))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v194_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v195_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v194_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v196_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v197_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v198_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v199_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v200_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v198_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v198_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v201_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v199_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first)))) ((fun (_v202_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v197_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v197_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first)))))) ((fun (_v203_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v198_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v198_second))))) => (xmlSumElim%
    ((fun (_v204_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v197_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v197_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v205_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v199_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v197_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v198_second))))))) _v194_degree _v195_firstIndex))) ((fun (_v207_laterIndex : (PSigma (fun
    (_v206_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v206_tailOrdinal) = _v194_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v207_laterIndex)) (fun (_v208_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v209_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v210_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v211_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v212_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v210_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v210_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v213_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v209_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v209_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v214_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v209_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v209_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v211_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v210_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v209_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v209_first)))))) ((fun (_v215_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v210_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v210_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v210_second))))))) _v194_degree (PSigma.snd _v207_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v194_degree)))) _v41_parameter) _v139_first _v140_second _v141_third)
    _v183_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun
    (_v216_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((fun
    (_v217_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v218_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    _v217_degree)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v219_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v220_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v221_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v222_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v223_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v221_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v221_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v224_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v222_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first)))) ((fun (_v225_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v220_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v220_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first)))))) ((fun (_v226_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v221_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v221_second))))) => (xmlSumElim%
    ((fun (_v227_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v220_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v220_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v228_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v222_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v220_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v221_second))))))) _v217_degree _v218_firstIndex))) ((fun (_v230_laterIndex : (PSigma (fun
    (_v229_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v229_tailOrdinal) = _v217_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v230_laterIndex)) (fun (_v231_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v232_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v233_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v234_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v235_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v233_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v233_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v236_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v232_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v232_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v237_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v232_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v232_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v234_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v233_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v232_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v232_first)))))) ((fun (_v238_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v233_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v233_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v233_second))))))) _v217_degree (PSigma.snd _v230_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v217_degree)))) _v216_degree _v139_first _v140_second _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((fun (_v239_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((fun
    (_v240_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v241_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    _v240_degree)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v242_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v243_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v244_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v245_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v246_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v244_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v244_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v247_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v245_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first)))) ((fun (_v248_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v243_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v243_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first)))))) ((fun (_v249_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v244_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v244_second))))) => (xmlSumElim%
    ((fun (_v250_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v243_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v243_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v251_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v245_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v243_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v244_second))))))) _v240_degree _v241_firstIndex))) ((fun (_v253_laterIndex : (PSigma (fun
    (_v252_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v252_tailOrdinal) = _v240_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v253_laterIndex)) (fun (_v254_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v255_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v256_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v257_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v258_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v256_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v256_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v259_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v255_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v255_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v260_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v255_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v255_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v257_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v256_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v255_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v255_first)))))) ((fun (_v261_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v256_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v256_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v256_second))))))) _v240_degree (PSigma.snd _v253_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v240_degree)))) _v239_degree _v139_first _v140_second _v141_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v41_parameter)) (fun (_v262_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring ((fun
    (_v263_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v263_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v264_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v265_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v266_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v267_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v265_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v265_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v268_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v266_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first)))) ((fun (_v269_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v264_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v264_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first)))))) ((fun (_v270_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v265_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v265_second))))) => (xmlSumElim%
    ((fun (_v271_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v264_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v264_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v272_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v266_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v264_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v265_second))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v273_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v274_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v273_degree)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v275_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v276_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v277_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v278_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v279_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v277_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v277_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v280_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v278_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first)))) ((fun (_v281_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v276_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v276_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first)))))) ((fun (_v282_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v277_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v277_second))))) => (xmlSumElim%
    ((fun (_v283_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v276_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v276_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v284_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v278_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v276_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v277_second))))))) _v273_degree _v274_firstIndex))) ((fun (_v286_laterIndex : (PSigma (fun
    (_v285_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v285_tailOrdinal) = _v273_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v286_laterIndex)) (fun (_v287_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v288_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v289_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v290_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v291_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v289_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v289_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v292_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v288_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v288_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v293_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v288_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v288_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v290_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v289_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v288_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v288_first)))))) ((fun (_v294_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v289_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v289_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v289_second))))))) _v273_degree (PSigma.snd _v286_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v273_degree)))) _v41_parameter) _v139_first _v140_second _v141_third)
    _v262_replaceCoordinate)) (triplingDegreeOneEvaluationReadsTheTwoCoefficientLayers _v1_K _v2_ring (fun (_v295_degree :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((fun
    (_v296_degree : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v297_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    _v296_degree)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v298_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v299_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v300_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v301_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v302_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v300_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v300_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v303_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v301_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first)))) ((fun (_v304_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v299_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v299_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first)))))) ((fun (_v305_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v300_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v300_second))))) => (xmlSumElim%
    ((fun (_v306_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v299_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v299_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v307_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v301_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v299_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v300_second))))))) _v296_degree _v297_firstIndex))) ((fun (_v309_laterIndex : (PSigma (fun
    (_v308_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v308_tailOrdinal) = _v296_degree)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v309_laterIndex)) (fun (_v310_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor))))) (fun (_v311_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v312_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v313_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v314_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v312_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v312_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (xmlSumElim% ((fun (_v315_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v311_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v311_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v316_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v311_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v311_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v313_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v312_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v311_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v311_first)))))) ((fun (_v317_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v312_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v312_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v312_second))))))) _v296_degree (PSigma.snd _v309_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v296_degree)))) _v295_degree _v139_first _v140_second _v141_third))
    _v41_parameter) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v318_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v319_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v320_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v321_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))) (triplingRescalingEvaluatesTheTwoExactCoefficientLayers _v1_K _v2_ring
    _v3_firstPredecessor _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third) _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) _v141_third)) _v41_parameter _v42_unit (triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (xmlSumElim% ((fun (_v322_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v323_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v324_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v325_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (xmlSumElim% ((fun (_v326_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v327_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v328_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v329_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) (fun (_v330_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v331_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v332_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v333_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v334_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v330_replaceCoordinate (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v335_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v336_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v337_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v338_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v339_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v340_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v341_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v342_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (fun (_v343_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v344_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v345_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v346_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v347_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) _v343_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v348_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v349_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))) (xmlSumElim% ((fun (_v350_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v351_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) (fun (_v352_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v353_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v354_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v355_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v356_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) _v352_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (xmlSumElim% ((fun (_v357_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v358_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (fun (_v359_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (xmlSumElim% ((fun (_v360_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v361_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (xmlSumElim% ((fun (_v362_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v363_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v359_replaceCoordinate (xmlSumElim% ((fun (_v364_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v365_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))))) rfl (xmlSumElim% ((fun (_v366_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v367_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (xmlSumElim%
    ((fun (_v368_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v369_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim%
    ((fun (_v370_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v371_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v372_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v373_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (xmlSumElim%
    ((fun (_v374_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v375_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))) (xmlSumElim% ((fun (_v376_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v377_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v378_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v379_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v380_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v381_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (xmlSumElim% ((fun (_v382_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v383_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v384_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v385_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun
    (_v386_replaceCoordinate : _v1_K) => (@Eq _v1_K _v386_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v387_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v388_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v389_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v390_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v391_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v392_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v393_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v394_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v395_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v396_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v397_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v398_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K ((fun
    (_v399_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v399_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) (fun (_v400_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v401_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (fun (_v402_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v403_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v404_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v403_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v403_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v405_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v403_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v403_locallyScaledCoordinate))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v403_locallyScaledCoordinate)))))
    _v400_first) ((fun (_v406_locallyScaledCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v407_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v406_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v406_locallyScaledCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    _v41_parameter)) ((fun (_v408_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v406_locallyScaledCoordinate)) _v5_smallSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v406_locallyScaledCoordinate)))))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v406_locallyScaledCoordinate))))) _v401_second)) ((fun (_v409_locallyScaledCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) _v402_third))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_largeSecondPredecessor _v3_firstPredecessor) _v400_first _v401_second _v402_third))))))))) _v139_first _v140_second
    _v141_third) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (fun (_v410_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v411_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)))) =>
    (PSigma.fst _v42_unit))) ((fun (_v412_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v413_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v414_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (xmlSumElim% ((fun (_v415_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => (PSigma.fst _v42_unit))) ((fun (_v416_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first)))) (xmlSumElim% ((fun (_v417_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_smallSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_smallSecondLength) _v5_smallSecondLength)))) => _v41_parameter)) ((fun (_v418_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))
    _v5_smallSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_smallSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_smallSecondLength) _v5_smallSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    _v410_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor) _v139_first _v140_second _v141_third) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second)) (fun
    (_v419_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v139_first))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v419_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v139_first)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v140_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor
    _v3_firstPredecessor)) _v141_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v141_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_largeSecondPredecessor _v3_firstPredecessor)) _v140_second))))))))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
