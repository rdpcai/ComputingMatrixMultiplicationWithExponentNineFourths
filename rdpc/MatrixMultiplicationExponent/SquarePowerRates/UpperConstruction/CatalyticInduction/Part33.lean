import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part32

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

opaque theExactSelectedWordCoordinatesFeedTheChargedTriplingStage (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_firstPayloadSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_secondPayloadSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_thirdPayloadSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_selectedWords : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (_v15_selectedWordsInjective : (∀ (_v12_firstCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))), (∀ (_v13_secondCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))), (∀ (_v14_sameCode : ((_v11_selectedWords _v12_firstCode) = (_v11_selectedWords
    _v13_secondCode))), (_v12_firstCode = _v13_secondCode))))) (_v16_firstAxisWords :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v6_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize))) (_v17_secondAxisWords
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v6_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) (_v18_thirdAxisWords : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v6_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))))
    (_v21_secondAxisHasSelectedLabels : (∀ (_v19_outputCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize)))), (∀
    (_v20_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)),
    ((theTriplingSectorHasAnExactNaturalLabel _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (_v17_secondAxisWords _v19_outputCoordinate _v20_wordPosition))
    (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (_v17_secondAxisWords _v19_outputCoordinate _v20_wordPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (_v11_selectedWords (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v19_outputCoordinate)))) _v20_wordPosition))))))
    (_v24_thirdAxisHasSelectedLabels : (∀ (_v22_outputCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize)))), (∀
    (_v23_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)),
    ((theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)) (_v18_thirdAxisWords _v22_outputCoordinate
    _v23_wordPosition)) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (_v18_thirdAxisWords _v22_outputCoordinate _v23_wordPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (_v11_selectedWords (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v22_outputCoordinate)))) _v23_wordPosition)))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength)) (theExactChargedSeparationConstantTensor _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize
    _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords) (fun (_v25_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v25_first)))) (fun
    (_v26_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v26_second)))) (fun
    (_v27_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v27_second))))))
    (fun (_v28_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v28_third)))) (fun
    (_v29_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v29_third)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))) :=
  (theChargedTriplingSeparationHasTheActualPolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength) (theActualChargedWordLayoutTensor _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor
    _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength) (theActualChargedWordLayoutTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor
    _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords)
    (fun (_v30_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize))) =>
    (theTriplingWordAddressesItsExactFirstAxis _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength (_v16_firstAxisWords _v30_coordinate)))
    (fun (_v31_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (theTriplingWordAddressesItsExactSecondAxis _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength (_v17_secondAxisWords _v31_coordinate))) (fun (_v32_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (theTriplingWordAddressesItsExactThirdAxis _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength (_v18_thirdAxisWords _v32_coordinate))) (fun (_v33_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun (_v34_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize
    _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun
    (_v35_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => rfl)))) (fun (_v36_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v36_first)))) (fun (_v37_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v37_second)))) (fun
    (_v38_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v38_second))))))
    (fun (_v39_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v39_third)))) (fun
    (_v40_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v40_third))))))
    (fun (_v41_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun (_v42_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize
    _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun
    (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v41_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v42_second))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v41_first)))
    _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v42_second)))))
    _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v41_first)))
    _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v41_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v42_second))))) _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v42_second)))))))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v44_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v44_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v44_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v45_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v46_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v45_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v45_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v45_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v45_previousTrialBound) _v46_previousTrial)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))) (fun (_v47_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun (_v48_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize
    _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun
    (_v49_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first))))) _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first))))) _v7_wordCountPredecessor
    (theActualTriplingPhaseGapFitsItsFiniteLabelRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first)))
    _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second))) _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first))) _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first)))))
    (theActualTriplingPhaseGapFitsItsFiniteLabelRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first)))
    _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second))) _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first))) _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v47_first)))))))))
    (fun (_v50_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun (_v51_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize
    _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun
    (_v52_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun (_v53_differentGroups :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v51_second))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v52_third)))) →
    False) : Prop)) => (differentActualSelectedTriplingWordsHaveZeroCrossCoefficient _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength (_v16_firstAxisWords _v50_first) (_v17_secondAxisWords
    _v51_second) (_v18_thirdAxisWords _v52_third) (_v11_selectedWords (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v51_second)))
    (_v11_selectedWords (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v52_third))) (_v21_secondAxisHasSelectedLabels _v51_second)
    (_v24_thirdAxisHasSelectedLabels _v52_third) (fun (_v54_sameWord : ((_v11_selectedWords (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v51_second))) =
    (_v11_selectedWords (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v52_third))))) => (_v53_differentGroups (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v51_second)) (fun (_v55_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v51_second))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v55_replaceCoordinate))) rfl (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v52_third))
    (_v15_selectedWordsInjective (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v51_second)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v52_third))
    _v54_sameWord))))))))))

opaque theActualCountedTriplingWordsInstallAndSeparateTheGroupedPayloads (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v9_exactWordCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_sectorCounts) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v10_firstPayloadSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_secondPayloadSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_thirdPayloadSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v16_readFirstGroupedPayload : (∀ (_v13_payload : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_firstPayloadSize)),
    (∀ (_v14_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀ (_v15_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v14_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor)))))) (_v20_readSecondGroupedPayload : (∀ (_v17_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_secondPayloadSize)), (∀ (_v18_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀ (_v19_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v18_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength
    _v18_sector)))))) (_v24_readThirdGroupedPayload : (∀ (_v21_payload : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v12_thirdPayloadSize)), (∀ (_v22_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀
    (_v23_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v22_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v22_sector))))))
    (_v25_actualLongWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength))
    _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength)) (theExactChargedSeparationConstantTensor _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v10_firstPayloadSize _v11_secondPayloadSize
    _v12_thirdPayloadSize (theActualSelectedWordsInstallTheGroupedFirstCoordinates _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount
    _v10_firstPayloadSize _v16_readFirstGroupedPayload _v25_actualLongWidth)
    (theActualSelectedWordsInstallTheGroupedSecondCoordinates _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount _v11_secondPayloadSize
    _v20_readSecondGroupedPayload _v25_actualLongWidth) (theActualSelectedWordsInstallTheGroupedThirdCoordinates _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount _v12_thirdPayloadSize _v24_readThirdGroupedPayload _v25_actualLongWidth)) (fun (_v26_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_firstPayloadSize))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_firstPayloadSize)) _v26_first)))) (fun
    (_v27_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v11_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v11_secondPayloadSize))) _v27_second))))
    (fun (_v28_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v11_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v11_secondPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v11_secondPayloadSize))) _v28_second))))))
    (fun (_v29_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v12_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v12_thirdPayloadSize))) _v29_third)))) (fun
    (_v30_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v12_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v12_thirdPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v12_thirdPayloadSize))) _v30_third)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))) :=
  (theExactSelectedWordCoordinatesFeedTheChargedTriplingStage _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v10_firstPayloadSize _v11_secondPayloadSize
    _v12_thirdPayloadSize (PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_exactWordCount)) (PSigma.snd (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount)))
    (theActualSelectedWordsInstallTheGroupedFirstCoordinates _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount _v10_firstPayloadSize
    _v16_readFirstGroupedPayload _v25_actualLongWidth) (theActualSelectedWordsInstallTheGroupedSecondCoordinates _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount _v11_secondPayloadSize _v20_readSecondGroupedPayload _v25_actualLongWidth)
    (theActualSelectedWordsInstallTheGroupedThirdCoordinates _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount _v12_thirdPayloadSize
    _v24_readThirdGroupedPayload _v25_actualLongWidth) (theGroupedSecondCoordinatesCarryTheirExactSelectedWordLabels _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_exactWordCount _v11_secondPayloadSize _v20_readSecondGroupedPayload _v25_actualLongWidth)
    (theGroupedThirdCoordinatesCarryTheirExactSelectedWordLabels _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount _v12_thirdPayloadSize
    _v24_readThirdGroupedPayload _v25_actualLongWidth))

opaque theActualCountedTriplingStageReadsTheThreeRealGroupedConvolutionBlocks (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_actualWordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v9_exactWordCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_actualWordLength _v8_sectorCounts) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (_v10_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength))
    _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_actualWordLength)) (theExactChargedSeparationConstantTensor _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_actualWordLength _v7_wordCountPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts))
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)) (theActualSelectedWordsInstallTheGroupedFirstCoordinates _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength _v6_actualWordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_exactWordCount (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts))) (fun (_v11_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts))))) => (fun (_v12_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v13_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v12_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength
    _v8_sectorCounts (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))) _v11_payload)) _v12_sector _v13_rank)))) _v10_longWidth)
    (theActualSelectedWordsInstallTheGroupedSecondCoordinates _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_actualWordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)) (fun (_v14_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))) => (fun
    (_v15_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v16_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v15_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength
    _v8_sectorCounts _v14_payload _v15_sector _v16_rank)))) _v10_longWidth)
    (theActualSelectedWordsInstallTheGroupedThirdCoordinates _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_actualWordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)) (fun (_v17_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))) => (fun
    (_v18_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v19_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v18_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength
    _v8_sectorCounts _v17_payload _v18_sector _v19_rank)))) _v10_longWidth)) (fun (_v20_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))))
    _v20_first)))) (fun (_v21_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts))))) _v21_second)))) (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualGroupedShortConvolutionTensor
    _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts))))) _v22_second)))))) (fun (_v23_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor
    _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor
    _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts))))) _v23_third)))) (fun (_v24_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor
    _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts))))) _v24_third)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))) :=
  (theActualCountedTriplingWordsInstallAndSeparateTheGroupedPayloads _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_actualWordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)) (fun
    (_v25_payload : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts))))) => (fun (_v26_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v27_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v26_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirFirstPayload _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength
    _v8_sectorCounts (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))) _v25_payload)) _v26_sector _v27_rank)))) (fun (_v28_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))) => (fun
    (_v29_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v30_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v29_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirSecondPayload _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength
    _v8_sectorCounts _v28_payload _v29_sector _v30_rank)))) (fun (_v31_payload : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondLength _v8_sectorCounts)))) => (fun (_v32_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun (_v33_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v32_sector))) =>
    (theActualGroupedConvolutionBlocksSupplyTheirThirdPayload _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength
    _v8_sectorCounts _v31_payload _v32_sector _v33_rank)))) _v10_longWidth)

opaque theActualFirstCycleSpendsItsChargedCopiesAndReturnsTheGroupedKernel (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v9_exactWordCount : ((countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_sectorCounts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v10_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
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
    _v7_wordCountPredecessor) _v13_second _v14_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))) :=
  (installSeparatedKernel _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondPredecessor _v6_wordLength
    _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount _v10_longWidth _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (theActualCountedTriplingStageReadsTheThreeRealGroupedConvolutionBlocks _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v6_wordLength
    _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount _v10_longWidth))

opaque theActualSixChargedTriplingCyclesRunInTheSamePolynomialStage (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v9_exactWordCount : ((countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_sectorCounts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v10_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (theLiveChargeWideInputAcrossAllSixCycles _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondPredecessor _v6_wordLength _v7_wordCountPredecessor) (theLiveRecoveredOutputAcrossAllSixCycles _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondPredecessor _v7_wordCountPredecessor _v8_sectorCounts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor _v7_wordCountPredecessor)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))))) :=
  (composeSeparatedCycles _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondPredecessor _v6_wordLength
    _v7_wordCountPredecessor _v8_sectorCounts _v9_exactWordCount _v10_longWidth _v7_wordCountPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (theActualFirstCycleSpendsItsChargedCopiesAndReturnsTheGroupedKernel _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondPredecessor _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_exactWordCount _v10_longWidth))

opaque theActualSecondStageChargesEverySelectedSectorCycleExactlyOnce (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))))) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))))) _v6_copies)) (theLiveChargeWideInputAcrossAllSixCycles _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondPredecessor _v6_copies _v7_wordCountPredecessor)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))))) (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))) (packedCopies _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies) (packedCopies _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies)))
    (theActualPackedCopiesTransposeTheirRepeatedFactorProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (theActualPackedCopiesTransposeTheirRepeatedFactorProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (theActualPackedCopiesTransposeTheirRepeatedFactorProductForward _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies)
    (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies)
    (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies))
    (theActualPackedCopiesTransposeTheirRepeatedFactorProductForward _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor)))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies))
    (theActualPackedCopiesTransposeTheirRepeatedFactorProductForward _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies)))) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))
    (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_copies)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies))) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))) (theActualChargedBlocksTransposeTheirFourPackedFactors _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies) (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_copies)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_copies))))))))

opaque theLiveSectorCopyCycle1KeepsItsExactRotatedCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength) (fun (_v6_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))) => _v6_coordinate) (fun (_v7_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))) => _v7_coordinate) (fun (_v8_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))) => _v8_coordinate) (fun (_v9_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))) => (fun (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))) => (fun (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))) => rfl))))

opaque theLiveSectorCopyCycle2KeepsItsExactRotatedCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring ((fun
    (_v6_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v6_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (fun (_v7_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (fun (_v8_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (fun (_v9_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (xmlSumElim% ((fun
    (_v10_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v11_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v9_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)))) ((fun (_v12_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)))))) ((fun (_v13_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first))))) => (xmlSumElim%
    ((fun (_v14_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v15_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v9_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring ((fun (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) (fun (_v17_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (xmlSumElim% ((fun (_v20_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v21_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second)))) ((fun (_v22_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v18_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second)))))) ((fun (_v23_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))))) => (xmlSumElim%
    ((fun (_v24_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v25_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) (fun (_v26_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))))) => _v26_coordinate) (fun (_v27_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))))) => _v27_coordinate) (fun (_v28_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))))) => _v28_coordinate) (fun (_v29_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))))) => (fun (_v30_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))))) => (fun (_v31_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))))) => rfl))))

opaque theLiveSectorCopyCycle3KeepsItsExactRotatedCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring ((fun
    (_v6_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v6_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (fun (_v7_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (fun (_v8_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (fun (_v9_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (xmlSumElim% ((fun
    (_v10_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v9_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v9_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v11_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)))) ((fun (_v12_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)))))) ((fun (_v13_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v9_third)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v9_third))))) => (xmlSumElim% ((fun
    (_v14_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v15_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v9_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring ((fun (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) (fun (_v17_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (xmlSumElim% ((fun (_v20_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v21_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)))) ((fun (_v22_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)))))) ((fun (_v23_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v19_third)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v19_third))))) => (xmlSumElim%
    ((fun (_v24_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v25_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) (fun (_v26_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))))) => _v26_coordinate) (fun (_v27_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))))) => _v27_coordinate) (fun (_v28_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))))) => _v28_coordinate) (fun (_v29_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))))) => (fun (_v30_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))))) => (fun (_v31_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))))) => rfl))))

opaque theLiveSectorCopyCycle4KeepsItsExactRotatedCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring ((fun
    (_v6_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v6_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v7_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v8_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v9_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v10_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v11_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)))) ((fun (_v12_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v9_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v9_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)))))) ((fun (_v13_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v7_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v7_first))))) => (xmlSumElim% ((fun
    (_v14_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v15_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v9_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v9_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring ((fun (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring
    _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v17_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v20_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v21_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v19_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v19_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third)))) ((fun (_v22_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v19_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v19_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third)))))) ((fun (_v23_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v17_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v17_first))))) => (xmlSumElim%
    ((fun (_v24_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v19_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v19_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v25_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (fun (_v26_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => _v26_coordinate) (fun (_v27_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => _v27_coordinate) (fun (_v28_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun (_v29_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v29_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v30_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v31_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v32_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v33_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v30_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v30_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v34_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v32_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v32_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v31_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v32_third)))) ((fun (_v35_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v32_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v32_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v32_third)))))) ((fun (_v36_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v30_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v30_first))))) => (xmlSumElim%
    ((fun (_v37_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v32_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v32_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v38_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v32_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v32_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v31_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v32_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v32_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_first)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v39_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v28_coordinate)))
    (fun (_v40_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))) => (fun (_v41_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))) => (fun (_v42_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third) (fun (_v43_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((xmlSumElim% ((fun (_v44_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v40_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v40_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v45_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)))) ((fun (_v46_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)))))) ((fun (_v47_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v40_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v40_first))))) => (xmlSumElim% ((fun (_v48_leftCase :
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v49_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first)))) = (xmlSumElim% ((fun (_v50_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v40_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v40_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v51_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first)) _v43_rewriteNatural))) ((fun (_v52_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    _v43_rewriteNatural)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) _v43_rewriteNatural))))) ((fun (_v53_rightCase :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v40_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v40_first))))) => (xmlSumElim% ((fun (_v54_leftCase :
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v55_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    _v43_rewriteNatural)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first)) _v43_rewriteNatural))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) _v43_rewriteNatural))))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v57_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v58_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v59_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v60_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v57_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v57_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v61_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)))) ((fun (_v62_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v59_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v59_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)))))) ((fun (_v63_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v57_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v57_first))))) => (xmlSumElim%
    ((fun (_v64_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v59_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v59_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v65_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)))))))))))) ((fun (_v66_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun (_v67_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v67_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v68_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v69_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v70_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v71_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v68_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v68_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v72_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)))) ((fun (_v73_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v70_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v70_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)))))) ((fun (_v74_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v68_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v68_first))))) => (xmlSumElim%
    ((fun (_v75_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v70_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v70_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v76_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v77_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v77_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v66_coordinate)))
    _v42_third)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v78_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v78_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v79_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v80_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v81_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v82_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v79_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v79_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v83_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)))) ((fun (_v84_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v81_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v81_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)))))) ((fun (_v85_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v79_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v79_first))))) => (xmlSumElim%
    ((fun (_v86_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v81_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v81_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v87_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)))))))))))) ((fun (_v88_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun (_v89_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v89_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v90_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v91_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v92_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v93_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v90_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v90_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v94_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)))) ((fun (_v95_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v92_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v92_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)))))) ((fun (_v96_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v90_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v90_first))))) => (xmlSumElim%
    ((fun (_v97_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v92_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v92_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v98_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v99_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v99_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v88_coordinate)))
    _v42_third)) (fun (_v100_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v100_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun (_v101_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v101_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v102_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v103_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v104_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v105_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v102_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v102_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v106_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)))) ((fun (_v107_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v104_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v104_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)))))) ((fun (_v108_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v102_first))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v102_first))))) => (xmlSumElim%
    ((fun (_v109_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v104_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v104_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v110_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)))))))))))) ((fun (_v111_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun (_v112_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v113_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v114_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v115_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v116_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v113_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v113_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v117_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)))) ((fun (_v118_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v115_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v115_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)))))) ((fun (_v119_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v113_first))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v113_first))))) => (xmlSumElim%
    ((fun (_v120_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v115_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v115_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v121_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v122_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v122_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v111_coordinate)))
    _v42_third)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third) (PSigma.snd
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K ((fun (_v123_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v123_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring
    _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v124_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v125_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v126_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v127_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v128_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v126_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v126_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)))) ((fun (_v129_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v126_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v126_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)))))) ((fun (_v130_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v124_first))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v124_first))))) => (xmlSumElim%
    ((fun (_v131_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v126_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v126_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v132_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v133_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v133_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v42_third))))))))

opaque theLiveSectorCopyCycle5KeepsItsExactRotatedCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring ((fun
    (_v6_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v6_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v7_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v8_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v9_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v10_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v9_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v9_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v11_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second)))) ((fun (_v12_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v8_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second)))))) ((fun (_v13_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v9_third)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v9_third))))) => (xmlSumElim%
    ((fun (_v14_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v15_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring ((fun (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring
    _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v17_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v20_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v21_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second)))) ((fun (_v22_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v18_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second)))))) ((fun (_v23_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v19_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v19_third))))) => (xmlSumElim%
    ((fun (_v24_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v18_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v25_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (fun (_v26_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => _v26_coordinate) (fun (_v27_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun (_v28_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v28_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v29_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v30_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v31_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v32_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v31_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v31_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v33_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v31_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_second)))) ((fun (_v34_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v30_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v30_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_second)))))) ((fun (_v35_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v31_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v31_third))))) => (xmlSumElim%
    ((fun (_v36_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v30_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v30_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v37_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v31_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v31_third)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v38_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v27_coordinate)))
    (fun (_v39_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))) => _v39_coordinate) (fun (_v40_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))) => (fun (_v41_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))) => (fun (_v42_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second) (fun (_v43_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((xmlSumElim% ((fun (_v44_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v45_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second)))) ((fun (_v46_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v41_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v41_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second)))))) ((fun (_v47_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))))) => (xmlSumElim% ((fun (_v48_leftCase :
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v49_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v41_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v41_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v41_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)))) = (xmlSumElim% ((fun (_v50_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v51_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)) _v43_rewriteNatural))) ((fun (_v52_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    _v43_rewriteNatural)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) _v43_rewriteNatural))))) ((fun (_v53_rightCase :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v42_third))))) => (xmlSumElim% ((fun (_v54_leftCase :
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v55_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    _v43_rewriteNatural)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v40_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)) _v43_rewriteNatural))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) _v43_rewriteNatural))))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v42_third)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v57_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v58_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v59_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v60_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v59_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v59_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v61_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)))) ((fun (_v62_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v58_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)))))) ((fun (_v63_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v59_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v59_third))))) => (xmlSumElim%
    ((fun (_v64_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v65_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third)))))))))))) ((fun (_v66_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun (_v67_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v67_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v68_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v69_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v70_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v71_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v70_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v70_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v72_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)))) ((fun (_v73_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v69_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v69_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)))))) ((fun (_v74_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v70_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v70_third))))) => (xmlSumElim%
    ((fun (_v75_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v69_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v69_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v76_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v77_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v77_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v66_coordinate)))
    _v41_second)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v78_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v78_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v79_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v80_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v81_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v82_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v81_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v81_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v83_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)))) ((fun (_v84_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v80_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v80_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)))))) ((fun (_v85_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v81_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v81_third))))) => (xmlSumElim%
    ((fun (_v86_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v80_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v80_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v87_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third)))))))))))) ((fun (_v88_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun (_v89_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v89_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v90_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v91_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v92_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v93_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v92_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v92_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v94_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)))) ((fun (_v95_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v91_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v91_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)))))) ((fun (_v96_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v92_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v92_third))))) => (xmlSumElim%
    ((fun (_v97_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v91_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v91_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v98_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v99_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v99_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v88_coordinate)))
    _v41_second)) (fun (_v100_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v100_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun (_v101_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v101_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v102_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v103_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v104_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v105_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v104_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v104_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v106_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)))) ((fun (_v107_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v103_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v103_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)))))) ((fun (_v108_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v104_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v104_third))))) => (xmlSumElim%
    ((fun (_v109_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v103_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v103_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v110_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third)))))))))))) ((fun (_v111_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun (_v112_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v113_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v114_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v115_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v116_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v115_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v115_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v117_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)))) ((fun (_v118_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v114_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v114_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)))))) ((fun (_v119_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v115_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v115_third))))) => (xmlSumElim%
    ((fun (_v120_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v114_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v114_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v121_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v122_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v122_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v111_coordinate)))
    _v41_second)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v41_second) (PSigma.snd
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K ((fun (_v123_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v123_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring
    _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v124_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v125_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v126_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v127_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v128_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second)))) ((fun (_v129_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second)))))) ((fun (_v130_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v126_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v126_third))))) => (xmlSumElim%
    ((fun (_v131_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v132_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v133_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v133_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v41_second))))))))

opaque theLiveSectorCopyCycle6KeepsItsExactRotatedCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring ((fun
    (_v6_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v6_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v7_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v8_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v9_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v10_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v11_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first)))) ((fun (_v12_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v7_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first)))))) ((fun (_v13_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v8_second)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v8_second))))) => (xmlSumElim%
    ((fun (_v14_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v7_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v15_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v9_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v7_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v8_second))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring ((fun (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v17_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v19_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v20_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v21_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first)))) ((fun (_v22_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v17_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first)))))) ((fun (_v23_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v18_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v18_second))))) => (xmlSumElim%
    ((fun (_v24_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v25_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v19_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v17_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v18_second))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))) (fun (_v26_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v27_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v27_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v28_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v29_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v30_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v31_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v29_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v29_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v32_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_first)))) ((fun (_v33_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v28_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v28_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_first)))))) ((fun (_v34_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v29_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v29_second))))) => (xmlSumElim%
    ((fun (_v35_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v28_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v28_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v36_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v30_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_second)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v37_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v26_coordinate)))
    (fun (_v38_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))))) => _v38_coordinate) (fun (_v39_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))))) => _v39_coordinate) (fun (_v40_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))))) => (fun (_v41_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))))) => (fun (_v42_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first) (fun (_v43_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((xmlSumElim% ((fun (_v44_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v45_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v42_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)))) ((fun (_v46_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)))))) ((fun (_v47_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second))))) => (xmlSumElim% ((fun (_v48_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v49_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v42_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v40_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)))) = (xmlSumElim% ((fun (_v50_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v51_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v43_rewriteNatural)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v42_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) _v43_rewriteNatural))) ((fun (_v52_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    _v43_rewriteNatural)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) _v43_rewriteNatural))))) ((fun (_v53_rightCase :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second))))) => (xmlSumElim% ((fun (_v54_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v55_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v43_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    _v43_rewriteNatural)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v42_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)) _v43_rewriteNatural))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) _v43_rewriteNatural))))) ((triplingSectorIntervalHasAnExecutableDecision
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) _v41_second)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v56_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v56_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v57_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v58_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v59_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v60_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v61_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)))) ((fun (_v62_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v57_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v57_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)))))) ((fun (_v63_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v58_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v58_second))))) => (xmlSumElim%
    ((fun (_v64_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v57_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v57_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v65_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v59_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v57_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v58_second)))))))))))) ((fun (_v66_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v67_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v67_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v68_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v69_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v70_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v71_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v69_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v69_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v72_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)))) ((fun (_v73_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v68_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v68_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)))))) ((fun (_v74_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v69_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v69_second))))) => (xmlSumElim%
    ((fun (_v75_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v68_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v68_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v76_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v70_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v68_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v69_second)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v77_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v77_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v66_coordinate)))
    _v40_first)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v78_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v78_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v79_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v80_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v81_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v82_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v80_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v80_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v83_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)))) ((fun (_v84_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v79_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v79_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)))))) ((fun (_v85_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v80_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v80_second))))) => (xmlSumElim%
    ((fun (_v86_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v79_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v79_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v87_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v81_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v79_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v80_second)))))))))))) ((fun (_v88_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v89_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v89_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v90_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v91_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v92_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v93_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v91_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v91_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v94_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)))) ((fun (_v95_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v90_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v90_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)))))) ((fun (_v96_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v91_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v91_second))))) => (xmlSumElim%
    ((fun (_v97_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v90_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v90_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v98_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v92_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v90_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v91_second)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v99_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v99_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v88_coordinate)))
    _v40_first)) (fun (_v100_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v100_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v101_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v101_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v102_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v103_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v104_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v105_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v103_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v103_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v106_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)))) ((fun (_v107_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v102_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v102_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)))))) ((fun (_v108_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v103_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v103_second))))) => (xmlSumElim%
    ((fun (_v109_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v102_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v102_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v110_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v104_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v102_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v103_second)))))))))))) ((fun (_v111_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))))) => (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v112_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v112_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v113_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v114_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v115_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v116_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v114_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v114_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v117_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)))) ((fun (_v118_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v113_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v113_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)))))) ((fun (_v119_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v114_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v114_second))))) => (xmlSumElim%
    ((fun (_v120_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v113_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v113_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v121_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v115_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v113_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v114_second)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v122_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v122_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v111_coordinate)))
    _v40_first)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))) _v40_first) (PSigma.snd
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v123_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v123_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v124_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v125_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v126_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v127_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v128_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)))) ((fun (_v129_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v124_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v124_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)))))) ((fun (_v130_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v125_second))))) => (xmlSumElim%
    ((fun (_v131_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v124_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v124_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v132_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v126_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v124_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v125_second)))))))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor) (fun (_v133_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_longSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v133_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_longSecondPredecessor _v3_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_firstPredecessor _v4_longSecondPredecessor)) _v40_first))))))))

opaque theFirstTriplingStageFeedsTheSameSixRotatedSectorTensors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (theSixActualZeroWeightSectorTensors _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) ((fun (_v6_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v6_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) (fun (_v7_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v8_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v9_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (xmlSumElim% ((fun (_v10_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v11_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v9_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)))) ((fun (_v12_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)))))) ((fun (_v13_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v7_first))))) => (xmlSumElim%
    ((fun (_v14_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v8_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v15_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v9_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v8_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v7_first)))))))))))) ((fun (_v16_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (fun (_v17_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (fun (_v18_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (fun (_v19_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (xmlSumElim% ((fun
    (_v20_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v19_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v19_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v21_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)))) ((fun (_v22_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)))))) ((fun (_v23_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v19_third)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v19_third))))) => (xmlSumElim%
    ((fun (_v24_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v17_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v25_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v18_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v17_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v19_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    ((fun (_v26_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v26_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v27_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v28_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v29_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v30_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v27_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v27_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v31_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v27_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_third)))) ((fun (_v32_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v29_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v29_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_third)))))) ((fun (_v33_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v27_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v27_first))))) => (xmlSumElim%
    ((fun (_v34_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v29_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v29_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v35_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v28_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v27_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v29_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v27_first))))))))))) ((fun (_v36_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) => _v36_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle
    _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v37_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v38_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v39_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v40_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v39_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v39_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v41_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v38_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v38_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v37_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v39_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v38_second)))) ((fun (_v42_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v38_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v38_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v38_second)))))) ((fun (_v43_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v39_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v39_third))))) => (xmlSumElim%
    ((fun (_v44_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v38_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v38_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v45_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v38_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v38_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v37_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v39_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v38_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v38_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v39_third)))))))))))) ((fun (_v46_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) => _v46_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle
    _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v47_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v48_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v49_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v50_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v48_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v48_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v51_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v47_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v47_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v49_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v48_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v47_first)))) ((fun (_v52_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v47_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v47_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v47_first)))))) ((fun (_v53_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v48_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v48_second))))) => (xmlSumElim%
    ((fun (_v54_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v47_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v47_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v55_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v47_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v47_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v49_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v48_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v47_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v47_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v48_second))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) ((fun (_v56_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v56_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) (fun (_v57_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v58_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v59_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (xmlSumElim% ((fun (_v60_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v57_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v57_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v61_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v59_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v57_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v58_second)))) ((fun (_v62_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v58_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v58_second)))))) ((fun (_v63_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v57_first))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v57_first))))) => (xmlSumElim%
    ((fun (_v64_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v58_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v65_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v58_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v58_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v59_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v57_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v58_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v58_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v57_first))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)))) ((fun (_v66_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v66_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) (fun (_v67_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v68_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (fun (_v69_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)))) => (xmlSumElim% ((fun (_v70_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v69_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v69_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v71_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v67_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v67_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v68_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v69_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v67_first)))) ((fun (_v72_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v67_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v67_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v67_first)))))) ((fun (_v73_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v69_third)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v69_third))))) => (xmlSumElim%
    ((fun (_v74_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v67_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v67_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v75_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v67_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v67_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v68_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v69_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v67_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v67_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v69_third))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength) ((fun (_v76_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v76_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) (fun (_v77_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (fun (_v78_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (fun (_v79_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)))) => (xmlSumElim% ((fun
    (_v80_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v77_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v77_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v81_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v78_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v78_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v79_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v77_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v78_second)))) ((fun (_v82_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v78_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v78_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v78_second)))))) ((fun (_v83_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v77_first))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v77_first))))) => (xmlSumElim%
    ((fun (_v84_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v78_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor)) _v78_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v85_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v78_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v78_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v79_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v77_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v78_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v78_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor)) _v77_first))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))
    (theLiveSectorCopyCycle1KeepsItsExactRotatedCoefficient _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) (theLiveSectorCopyCycle2KeepsItsExactRotatedCoefficient _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength)) (theLiveSectorCopyCycle3KeepsItsExactRotatedCoefficient _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v86_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v86_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (fun (_v87_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v88_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (fun (_v89_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)))) => (xmlSumElim% ((fun
    (_v90_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v87_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v87_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (xmlSumElim% ((fun (_v91_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v89_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v89_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v88_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v87_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v89_third)))) ((fun (_v92_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v89_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v89_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v89_third)))))) ((fun (_v93_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v87_first)) _v5_shortSecondLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v87_first))))) => (xmlSumElim%
    ((fun (_v94_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v89_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v89_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v95_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v89_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v89_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v88_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v87_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v89_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v89_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v87_first))))))))))) ((fun (_v96_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) => _v96_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle
    _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v97_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v98_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v99_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v100_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v99_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v99_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v101_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v98_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v98_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v97_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v99_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v98_second)))) ((fun (_v102_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v98_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v98_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v98_second)))))) ((fun (_v103_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v99_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v99_third))))) => (xmlSumElim%
    ((fun (_v104_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v98_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v98_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v105_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v98_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v98_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v97_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v99_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v98_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v98_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v99_third))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) ((fun (_v106_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v106_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v107_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v108_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v109_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v110_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v108_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v108_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v111_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v107_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v107_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v109_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v108_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v107_first)))) ((fun (_v112_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v107_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v107_first))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v107_first)))))) ((fun (_v113_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v108_second))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v108_second))))) => (xmlSumElim%
    ((fun (_v114_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v107_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v107_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v115_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v107_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v107_first))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v109_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v108_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v107_first)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v107_first)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedThirdCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v108_second))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes
    _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring ((fun (_v116_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v116_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring
    _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v117_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v118_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v119_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v120_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v117_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v117_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v121_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v119_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v119_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v118_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v117_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v119_third)))) ((fun (_v122_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v119_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v119_third))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v119_third)))))) ((fun (_v123_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v117_first))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v117_first))))) => (xmlSumElim%
    ((fun (_v124_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v119_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v119_third))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v125_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v119_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v119_third))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v118_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v117_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v119_third)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v119_third)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedFirstCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v117_first))))))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) ((fun (_v126_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v126_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K
    _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) (fun (_v127_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v128_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (fun (_v129_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)))) => (xmlSumElim% ((fun (_v130_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v129_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v129_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (xmlSumElim% ((fun (_v131_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v128_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v128_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v127_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v129_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v128_second)))) ((fun (_v132_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v128_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v128_second))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v128_second)))))) ((fun (_v133_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v129_third))
    _v5_shortSecondLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v129_third))))) => (xmlSumElim%
    ((fun (_v134_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v128_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor _v3_firstPredecessor)) _v128_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    ((fun (_v135_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v128_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v128_second))))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v127_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v129_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v128_second)))) ((triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v128_second)))))) ((triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (packedBalancedSecondCycle _v1_K _v2_ring _v4_longSecondPredecessor
    _v3_firstPredecessor)) _v129_third))))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (theLiveSectorCopyCycle4KeepsItsExactRotatedCoefficient _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength) (theLiveSectorCopyCycle5KeepsItsExactRotatedCoefficient _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)) (theLiveSectorCopyCycle6KeepsItsExactRotatedCoefficient
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
