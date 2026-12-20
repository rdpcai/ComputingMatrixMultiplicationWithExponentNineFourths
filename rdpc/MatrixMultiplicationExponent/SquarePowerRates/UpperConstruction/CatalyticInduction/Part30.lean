import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part29

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

opaque rotateKernelFactors3 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v10_exactWordCount : ((countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_wordLength _v9_sectorCounts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))) (_v11_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_longSecondPredecessor))) (_v12_copyMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_phaseDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v18_separation :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v14_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v14_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v15_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v16_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v17_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v16_second _v17_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    _v13_phaseDegree)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v19_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v19_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v20_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v21_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v22_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v21_second _v22_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))))
    _v13_phaseDegree) :=
  (prependTheActualLinearRestrictionToThePolynomialStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v23_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v23_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v24_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v25_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v26_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v25_second _v26_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))))
    _v13_phaseDegree
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))) _v7_wordLength)))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength)
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))) _v7_wordLength))
    (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapBack _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax
    _v12_copyMax)))) (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesBack _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))) _v7_wordLength))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))) (theActualTriplingPolynomialStagePermutesItsFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v27_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v27_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v28_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v29_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v30_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v29_second _v30_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    _v13_phaseDegree (prependTheActualLinearRestrictionToThePolynomialStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v31_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v31_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v32_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v33_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v34_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v33_second _v34_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    _v13_phaseDegree
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor
    _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))
    _v7_wordLength))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (triplingDiagonalIsUnchangedByTheLastTwoAxesSwapBack _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax
    _v12_copyMax)))) (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesBack _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (theActualTriplingPolynomialStagePermutesItsLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v35_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v36_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v37_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v38_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v37_second _v38_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    _v13_phaseDegree _v18_separation))))

opaque rotateKernelFactors4 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v10_exactWordCount : ((countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_wordLength _v9_sectorCounts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))) (_v11_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_longSecondPredecessor))) (_v12_copyMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_phaseDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v18_separation :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v14_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v14_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v15_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v16_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v17_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v16_second _v17_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    _v13_phaseDegree)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v19_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v19_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v20_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v21_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v22_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v21_second _v22_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    _v13_phaseDegree) :=
  (prependTheActualLinearRestrictionToThePolynomialStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v23_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v23_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v24_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v25_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v26_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v25_second _v26_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    _v13_phaseDegree
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor
    _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))
    _v7_wordLength))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapBack _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax
    _v12_copyMax)))) (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesBack _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (theActualTriplingPolynomialStagePermutesItsFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v27_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v27_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v28_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v29_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v30_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v29_second _v30_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    _v13_phaseDegree _v18_separation))

opaque rotateKernelFactors5 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v10_exactWordCount : ((countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_wordLength _v9_sectorCounts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))) (_v11_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_longSecondPredecessor))) (_v12_copyMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_phaseDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v18_separation :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v14_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v14_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v15_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v16_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v17_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v16_second _v17_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    _v13_phaseDegree)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v19_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v19_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v20_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v21_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v22_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v21_second _v22_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    _v13_phaseDegree) :=
  (prependTheActualLinearRestrictionToThePolynomialStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v23_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v23_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v24_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v25_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v26_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v25_second _v26_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    _v13_phaseDegree
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor
    _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))
    _v7_wordLength))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (triplingDiagonalIsUnchangedByTheLastTwoAxesSwapBack _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax
    _v12_copyMax)))) (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesBack _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (theActualTriplingPolynomialStagePermutesItsLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v27_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v27_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v28_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v29_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v30_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v29_second _v30_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    _v13_phaseDegree _v18_separation))

opaque rotateKernelFactors6 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v10_exactWordCount : ((countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_wordLength _v9_sectorCounts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))) (_v11_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_longSecondPredecessor))) (_v12_copyMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_phaseDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v18_separation :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v14_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v14_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v15_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v16_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v17_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v16_second _v17_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    _v13_phaseDegree)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))))) _v7_wordLength))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v19_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v19_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v20_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v21_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v22_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v21_second _v22_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))))
    _v13_phaseDegree) :=
  (prependTheActualLinearRestrictionToThePolynomialStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))))) _v7_wordLength))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength)))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v23_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v23_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v24_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v25_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v26_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v25_second _v26_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))))
    _v13_phaseDegree
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))))) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength)))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))))) _v7_wordLength)
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor)))) _v7_wordLength)) (triplingDiagonalIsUnchangedByTheLastTwoAxesSwapBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))
    (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesBack _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor)))) _v7_wordLength)) (triplingCommutesLastTwoAxisSwapAcrossThePackedProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength)))
    (theActualTriplingPolynomialStagePermutesItsLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v27_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v27_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v28_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v29_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v30_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v29_second _v30_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))))
    _v13_phaseDegree (prependTheActualLinearRestrictionToThePolynomialStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v31_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v31_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v32_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v33_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v34_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v33_second _v34_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))))
    _v13_phaseDegree
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))) _v7_wordLength)))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (swapTheActualPackedFirstTwoAxes _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength)
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))) _v7_wordLength))
    (triplingDiagonalIsUnchangedByTheFirstTwoAxesSwapBack _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax
    _v12_copyMax)))) (triplingCommutesFirstTwoAxisSwapAcrossAllActualCopiesBack _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))) _v7_wordLength))
    (triplingCommutesFirstTwoAxisSwapAcrossThePackedProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))) (theActualTriplingPolynomialStagePermutesItsFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v35_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v36_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v37_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v38_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v37_second _v38_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    _v13_phaseDegree (prependTheActualLinearRestrictionToThePolynomialStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v39_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v39_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v40_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v41_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v42_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v41_second _v42_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    _v13_phaseDegree
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (swapTheActualPackedLastTwoAxes _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor
    _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))
    _v7_wordLength))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax))))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (triplingDiagonalIsUnchangedByTheLastTwoAxesSwapBack _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax
    _v12_copyMax)))) (triplingCommutesLastTwoAxisSwapAcrossAllActualCopiesBack _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (triplingCommutesLastTwoAxisSwapAcrossThePackedProductBack _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength)))
    (theActualTriplingPolynomialStagePermutesItsLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v43_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v43_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v44_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v45_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v46_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v45_second _v46_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    _v13_phaseDegree _v18_separation))))))

def theLiveChargeWideInputAcrossAllSixCycles (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rowCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_rowCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_rowCopies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)))) _v6_rowCopies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_rowCopies))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))) _v6_rowCopies)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor)))) (packedCopies _v1_K
    _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_shortSecondPredecessor))))) _v6_rowCopies))))

opaque assembleKernelFactors (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v10_exactWordCount : ((countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_wordLength _v9_sectorCounts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))) (_v11_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_longSecondPredecessor))) (_v12_copyMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_phaseDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v18_separation :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v14_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v14_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v15_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v16_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v17_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v16_second _v17_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    _v13_phaseDegree)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (theLiveChargeWideInputAcrossAllSixCycles _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    _v6_shortSecondPredecessor _v7_wordLength _v12_copyMax) (recoveredTriplingFactors _v1_K _v2_ring _v3_dotSize
    _v4_firstPredecessor _v6_shortSecondPredecessor _v8_wordCountPredecessor _v9_sectorCounts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_phaseDegree _v13_phaseDegree) _v13_phaseDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_phaseDegree
    _v13_phaseDegree) _v13_phaseDegree))) :=
  (composeTheActualTriplingStagesByCoefficientConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v19_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v19_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v20_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v21_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v22_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v21_second _v22_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v23_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v23_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v24_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v25_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v26_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v25_second _v26_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v27_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v27_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v28_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v29_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v30_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v29_second _v30_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))))) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v31_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v31_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v32_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v33_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v34_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v33_second _v34_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v35_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v36_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v37_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v38_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v37_second _v38_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v39_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v39_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v40_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v41_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v42_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v41_second _v42_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)
    _v9_sectorCounts))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v13_phaseDegree _v13_phaseDegree) _v13_phaseDegree) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_phaseDegree _v13_phaseDegree) _v13_phaseDegree)
    (composeTheActualTriplingStagesByCoefficientConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v43_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v43_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v44_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v45_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v46_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v45_second _v46_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v47_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v47_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v48_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v49_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v50_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v49_second _v50_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength))
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v51_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v51_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v52_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v53_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v54_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v53_second _v54_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_phaseDegree _v13_phaseDegree) _v13_phaseDegree
    (composeTheActualTriplingStagesByCoefficientConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v55_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v55_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v56_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v57_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v58_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v57_second _v58_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor)))) _v7_wordLength))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v59_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v59_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v60_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v61_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v62_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v61_second _v62_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))))
    _v13_phaseDegree _v13_phaseDegree _v18_separation (rotateKernelFactors2 _v1_K _v2_ring _v3_dotSize _v4_firstPredecessor
    _v5_longSecondPredecessor _v6_shortSecondPredecessor _v7_wordLength _v8_wordCountPredecessor _v9_sectorCounts
    _v10_exactWordCount _v11_longWidth _v12_copyMax _v13_phaseDegree _v18_separation)) (rotateKernelFactors3 _v1_K _v2_ring
    _v3_dotSize _v4_firstPredecessor _v5_longSecondPredecessor _v6_shortSecondPredecessor _v7_wordLength _v8_wordCountPredecessor
    _v9_sectorCounts _v10_exactWordCount _v11_longWidth _v12_copyMax _v13_phaseDegree _v18_separation))
    (composeTheActualTriplingStagesByCoefficientConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v63_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v63_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v64_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v65_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v66_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v65_second _v66_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v67_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v67_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v68_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v69_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v70_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v69_second _v70_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v4_firstPredecessor _v5_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor))))) _v7_wordLength))
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (swapTheActualPackedLastTwoAxes
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v71_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v71_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v72_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v73_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v74_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v73_second _v74_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_phaseDegree _v13_phaseDegree) _v13_phaseDegree
    (composeTheActualTriplingStagesByCoefficientConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v75_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v75_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v76_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v77_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v78_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v77_second _v78_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_copyMax _v12_copyMax)))) (packedCopies _v1_K _v2_ring
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v4_firstPredecessor _v5_longSecondPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_shortSecondPredecessor))) _v7_wordLength)) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v79_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v79_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_dotSize (PSigma.mk _v3_dotSize (fun (_v80_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v81_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (fun (_v82_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_dotSize _v81_second _v82_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v4_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_shortSecondPredecessor) _v9_sectorCounts))))
    _v13_phaseDegree _v13_phaseDegree (rotateKernelFactors4 _v1_K _v2_ring _v3_dotSize _v4_firstPredecessor
    _v5_longSecondPredecessor _v6_shortSecondPredecessor _v7_wordLength _v8_wordCountPredecessor _v9_sectorCounts
    _v10_exactWordCount _v11_longWidth _v12_copyMax _v13_phaseDegree _v18_separation) (rotateKernelFactors5 _v1_K _v2_ring
    _v3_dotSize _v4_firstPredecessor _v5_longSecondPredecessor _v6_shortSecondPredecessor _v7_wordLength _v8_wordCountPredecessor
    _v9_sectorCounts _v10_exactWordCount _v11_longWidth _v12_copyMax _v13_phaseDegree _v18_separation)) (rotateKernelFactors6
    _v1_K _v2_ring _v3_dotSize _v4_firstPredecessor _v5_longSecondPredecessor _v6_shortSecondPredecessor _v7_wordLength
    _v8_wordCountPredecessor _v9_sectorCounts _v10_exactWordCount _v11_longWidth _v12_copyMax _v13_phaseDegree _v18_separation)))

opaque composeSeparatedCycles (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) (_v11_copyMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_phaseDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v17_separation :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_copyMax _v11_copyMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor)) _v6_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v13_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v13_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (fun (_v14_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v15_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => (fun (_v16_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v15_second _v16_third)))))))) (theActualGroupedShortConvolutionTensor _v1_K _v2_ring
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_shortSecondPredecessor) _v8_sectorCounts)))
    _v12_phaseDegree)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (theLiveChargeWideInputAcrossAllSixCycles _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondPredecessor _v6_wordLength _v11_copyMax) (theLiveRecoveredOutputAcrossAllSixCycles _v1_K _v2_ring
    _v3_firstPredecessor _v5_shortSecondPredecessor _v7_wordCountPredecessor _v8_sectorCounts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_phaseDegree _v12_phaseDegree) _v12_phaseDegree)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_phaseDegree
    _v12_phaseDegree) _v12_phaseDegree))) :=
  (assembleKernelFactors _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondPredecessor _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_exactWordCount _v10_longWidth _v11_copyMax _v12_phaseDegree _v17_separation)

def theTriplingSectorHasAnExactNaturalLabel (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_coordinate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_cutDecisions : (xmlCoproduct% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v3_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v2_upper))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v1_lower))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))))) :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (xmlSumElim% ((fun (_v5_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v3_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v2_upper))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v6_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v1_lower)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))) => (xmlSumElim% ((fun
    (_v7_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v1_lower)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v8_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v6_rightCase)))) (_v4_cutDecisions))

theorem theActualTriplingSectorCoefficientIsTheMatchedThreeBlockTensor (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shortLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_firstCoordinate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_secondCoordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_thirdCoordinate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_firstBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_firstCoordinate _v3_firstPredecessor))
    (_v9_secondDecision : (xmlCoproduct% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))))) (_v10_thirdDecision : (xmlCoproduct% ((And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))))) : ((xmlSumElim% ((fun (_v11_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumElim%
    ((fun (_v12_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) ((fun
    (_v13_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) (_v10_thirdDecision)))) ((fun (_v14_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => (xmlSumElim% ((fun (_v15_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v16_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))
    (_v10_thirdDecision)))) (_v9_secondDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel _v4_shortLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate _v9_secondDecision) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate _v10_thirdDecision))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) :=
  (xmlSumRec% ((fun (_v138_sectorDecision : (xmlCoproduct% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))))) => ((xmlSumElim% ((fun (_v139_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength _v6_secondCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumElim% ((fun (_v140_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) ((fun
    (_v141_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) (_v10_thirdDecision)))) ((fun (_v142_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => (xmlSumElim% ((fun (_v143_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v144_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))
    (_v10_thirdDecision)))) (_v138_sectorDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel _v4_shortLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate _v138_sectorDecision) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate _v10_thirdDecision))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))
    (_v9_secondDecision) ((fun (_v17_insideSector : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumRec%
    ((fun (_v41_sectorDecision : (xmlCoproduct% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))))) => ((xmlSumElim% ((fun (_v42_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength _v6_secondCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumElim% ((fun (_v43_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) ((fun
    (_v44_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) (_v41_sectorDecision)))) ((fun (_v45_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => (xmlSumElim% ((fun (_v46_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v47_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))
    (_v41_sectorDecision)))) ((xmlSumInl% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) (_v17_insideSector)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel _v4_shortLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength) _v6_secondCoordinate
    (xmlSumInl% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength _v6_secondCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)))) (_v17_insideSector))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate _v41_sectorDecision))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))
    (_v10_thirdDecision) ((fun (_v18_insideSector : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (fun
    (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K _v19_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (fun (_v20_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    _v20_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v21_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v21_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rfl))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))) ((fun
    (_v22_outsideSector : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (xmlSumRec% ((fun (_v34_sectorDecision : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) => ((xmlSumElim% ((fun (_v35_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumElim%
    ((fun (_v36_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) ((fun
    (_v37_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) (_v34_sectorDecision)))))) ((fun (_v38_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => (xmlSumElim% ((fun (_v39_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v40_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))
    ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) (_v34_sectorDecision)))))) ((xmlSumInl% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) (_v17_insideSector)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel _v4_shortLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength) _v6_secondCoordinate
    (xmlSumInl% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength _v6_secondCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)))) (_v17_insideSector))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate (xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) (_v34_sectorDecision))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))
    (_v22_outsideSector) ((fun (_v23_insideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (fun
    (_v24_replaceCoordinate : _v1_K) => (@Eq _v1_K _v24_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (fun (_v25_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    _v25_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v26_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v26_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v27_wouldHaveMatchingLabels :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v27_wouldHaveMatchingLabels))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))) ((fun
    (_v28_outsideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate))
    => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (fun
    (_v29_replaceCoordinate : _v1_K) => (@Eq _v1_K _v29_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (fun (_v30_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    _v30_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v31_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v31_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v32_wouldHaveMatchingLabels :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v33_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v33_rewriteNatural
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_injective
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v32_wouldHaveMatchingLabels))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))))))))))))
    ((fun (_v48_outsideSector : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)))) => (xmlSumRec% ((fun (_v131_sectorDecision : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => ((xmlSumElim% ((fun (_v132_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength _v6_secondCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumElim% ((fun (_v133_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) ((fun
    (_v134_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) (_v10_thirdDecision)))) ((fun (_v135_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => (xmlSumElim% ((fun (_v136_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v137_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))
    (_v10_thirdDecision)))) ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) (_v131_sectorDecision)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel _v4_shortLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength) _v6_secondCoordinate
    (xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength _v6_secondCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)))) (_v131_sectorDecision))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate _v10_thirdDecision))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))
    (_v48_outsideSector) ((fun (_v49_insideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength)) => (xmlSumRec% ((fun
    (_v84_sectorDecision : (xmlCoproduct% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))))) => ((xmlSumElim% ((fun (_v85_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength _v6_secondCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumElim% ((fun (_v86_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) ((fun
    (_v87_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) (_v84_sectorDecision)))) ((fun (_v88_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => (xmlSumElim% ((fun (_v89_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v90_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))
    (_v84_sectorDecision)))) ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)) (_v49_insideSector)))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel _v4_shortLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate (xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)) (_v49_insideSector))))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate _v84_sectorDecision))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))
    (_v10_thirdDecision) ((fun (_v50_insideSector : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (fun
    (_v51_replaceCoordinate : _v1_K) => (@Eq _v1_K _v51_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (fun (_v52_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    _v52_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v53_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v53_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v54_wouldHaveMatchingLabels :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v55_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v54_wouldHaveMatchingLabels)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))) ((fun
    (_v56_outsideSector : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (xmlSumRec% ((fun (_v77_sectorDecision : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) => ((xmlSumElim% ((fun (_v78_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumElim%
    ((fun (_v79_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) ((fun
    (_v80_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) (_v77_sectorDecision)))))) ((fun (_v81_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => (xmlSumElim% ((fun (_v82_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v83_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))
    ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) (_v77_sectorDecision)))))) ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)) (_v49_insideSector)))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel _v4_shortLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate (xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) ((xmlSumInl% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)) (_v49_insideSector))))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate (xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) (_v77_sectorDecision))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))
    (_v56_outsideSector) ((fun (_v57_insideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (fun
    (_v58_replaceCoordinate : _v1_K) => (@Eq _v1_K _v58_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (fun (_v59_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    _v59_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v60_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v60_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rfl))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))) ((fun
    (_v61_outsideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate))
    => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v62_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate)
    _v7_thirdCoordinate) _v62_replaceCoordinate)) (xmlSumRec% ((fun (_v69_sectorDecision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v70_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring))) ((fun (_v71_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate
    _v6_secondCoordinate) = _v7_thirdCoordinate) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) (_v69_sectorDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) ((fun (_v63_insideSector :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate)) =>
    (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) ((fun (_v64_nonzeroCoefficient :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v7_thirdCoordinate (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate
    _v6_secondCoordinate) (fun (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v65_rewriteNatural) _v7_thirdCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate
    _v6_secondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate
    _v6_secondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v6_secondCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstCoordinate _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_firstCoordinate _v3_firstPredecessor
    _v6_secondCoordinate _v6_secondCoordinate _v8_firstBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v6_secondCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate)) (fun (_v66_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v66_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v3_firstPredecessor
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_firstPredecessor) _v49_insideSector)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v6_secondCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v3_firstPredecessor _v6_secondCoordinate)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v67_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v67_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_shortLength (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v4_shortLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))) _v61_outsideSector)
    _v7_thirdCoordinate _v64_nonzeroCoefficient))) _v63_insideSector)))) ((fun (_v68_outsideSector :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate) → False)
    : Prop)) => rfl))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (fun
    (_v72_replaceCoordinate : _v1_K) => (@Eq _v1_K _v72_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (fun (_v73_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    _v73_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v74_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v74_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v75_wouldHaveMatchingLabels : (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v76_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v76_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v75_wouldHaveMatchingLabels)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))))))))))
    ((fun (_v91_outsideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)) => (xmlSumRec% ((fun (_v124_sectorDecision : (xmlCoproduct% ((And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))))) => ((xmlSumElim% ((fun (_v125_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumElim%
    ((fun (_v126_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) ((fun
    (_v127_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) (_v124_sectorDecision)))) ((fun (_v128_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => (xmlSumElim% ((fun (_v129_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v130_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))
    (_v124_sectorDecision)))) ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_shortLength
    _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)) (_v91_outsideSector)))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel _v4_shortLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate (xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)) (_v91_outsideSector))))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate _v124_sectorDecision))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))
    (_v10_thirdDecision) ((fun (_v92_insideSector : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (fun
    (_v93_replaceCoordinate : _v1_K) => (@Eq _v1_K _v93_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (fun (_v94_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    _v94_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v95_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v95_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v96_wouldHaveMatchingLabels :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v96_wouldHaveMatchingLabels)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))) ((fun
    (_v97_outsideSector : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (xmlSumRec% ((fun (_v117_sectorDecision : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) => ((xmlSumElim% ((fun (_v118_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) => (xmlSumElim%
    ((fun (_v119_leftCase : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))) ((fun
    (_v120_rightCase : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) (_v117_sectorDecision)))))) ((fun (_v121_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) => (xmlSumElim% ((fun (_v122_leftCase : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v123_rightCase : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))
    ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v7_thirdCoordinate)))) (_v117_sectorDecision)))))) ((xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)) (_v91_outsideSector)))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel _v4_shortLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate (xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_shortLength _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_secondCoordinate) _v4_shortLength)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate)))) ((xmlSumInr% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_secondCoordinate) _v4_shortLength))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength)
    _v6_secondCoordinate)) (_v91_outsideSector))))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate (xmlSumInr% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v4_shortLength)))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate)))) (_v117_sectorDecision))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))))
    (_v97_outsideSector) ((fun (_v98_insideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength))) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v99_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)
    _v99_replaceCoordinate)) (xmlSumRec% ((fun (_v106_sectorDecision : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v107_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring))) ((fun (_v108_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate
    _v6_secondCoordinate) = _v7_thirdCoordinate) → False) : Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) (_v106_sectorDecision)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) ((fun (_v100_insideSector :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate)) =>
    (@False.elim ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) ((fun (_v101_nonzeroCoefficient :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v7_thirdCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_thirdCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    _v7_thirdCoordinate _v98_insideSector (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) (fun (_v102_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v102_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) _v6_secondCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_firstCoordinate _v6_secondCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength) _v6_secondCoordinate (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v103_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v103_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_shortLength) _v4_shortLength))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_shortLength (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v4_shortLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v4_shortLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength))) _v91_outsideSector) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_secondCoordinate) (fun (_v104_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v104_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_firstCoordinate _v6_secondCoordinate _v6_secondCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    _v5_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v6_secondCoordinate)) _v6_secondCoordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v6_secondCoordinate))) _v7_thirdCoordinate
    _v101_nonzeroCoefficient)))) _v100_insideSector)))) ((fun (_v105_outsideSector :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) = _v7_thirdCoordinate) → False)
    : Prop)) => rfl))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (fun
    (_v109_replaceCoordinate : _v1_K) => (@Eq _v1_K _v109_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (fun (_v110_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    _v110_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v111_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v111_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v112_wouldHaveMatchingLabels : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v112_wouldHaveMatchingLabels)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))))))) ((fun
    (_v113_outsideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortLength) _v4_shortLength) _v7_thirdCoordinate))
    => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)) (fun
    (_v114_replaceCoordinate : _v1_K) => (@Eq _v1_K _v114_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (fun (_v115_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    _v115_replaceCoordinate)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v116_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v116_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate) _v7_thirdCoordinate)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCoordinate _v6_secondCoordinate)
    _v7_thirdCoordinate))))))))))))))))

opaque twoTernaryWordsConstructivelySelectTheirFirstDifferentSector (_v1_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_length)) (_v3_secondWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_length))
    : (xmlCoproduct% ((∀ (_v4_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)), ((_v2_firstWord
    _v4_position) = (_v3_secondWord _v4_position)))) ((PSigma (fun (_v5_differentPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) => ((((_v2_firstWord _v5_differentPosition) = (_v3_secondWord
    _v5_differentPosition)) → False) : Prop))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_firstWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v6_trialBound)), (∀ (_v8_secondWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v6_trialBound)), (xmlCoproduct% ((∀ (_v9_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_trialBound)),
    ((_v7_firstWord _v9_position) = (_v8_secondWord _v9_position)))) ((PSigma (fun (_v10_differentPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_trialBound)) => ((((_v7_firstWord _v10_differentPosition) =
    (_v8_secondWord _v10_differentPosition)) → False) : Prop)))))))) (fun (_v11_firstWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_secondWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (xmlSumInl% ((∀ (_v13_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v11_firstWord
    _v13_position) = (_v12_secondWord _v13_position)))) ((PSigma (fun (_v14_differentPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((((_v11_firstWord _v14_differentPosition) = (_v12_secondWord _v14_differentPosition)) → False) : Prop)))) ((fun
    (_v15_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim ((_v11_firstWord _v15_position) = (_v12_secondWord _v15_position))
    _v15_position)))))) (fun (_v16_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v21_previousTrial : (∀ (_v17_firstWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v16_previousTrialBound)), (∀ (_v18_secondWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v16_previousTrialBound)), (xmlCoproduct% ((∀ (_v19_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v16_previousTrialBound)), ((_v17_firstWord _v19_position) = (_v18_secondWord _v19_position)))) ((PSigma (fun
    (_v20_differentPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previousTrialBound)) => ((((_v17_firstWord
    _v20_differentPosition) = (_v18_secondWord _v20_differentPosition)) → False) : Prop)))))))) => (fun (_v22_firstWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) => (fun (_v23_secondWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) => (xmlSumElim% ((fun (_v24_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v22_firstWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v23_secondWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound))))) => (xmlSumElim% ((fun (_v28_leftCase : (∀
    (_v25_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previousTrialBound)), (((fun (_v26_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previousTrialBound)) => (_v22_firstWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previousTrialBound _v26_tailIndex))) _v25_position) = ((fun
    (_v27_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previousTrialBound)) => (_v23_secondWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previousTrialBound _v27_tailIndex))) _v25_position)))) =>
    (xmlSumInl% ((∀ (_v29_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))), ((_v22_firstWord _v29_position) =
    (_v23_secondWord _v29_position)))) ((PSigma (fun (_v30_differentPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) => ((((_v22_firstWord
    _v30_differentPosition) = (_v23_secondWord _v30_differentPosition)) → False) : Prop)))) ((fun (_v31_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) => (xmlSumElim% ((fun (_v32_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v16_previousTrialBound) = _v31_position)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound) (fun (_v33_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) => ((_v22_firstWord _v33_replaceCoordinate) = (_v23_secondWord _v33_replaceCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v22_firstWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound)) (_v23_secondWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound)) _v24_leftCase) _v31_position
    _v32_firstIndex))) ((fun (_v35_laterIndex : (PSigma (fun (_v34_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v16_previousTrialBound)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previousTrialBound
    _v34_tailOrdinal) = _v31_position)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previousTrialBound (PSigma.fst _v35_laterIndex)) (fun
    (_v36_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) => ((_v22_firstWord _v36_replaceCoordinate)
    = (_v23_secondWord _v36_replaceCoordinate))) (_v28_leftCase (PSigma.fst _v35_laterIndex)) _v31_position (PSigma.snd
    _v35_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v16_previousTrialBound
    _v31_position)))))))) ((fun (_v40_rightCase : (PSigma (fun (_v37_differentPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previousTrialBound)) => (((((fun (_v38_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previousTrialBound)) => (_v22_firstWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previousTrialBound _v38_tailIndex))) _v37_differentPosition) =
    ((fun (_v39_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previousTrialBound)) => (_v23_secondWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previousTrialBound _v39_tailIndex))) _v37_differentPosition)) →
    False) : Prop)))) => (xmlSumInr% ((∀ (_v41_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))), ((_v22_firstWord _v41_position) =
    (_v23_secondWord _v41_position)))) ((PSigma (fun (_v42_differentPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) => ((((_v22_firstWord
    _v42_differentPosition) = (_v23_secondWord _v42_differentPosition)) → False) : Prop)))) ((PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previousTrialBound (PSigma.fst _v40_rightCase)) (PSigma.snd
    _v40_rightCase)))))) ((_v21_previousTrial (fun (_v43_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v16_previousTrialBound)) => (_v22_firstWord (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previousTrialBound
    _v43_tailIndex))) (fun (_v44_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previousTrialBound)) =>
    (_v23_secondWord (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previousTrialBound _v44_tailIndex)))))))) ((fun
    (_v45_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v22_firstWord (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v23_secondWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound)))) → False) : Prop)) => (xmlSumInr% ((∀
    (_v46_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))), ((_v22_firstWord _v46_position) = (_v23_secondWord _v46_position)))) ((PSigma (fun
    (_v47_differentPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) => ((((_v22_firstWord
    _v47_differentPosition) = (_v23_secondWord _v47_differentPosition)) → False) : Prop)))) ((PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound) (fun (_v48_sameHead : ((_v22_firstWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound)) = (_v23_secondWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound)))) => (_v45_rightCase (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v22_firstWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound)) (fun (_v49_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v22_firstWord (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v49_replaceCoordinate))) rfl (_v23_secondWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound)) _v48_sameHead))))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v22_firstWord (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v23_secondWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previousTrialBound)))))))))) _v1_length) _v2_firstWord
    _v3_secondWord)

theorem differentActualSelectedTriplingWordsHaveZeroCrossCoefficient (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_largeSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_firstAxis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_largeSecondPredecessor _v5_shortSecondLength))) _v6_wordLength)) (_v8_secondAxis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_largeSecondPredecessor _v5_shortSecondLength))) _v6_wordLength)) (_v9_thirdAxis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_largeSecondPredecessor _v5_shortSecondLength))) _v6_wordLength)) (_v10_secondWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength))) (_v11_thirdWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength))) (_v13_secondSectorLabels : (∀ (_v12_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)), ((theTriplingSectorHasAnExactNaturalLabel
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis _v12_position))
    (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis _v12_position)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord) _v12_position)))))
    (_v15_thirdSectorLabels : (∀ (_v14_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)),
    ((theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_largeSecondPredecessor)) (_v9_thirdAxis _v14_position)) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_largeSecondPredecessor)) (_v9_thirdAxis _v14_position)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v11_thirdWord) _v14_position)))))
    (_v16_differentWords : (((_v10_secondWord = _v11_thirdWord) → False) : Prop)) :
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_largeSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_largeSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength _v7_firstAxis _v8_secondAxis _v9_thirdAxis)) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_largeSecondPredecessor _v5_shortSecondLength) _v6_wordLength _v7_firstAxis _v8_secondAxis
    _v9_thirdAxis))) (PSigma.snd (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_largeSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength _v7_firstAxis _v8_secondAxis _v9_thirdAxis)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) :=
  (xmlSumElim% ((fun (_v18_leftCase : (∀ (_v17_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)),
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord _v17_position) =
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v11_thirdWord _v17_position)))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_largeSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength) (PSigma.fst (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_largeSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength _v7_firstAxis _v8_secondAxis _v9_thirdAxis)) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_largeSecondPredecessor _v5_shortSecondLength) _v6_wordLength _v7_firstAxis _v8_secondAxis
    _v9_thirdAxis))) (PSigma.snd (PSigma.snd (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_largeSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength _v7_firstAxis _v8_secondAxis _v9_thirdAxis)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (_v16_differentWords (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v11_thirdWord)) (fun (_v19_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength)) _v10_secondWord _v19_replaceCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord)) (fun (_v20_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength)) _v10_secondWord _v20_replaceCoordinate)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord)) (fun (_v21_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength))) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength)) _v21_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord)))) rfl _v10_secondWord
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPower_code_roundtrip
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v10_secondWord)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v11_thirdWord))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPower_encode_respects
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v11_thirdWord) _v18_leftCase)) _v11_thirdWord
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPower_code_roundtrip
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v11_thirdWord)))))) ((fun (_v23_rightCase : (PSigma (fun (_v22_differentPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) =>
    ((((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord _v22_differentPosition) =
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v11_thirdWord _v22_differentPosition)) → False) :
    Prop)))) => (anExactZeroSectorKillsItsActualPackedWordCoefficient _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_largeSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength _v7_firstAxis _v8_secondAxis _v9_thirdAxis (PSigma.fst _v23_rightCase) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (_v7_firstAxis (PSigma.fst _v23_rightCase)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst _v23_rightCase))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))))) (fun (_v24_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_largeSecondPredecessor _v5_shortSecondLength) (_v7_firstAxis (PSigma.fst _v23_rightCase))
    (_v8_secondAxis (PSigma.fst _v23_rightCase)) (_v9_thirdAxis (PSigma.fst _v23_rightCase))) _v24_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))))) (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase)))))) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (_v7_firstAxis (PSigma.fst _v23_rightCase)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst _v23_rightCase))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))))) (fun (_v25_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_largeSecondPredecessor _v5_shortSecondLength) (_v7_firstAxis (PSigma.fst _v23_rightCase))
    (_v8_secondAxis (PSigma.fst _v23_rightCase)) (_v9_thirdAxis (PSigma.fst _v23_rightCase))) _v25_replaceCoordinate))
    (theActualTriplingSectorCoefficientIsTheMatchedThreeBlockTensor _v1_K _v2_ring _v3_firstPredecessor _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor) (_v7_firstAxis (PSigma.fst _v23_rightCase))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst _v23_rightCase)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (_v7_firstAxis (PSigma.fst _v23_rightCase)))
    _v3_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (_v7_firstAxis (PSigma.fst _v23_rightCase))))
    (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst _v23_rightCase)))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst _v23_rightCase)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (_v7_firstAxis (PSigma.fst _v23_rightCase)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst _v23_rightCase))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))))) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (theTriplingSectorHasAnExactNaturalLabel _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))))) (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase)))))) (fun (_v26_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))))) (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase)))))) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (_v7_firstAxis (PSigma.fst _v23_rightCase)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst _v23_rightCase))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v26_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (_v7_firstAxis (PSigma.fst _v23_rightCase)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst _v23_rightCase))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (theNewtonMonomialIndicatorIsZeroAtADifferentDegree _v1_K _v2_ring (theTriplingSectorHasAnExactNaturalLabel
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))))) (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))))) (fun (_v27_sameSector : ((theTriplingSectorHasAnExactNaturalLabel _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))))) = (theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))))))) => ((PSigma.snd _v23_rightCase) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord (PSigma.fst _v23_rightCase))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v11_thirdWord (PSigma.fst _v23_rightCase)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst _v23_rightCase))))) (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v10_secondWord (PSigma.fst _v23_rightCase))) _v28_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))))) (fun (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord (PSigma.fst _v23_rightCase)))
    _v29_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))))) (fun (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v30_rewriteNatural (theTriplingSectorHasAnExactNaturalLabel
    _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst
    _v23_rightCase))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord (PSigma.fst _v23_rightCase)))
    (_v13_secondSectorLabels (PSigma.fst _v23_rightCase))) (theTriplingSectorHasAnExactNaturalLabel
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst _v23_rightCase))) (triplingSectorIntervalHasAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst _v23_rightCase))))) _v27_sameSector)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v11_thirdWord (PSigma.fst _v23_rightCase))) (_v15_thirdSectorLabels (PSigma.fst _v23_rightCase)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor) (_v7_firstAxis (PSigma.fst _v23_rightCase)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_largeSecondPredecessor) (_v8_secondAxis (PSigma.fst _v23_rightCase))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_largeSecondPredecessor)) (_v9_thirdAxis (PSigma.fst
    _v23_rightCase))))))))) ((twoTernaryWordsConstructivelySelectTheirFirstDifferentSector _v6_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v10_secondWord)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v11_thirdWord))))

def theActualChargedWordLayoutTensor (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_firstPayloadSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_secondPayloadSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_thirdPayloadSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_firstAxisWords : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v6_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize))) (_v12_secondAxisWords : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v6_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))))
    (_v13_thirdAxisWords : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v6_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K) :=
  ((fun (_v14_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v14_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)) (fun (_v15_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize))) => (fun (_v16_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (fun (_v17_third
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength) (PSigma.fst
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength (_v11_firstAxisWords _v15_first)
    (_v12_secondAxisWords _v16_second) (_v13_thirdAxisWords _v17_third))) (PSigma.fst (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength (_v11_firstAxisWords _v15_first)
    (_v12_secondAxisWords _v16_second) (_v13_thirdAxisWords _v17_third)))) (PSigma.snd (PSigma.snd
    (theTriplingWordAddressesItsExactPackedTensorCoordinates _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K
    _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength (_v11_firstAxisWords _v15_first)
    (_v12_secondAxisWords _v16_second) (_v13_thirdAxisWords _v17_third))))))))))))

def theActualGroupedConvolutionBlocksSupplyTheirFirstPayload (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v6_groupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim
    _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength _v5_sectorCounts))))
    (_v7_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v8_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v7_sector))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor)) :=
  ((xmlSumElim% ((fun (_v9_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v7_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v10_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀ (_v11_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v10_replaceCoordinate))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor)))) (fun (_v12_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_groupedCoordinate)))) _v12_withinSectorRank)) _v7_sector _v9_firstIndex))) ((fun (_v14_laterIndex : (PSigma (fun
    (_v13_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_tailOrdinal) = _v7_sector)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v14_laterIndex)) (fun (_v15_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀
    (_v16_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v15_replaceCoordinate))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor)))) (xmlSumElim% ((fun (_v17_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst
    _v14_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v18_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v19_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v18_replaceCoordinate)))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor)))) (fun (_v20_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_groupedCoordinate)))) _v20_withinSectorRank)) (PSigma.fst _v14_laterIndex) _v17_firstIndex))) ((fun (_v22_laterIndex :
    (PSigma (fun (_v21_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v21_tailOrdinal) = (PSigma.fst _v14_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v22_laterIndex)) (fun (_v23_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v24_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v23_replaceCoordinate)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor)))) (xmlSumElim% ((fun (_v25_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v22_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v26_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v27_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v26_replaceCoordinate))))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor)))) (fun (_v28_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (thePackedFirstCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_groupedCoordinate)) _v28_withinSectorRank)) (PSigma.fst _v22_laterIndex) _v25_firstIndex))) ((fun (_v30_laterIndex :
    (PSigma (fun (_v29_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v29_tailOrdinal) = (PSigma.fst _v22_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v30_laterIndex)) (fun (_v31_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v32_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v31_replaceCoordinate))))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v33_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v30_laterIndex))))))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_firstPredecessor))) (PSigma.fst _v30_laterIndex)) (PSigma.fst
    _v22_laterIndex) (PSigma.snd _v30_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v22_laterIndex)))) (PSigma.fst _v14_laterIndex) (PSigma.snd
    _v22_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v14_laterIndex)))) _v7_sector (PSigma.snd _v14_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_sector))) _v8_withinSectorRank)

def triplingTernarySectorChoosesItsActualWidth (_v1_leftWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_middleWidth
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_rightWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (xmlSumElim% ((fun (_v5_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v4_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v6_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat) _v1_leftWidth
    _v4_sector _v5_firstIndex))) ((fun (_v8_laterIndex : (PSigma (fun (_v7_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v7_tailOrdinal) = _v4_sector)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v8_laterIndex)) (fun (_v9_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (xmlSumElim% ((fun (_v10_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst _v8_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) _v2_middleWidth (PSigma.fst _v8_laterIndex) _v10_firstIndex))) ((fun
    (_v13_laterIndex : (PSigma (fun (_v12_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_tailOrdinal) = (PSigma.fst _v8_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v13_laterIndex)) (fun (_v14_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) _v3_rightWidth (PSigma.fst _v8_laterIndex) (PSigma.snd _v13_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v8_laterIndex)))) _v4_sector (PSigma.snd
    _v8_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_sector)))

def theActualGroupedConvolutionBlocksSupplyTheirSecondPayload (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v6_groupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength _v5_sectorCounts))))
    (_v7_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v8_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v7_sector))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    _v7_sector)) :=
  ((xmlSumElim% ((fun (_v9_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v7_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v10_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀ (_v11_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v10_replaceCoordinate))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    _v10_replaceCoordinate)))) (fun (_v12_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_groupedCoordinate)))) _v12_withinSectorRank)) _v7_sector _v9_firstIndex))) ((fun (_v14_laterIndex : (PSigma (fun
    (_v13_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_tailOrdinal) = _v7_sector)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v14_laterIndex)) (fun (_v15_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀
    (_v16_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v15_replaceCoordinate))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    _v15_replaceCoordinate)))) (xmlSumElim% ((fun (_v17_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst
    _v14_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v18_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v19_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v18_replaceCoordinate)))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v18_replaceCoordinate))))) (fun (_v20_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_groupedCoordinate)))) _v20_withinSectorRank)) (PSigma.fst _v14_laterIndex) _v17_firstIndex))) ((fun (_v22_laterIndex :
    (PSigma (fun (_v21_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v21_tailOrdinal) = (PSigma.fst _v14_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v22_laterIndex)) (fun (_v23_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v24_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v23_replaceCoordinate)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v4_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength)
    _v4_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v23_replaceCoordinate))))) (xmlSumElim% ((fun (_v25_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v22_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v26_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v27_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v26_replaceCoordinate))))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v26_replaceCoordinate)))))) (fun (_v28_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (thePackedSecondCoordinateReadsBackItsExactWord _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_groupedCoordinate)) _v28_withinSectorRank)) (PSigma.fst _v22_laterIndex) _v25_firstIndex))) ((fun (_v30_laterIndex :
    (PSigma (fun (_v29_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v29_tailOrdinal) = (PSigma.fst _v22_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v30_laterIndex)) (fun (_v31_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v32_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v31_replaceCoordinate))))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v4_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength)
    _v4_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v31_replaceCoordinate)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v33_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v30_laterIndex))))))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v4_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength)
    _v4_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v30_laterIndex))))))) (PSigma.fst _v30_laterIndex)) (PSigma.fst _v22_laterIndex) (PSigma.snd _v30_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v22_laterIndex)))) (PSigma.fst _v14_laterIndex) (PSigma.snd _v22_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v14_laterIndex)))) _v7_sector (PSigma.snd
    _v14_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_sector))) _v8_withinSectorRank)

def theActualGroupedConvolutionBlocksSupplyTheirThirdPayload (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v6_groupedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (theActualGroupedShortConvolutionTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength _v5_sectorCounts))))
    (_v7_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v8_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v7_sector))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v7_sector)) :=
  ((xmlSumElim% ((fun (_v9_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v7_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v10_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀ (_v11_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v10_replaceCoordinate))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v10_replaceCoordinate)))) (fun
    (_v12_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_groupedCoordinate)))) _v12_withinSectorRank)) _v7_sector _v9_firstIndex))) ((fun (_v14_laterIndex : (PSigma (fun
    (_v13_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_tailOrdinal) = _v7_sector)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v14_laterIndex)) (fun (_v15_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀
    (_v16_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts _v15_replaceCoordinate))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v15_replaceCoordinate))))
    (xmlSumElim% ((fun (_v17_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst
    _v14_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v18_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v19_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v18_replaceCoordinate)))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v18_replaceCoordinate))))) (fun (_v20_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) => (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength)
    (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_groupedCoordinate)))) _v20_withinSectorRank)) (PSigma.fst _v14_laterIndex) _v17_firstIndex))) ((fun (_v22_laterIndex :
    (PSigma (fun (_v21_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v21_tailOrdinal) = (PSigma.fst _v14_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v22_laterIndex)) (fun (_v23_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v24_withinSectorRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v23_replaceCoordinate)))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v23_replaceCoordinate))))) (xmlSumElim% ((fun (_v25_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst _v22_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v26_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v27_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v26_replaceCoordinate))))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v26_replaceCoordinate)))))) (fun (_v28_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) =>
    (thePackedThirdCoordinateReadsBackItsExactWord _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (packedCopies _v1_K _v2_ring
    (theTriplingMiddleShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor _v4_shortSecondLength) (_v5_sectorCounts
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (packedCopies _v1_K _v2_ring (theTriplingStandardShortKernelIsItsExactTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_shortSecondLength) (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v6_groupedCoordinate)) _v28_withinSectorRank)) (PSigma.fst _v22_laterIndex) _v25_firstIndex))) ((fun (_v30_laterIndex :
    (PSigma (fun (_v29_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v29_tailOrdinal) = (PSigma.fst _v22_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v30_laterIndex)) (fun (_v31_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀ (_v32_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v31_replaceCoordinate))))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v31_replaceCoordinate))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀ (_v33_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v5_sectorCounts (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v30_laterIndex))))))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength) _v4_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v4_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v30_laterIndex))))))) (PSigma.fst _v30_laterIndex))
    (PSigma.fst _v22_laterIndex) (PSigma.snd _v30_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v22_laterIndex)))) (PSigma.fst _v14_laterIndex) (PSigma.snd
    _v22_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v14_laterIndex)))) _v7_sector (PSigma.snd _v14_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_sector))) _v8_withinSectorRank)

theorem anExactSymbolEqualityPassesTheTriplingPositionTest (_v1_atPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v2_symbol
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v3_sameSymbol : (_v1_atPosition = _v2_symbol)) : ((xmlSumElim%
    ((fun (_v4_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)))
    => true)) ((fun (_v5_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)) →
    False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)))) = true) :=
  (xmlSumRec% ((fun (_v9_sectorDecision : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)) → False) : Prop)))) => ((xmlSumElim% ((fun
    (_v10_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)))
    => true)) ((fun (_v11_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)) →
    False) : Prop)) => false)) (_v9_sectorDecision)) = true))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol))) ((fun (_v6_insideSector :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol))) => rfl)) ((fun (_v7_outsideSector :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_symbol)) → False) : Prop)) => (@False.elim (false = true)
    (_v7_outsideSector (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_atPosition (fun (_v8_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_replaceCoordinate))) rfl _v2_symbol _v3_sameSymbol))))))

theorem triplingPositionFlagsHaveTheExactNaturalCountIndicators (_v1_atPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v2_selectedSymbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) : ((XMLPrimitives.ifThenElse (xmlSumElim% ((fun (_v3_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol))) => true)) ((fun (_v4_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (xmlSumElim% ((fun (_v5_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v6_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_selectedSymbol)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol))))) :=
  (xmlSumRec% ((fun (_v9_sectorDecision : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_selectedSymbol))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_selectedSymbol)) → False) : Prop)))) => ((XMLPrimitives.ifThenElse (xmlSumElim% ((fun (_v10_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol))) => true)) ((fun (_v11_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol)) → False) : Prop)) => false))
    (_v9_sectorDecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (xmlSumElim%
    ((fun (_v12_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v2_selectedSymbol))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v13_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v9_sectorDecision)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_atPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol))) ((fun (_v7_insideSector :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol))) => rfl)) ((fun (_v8_outsideSector :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_atPosition) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_selectedSymbol)) → False) : Prop)) => rfl)))

theorem theActualPositionsInEachTriplingSectorHaveTheirExactWordCount (_v1_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_wordLength)) (_v3_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) : ((rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount
    _v1_wordLength (fun (_v4_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v5_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v4_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))) => true)) ((fun (_v6_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v4_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v4_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength (fun (_v7_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v8_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v7_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))) => true)) ((fun (_v9_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v7_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun (_v10_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v11_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v10_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v12_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v10_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v10_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength
    (fun (_v13_consideredCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (XMLPrimitives.ifThenElse
    ((fun (_v14_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v15_leftCase
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v14_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))) => true)) ((fun (_v16_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v14_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v14_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))))) _v13_consideredCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v1_wordLength (fun (_v18_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v19_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v18_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))) => true)) ((fun (_v20_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v18_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v18_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength (fun (_v21_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v22_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v21_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))) => true)) ((fun (_v23_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v21_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v21_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))))))) _v17_rewriteNatural))
    (theSelectedTriplingCodesCountTheirActualPassingEntries _v1_wordLength (fun (_v24_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v25_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v24_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))) => true)) ((fun (_v26_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v24_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v24_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_wordLength (fun (_v27_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun
    (_v28_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v27_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v29_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v27_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v27_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)))))) (TriplingWordCounts.pointwiseCongruenceOfNaturalSums
    _v1_wordLength (fun (_v30_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) =>
    (XMLPrimitives.ifThenElse ((fun (_v31_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) =>
    (xmlSumElim% ((fun (_v32_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v31_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)))
    => true)) ((fun (_v33_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v31_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) →
    False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v31_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))))) _v30_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v34_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v35_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word _v34_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v36_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v34_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v2_word
    _v34_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_symbol))))) (fun (_v37_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (triplingPositionFlagsHaveTheExactNaturalCountIndicators
    (_v2_word _v37_position) _v3_symbol))))

opaque theActualSelectedWordProvidesAnExactEnumerationForEverySector (_v1_wordLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v3_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength))) (_v4_passingWord :
    (((theTriplingWordSelectionUsesItsExecutableCountTest _v1_wordLength _v2_sectorCounts) _v3_word) = true)) (_v5_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) : (PSigma (fun (_v6_actualPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)
    (_v2_sectorCounts _v5_sector))) => (PSigma (fun (_v11_firstCoordinate : (∀ (_v7_rank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v2_sectorCounts _v5_sector))), (((fun (_v8_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v9_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v8_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)))
    => true)) ((fun (_v10_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v8_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v8_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector))))) (_v6_actualPosition _v7_rank)) = true))) => (PSigma
    (fun (_v17_rankOfPosition : (∀ (_v12_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)), (∀
    (_v16_passingFlag : (((fun (_v13_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim%
    ((fun (_v14_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v13_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector))) => true)) ((fun (_v15_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v13_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)) →
    False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v13_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v5_sector))))) _v12_position) = true)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v2_sectorCounts _v5_sector)))))
    => (PSigma (fun (_v23_firstCoordinate : (∀ (_v18_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_wordLength)), (∀ (_v22_passingFlag : (((fun (_v19_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_wordLength)) => (xmlSumElim% ((fun (_v20_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v19_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector))) => true)) ((fun (_v21_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v19_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)) →
    False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v19_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v5_sector))))) _v18_position) = true)), ((_v6_actualPosition (_v17_rankOfPosition _v18_position _v22_passingFlag)) =
    _v18_position)))) => (∀ (_v24_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v2_sectorCounts _v5_sector))), (∀
    (_v28_passingFlag : (((fun (_v25_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim%
    ((fun (_v26_leftCase : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v25_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector))) => true)) ((fun (_v27_rightCase :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v25_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)) →
    False) : Prop)) => false)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v25_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v5_sector))))) (_v6_actualPosition _v24_rank)) = true)), ((_v17_rankOfPosition (_v6_actualPosition _v24_rank)
    _v28_passingFlag) = _v24_rank))))))))))) :=
  (aTransportedWordSectorEnumerationHasBothExactRankInverses _v1_wordLength (fun (_v29_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v30_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v29_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)))
    => true)) ((fun (_v31_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v29_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v29_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector))))) (_v2_sectorCounts _v5_sector) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_wordLength (fun
    (_v32_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v33_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v32_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v34_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v32_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v32_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v5_sector)))))) (fun (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.filteredCount _v1_wordLength
    (fun (_v36_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v37_leftCase
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v36_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)))
    => true)) ((fun (_v38_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v36_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v36_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteFilter _v1_wordLength (fun (_v39_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_wordLength)) => (xmlSumElim% ((fun (_v40_leftCase :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_word _v39_position)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)))
    => true)) ((fun (_v41_rightCase : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v39_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)) → False) : Prop)) => false))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word _v39_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector))))))) _v35_rewriteNatural))
    (theActualPositionsInEachTriplingSectorHaveTheirExactWordCount _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_word) _v5_sector) (_v2_sectorCounts _v5_sector)
    (eachSelectedTriplingWordHasTheActualPrescribedThreeCounts _v1_wordLength _v2_sectorCounts _v3_word _v4_passingWord
    _v5_sector)))

opaque theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement (_v1_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor))) : (PSigma (fun (_v3_reversedOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v3_reversedOrdinal)) = _v1_firstPredecessor)))
    :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) _v1_firstPredecessor (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v4_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)) _v4_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v5_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)))) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)))) _v1_firstPredecessor
    (theTriplingGapReconstructsItsUpperIndexExactly _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate) _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v6_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) _v1_firstPredecessor (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v7_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)) _v7_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v8_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)))) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)))) _v1_firstPredecessor
    (theTriplingGapReconstructsItsUpperIndexExactly _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate) _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)))))))) _v6_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) _v1_firstPredecessor (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v9_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)) _v9_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v10_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)))) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)))) _v1_firstPredecessor
    (theTriplingGapReconstructsItsUpperIndexExactly _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate) _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))))))) (fun (_v11_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) _v1_firstPredecessor (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v12_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)) _v12_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v13_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)))) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)))) _v1_firstPredecessor
    (theTriplingGapReconstructsItsUpperIndexExactly _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate) _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate) _v11_rewriteNatural))) rfl (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) _v1_firstPredecessor (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v14_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)) _v14_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))) (fun (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v15_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)))) (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)))) _v1_firstPredecessor
    (theTriplingGapReconstructsItsUpperIndexExactly _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate) _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate))))))) _v1_firstPredecessor (theTriplingGapReconstructsItsUpperIndexExactly
    _v1_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor) _v2_firstCoordinate) _v1_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor) _v2_firstCoordinate)))))

def theActualWordReversesOnlyTheMiddleFirstCoordinate (_v1_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v3_sourceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor)) :=
  (xmlSumElim% ((fun (_v4_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v2_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v5_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor))) _v3_sourceCoordinate _v2_sector
    _v4_firstIndex))) ((fun (_v7_laterIndex : (PSigma (fun (_v6_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_tailOrdinal) = _v2_sector)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v7_laterIndex)) (fun (_v8_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor))) (xmlSumElim% ((fun (_v9_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst _v7_laterIndex))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v10_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_firstPredecessor))) (PSigma.fst (theActualMiddleSectorReversesTheFirstAxisAtItsExactComplement _v1_firstPredecessor
    _v3_sourceCoordinate)) (PSigma.fst _v7_laterIndex) _v9_firstIndex))) ((fun (_v12_laterIndex : (PSigma (fun (_v11_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v11_tailOrdinal) = (PSigma.fst _v7_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v12_laterIndex)) (fun (_v13_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_firstPredecessor))) _v3_sourceCoordinate (PSigma.fst
    _v7_laterIndex) (PSigma.snd _v12_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v7_laterIndex)))) _v2_sector (PSigma.snd _v7_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_sector)))

def theActualSelectedWordReadsOnePhysicalFirstCoordinate (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v8_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength))) (_v9_wordPasses : (((theTriplingWordSelectionUsesItsExecutableCountTest _v6_wordLength _v7_sectorCounts)
    _v8_word) = true)) (_v12_readPayload : (∀ (_v10_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀
    (_v11_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_sectorCounts _v10_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor))))) (_v13_actualLongWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength)) _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor))) (_v14_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor)) :=
  (theActualWordReversesOnlyTheMiddleFirstCoordinate _v3_firstPredecessor
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition) (_v12_readPayload
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_sectorCounts _v8_word
    _v9_wordPasses (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition))))) _v14_wordPosition (anExactSymbolEqualityPassesTheTriplingPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition) rfl))))

def theActualWordCountInstallsItsExactSelectedCodeArray (_v1_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_wordCountPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v4_exactWordCount : ((countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v3_sectorCounts) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_wordCountPredecessor))) : (PSigma (fun (_v5_selectedCodes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_wordCountPredecessor))) => (PSigma (fun (_v7_firstCoordinate : (∀
    (_v6_keptRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_wordCountPredecessor))), ((theTriplingWordSelectionUsesItsExecutableCountTest _v1_wordLength _v3_sectorCounts
    (_v5_selectedCodes _v6_keptRank)) = true))) => (∀ (_v8_firstRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_wordCountPredecessor))), (∀ (_v9_secondRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_wordCountPredecessor))), (∀ (_v10_sameCode : ((_v5_selectedCodes _v8_firstRank) = (_v5_selectedCodes _v9_secondRank))),
    (_v8_firstRank = _v9_secondRank)))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v3_sectorCounts) (fun (_v11_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v12_selectedCodes : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength)) _v11_rewriteNatural)) => (PSigma (fun
    (_v14_firstCoordinate : (∀ (_v13_keptRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_rewriteNatural)),
    ((theTriplingWordSelectionUsesItsExecutableCountTest _v1_wordLength _v3_sectorCounts (_v12_selectedCodes _v13_keptRank)) =
    true))) => (∀ (_v15_firstRank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_rewriteNatural)), (∀ (_v16_secondRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_rewriteNatural)), (∀ (_v17_sameCode : ((_v12_selectedCodes
    _v15_firstRank) = (_v12_selectedCodes _v16_secondRank))), (_v15_firstRank = _v16_secondRank)))))))))
    (theExactTriplingWordCountSuppliesTheActualSelectedCodeInjection _v1_wordLength _v3_sectorCounts)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_wordCountPredecessor) _v4_exactWordCount)

def theActualSelectedWordsInstallTheGroupedFirstCoordinates (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v9_actualWordCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_sectorCounts) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v10_payloadSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_readOldPayload : (∀ (_v11_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_payloadSize)), (∀ (_v12_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀ (_v13_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v12_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_firstPredecessor)))))) (_v15_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength)) _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v6_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize)) :=
  (fun (_v16_chargedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize))) => (fun (_v17_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_wordLength)) => (theActualSelectedWordReadsOnePhysicalFirstCoordinate _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v8_sectorCounts ((PSigma.fst
    (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts
    _v9_actualWordCount)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)) _v16_chargedCoordinate)))
    ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_actualWordCount))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)) _v16_chargedCoordinate)))
    (_v14_readOldPayload (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)) _v16_chargedCoordinate)))
    _v15_longWidth _v17_wordPosition)))

def theRawTriplingSectorAddressIsItsExactIntervalOffset (_v1_leftWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_middleWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_rightWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v5_localCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v1_leftWidth _v2_middleWidth _v3_rightWidth _v4_sector))) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  ((xmlSumElim% ((fun (_v6_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v4_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v7_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀ (_v8_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v1_leftWidth _v2_middleWidth
    _v3_rightWidth _v7_replaceCoordinate))), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (fun (_v9_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_leftWidth)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_leftWidth _v9_localCoordinate)) _v4_sector _v6_firstIndex))) ((fun (_v11_laterIndex : (PSigma (fun (_v10_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v10_tailOrdinal) = _v4_sector)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v11_laterIndex)) (fun (_v12_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀
    (_v13_localCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v1_leftWidth _v2_middleWidth _v3_rightWidth _v12_replaceCoordinate))), rdpc.MatrixMultiplicationExponent.FiniteData.Nat))
    (xmlSumElim% ((fun (_v14_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst
    _v11_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v15_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v16_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v1_leftWidth _v2_middleWidth
    _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v15_replaceCoordinate)))), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (fun (_v17_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_middleWidth)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v17_localCoordinate))) (PSigma.fst
    _v11_laterIndex) _v14_firstIndex))) ((fun (_v19_laterIndex : (PSigma (fun (_v18_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v18_tailOrdinal) = (PSigma.fst _v11_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v19_laterIndex)) (fun (_v20_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v21_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v1_leftWidth _v2_middleWidth
    _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v20_replaceCoordinate)))), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (fun (_v22_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rightWidth)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v22_localCoordinate))) (PSigma.fst _v11_laterIndex)
    (PSigma.snd _v19_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v11_laterIndex)))) _v4_sector (PSigma.snd _v11_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_sector))) _v5_localCoordinate)

theorem theTriplingLeftIntervalHasExactlySectorLabelZero (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_coordinate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v2_upper)) (_v5_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v1_lower)) : ((theTriplingSectorHasAnExactNaturalLabel _v1_lower _v2_upper _v3_coordinate
    (triplingSectorIntervalHasAnExecutableDecision _v1_lower _v2_upper _v3_coordinate)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) :=
  (xmlSumRec% ((fun (_v13_sectorDecision : (xmlCoproduct% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower
    _v3_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v2_upper))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v1_lower))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))))) =>
    ((theTriplingSectorHasAnExactNaturalLabel _v1_lower _v2_upper _v3_coordinate _v13_sectorDecision) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((triplingSectorIntervalHasAnExecutableDecision _v1_lower _v2_upper
    _v3_coordinate)) ((fun (_v6_insideSector : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v3_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v2_upper))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v3_coordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v1_lower _v3_coordinate _v5_left (And.left _v6_insideSector)))))) ((fun (_v7_outsideSector : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v1_lower)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))) => (xmlSumRec% ((fun
    (_v10_sectorDecision : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v1_lower))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))) => ((xmlSumElim% ((fun (_v11_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v1_lower)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v12_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v10_sectorDecision)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v7_outsideSector) ((fun (_v8_insideSector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v1_lower)) => rfl)) ((fun (_v9_outsideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate))
    => (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v3_coordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v1_lower _v3_coordinate _v5_left (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_lower
    _v2_upper _v3_coordinate _v4_ordered _v9_outsideSector))))))))))

theorem theTriplingMiddleIntervalHasExactlySectorLabelOne (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_coordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middle : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v1_lower _v3_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v2_upper))) :
    ((theTriplingSectorHasAnExactNaturalLabel _v1_lower _v2_upper _v3_coordinate (triplingSectorIntervalHasAnExecutableDecision
    _v1_lower _v2_upper _v3_coordinate)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (xmlSumRec% ((fun (_v11_sectorDecision : (xmlCoproduct% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower
    _v3_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v2_upper))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v1_lower))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))))) =>
    ((theTriplingSectorHasAnExactNaturalLabel _v1_lower _v2_upper _v3_coordinate _v11_sectorDecision) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    ((triplingSectorIntervalHasAnExecutableDecision _v1_lower _v2_upper _v3_coordinate)) ((fun (_v5_insideSector : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v3_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v2_upper))) => rfl)) ((fun (_v6_outsideSector : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v1_lower))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))) => (@False.elim ((xmlSumElim% ((fun
    (_v7_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v1_lower)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v8_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v6_outsideSector)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (xmlSumElim%
    ((fun (_v9_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v1_lower)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v3_coordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v1_lower _v3_coordinate _v9_leftCase (And.left _v4_middle))))) ((fun (_v10_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v3_coordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v2_upper _v3_coordinate (And.right _v4_middle) _v10_rightCase)))) (_v6_outsideSector))))))

theorem theTriplingRightIntervalHasExactlySectorLabelTwo (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_coordinate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v2_upper)) (_v5_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)) : ((theTriplingSectorHasAnExactNaturalLabel
    _v1_lower _v2_upper _v3_coordinate (triplingSectorIntervalHasAnExecutableDecision _v1_lower _v2_upper _v3_coordinate)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  (xmlSumRec% ((fun (_v13_sectorDecision : (xmlCoproduct% ((And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower
    _v3_coordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v2_upper))) ((xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v1_lower))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))))) =>
    ((theTriplingSectorHasAnExactNaturalLabel _v1_lower _v2_upper _v3_coordinate _v13_sectorDecision) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((triplingSectorIntervalHasAnExecutableDecision _v1_lower _v2_upper
    _v3_coordinate)) ((fun (_v6_insideSector : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower _v3_coordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v2_upper))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v3_coordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v2_upper _v3_coordinate (And.right _v6_insideSector) _v5_right))))) ((fun (_v7_outsideSector : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v1_lower)) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))) => (xmlSumRec% ((fun
    (_v10_sectorDecision : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v1_lower))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)))) => ((xmlSumElim% ((fun (_v11_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v1_lower)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v12_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (_v10_sectorDecision)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v7_outsideSector) ((fun (_v8_insideSector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate)
    _v1_lower)) => (@False.elim (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v3_coordinate
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_coordinate) _v2_upper _v3_coordinate (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_coordinate) _v1_lower _v2_upper _v8_insideSector _v4_ordered)
    _v5_right))))) ((fun (_v9_outsideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_upper _v3_coordinate)) =>
    rfl))))))

opaque theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses (_v1_leftWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_middleWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v3_rightWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v5_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v1_leftWidth _v2_middleWidth
    _v3_rightWidth _v4_sector))) : (PSigma (fun (_v6_axisCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) => (PSigma (fun (_v7_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel
    _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v6_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v6_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v4_sector))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v6_axisCoordinate) =
    (theRawTriplingSectorAddressIsItsExactIntervalOffset _v1_leftWidth _v2_middleWidth _v3_rightWidth _v4_sector
    _v5_localCoordinate)))))) :=
  ((xmlSumElim% ((fun (_v8_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = _v4_sector)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v9_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀ (_v10_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v1_leftWidth _v2_middleWidth
    _v3_rightWidth _v9_replaceCoordinate))), (PSigma (fun (_v11_axisCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) => (PSigma (fun (_v12_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel
    _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v11_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v11_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_replaceCoordinate))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v11_axisCoordinate) =
    (theRawTriplingSectorAddressIsItsExactIntervalOffset _v1_leftWidth _v2_middleWidth _v3_rightWidth _v9_replaceCoordinate
    _v10_localCoordinate)))))))) (fun (_v13_localCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_leftWidth)) =>
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v14_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v14_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v15_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v15_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))))) (PSigma.mk (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate))) (fun
    (_v16_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v17_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v18_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))))))
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v19_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v20_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))))))))) _v16_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v21_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v22_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))))))) (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v24_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v24_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v25_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))))))
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v26_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v27_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v27_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))))))))
    (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v23_rewriteNatural (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v23_rewriteNatural)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v28_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v29_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v29_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theTriplingLeftIntervalHasExactlySectorLabelZero _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v30_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v30_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_leftWidth _v13_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_leftWidth _v13_localCoordinate)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v1_leftWidth _v13_localCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v31_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v32_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v32_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))))))))) _v4_sector _v8_firstIndex))) ((fun
    (_v34_laterIndex : (PSigma (fun (_v33_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v33_tailOrdinal) = _v4_sector)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v34_laterIndex)) (fun (_v35_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (∀ (_v36_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v1_leftWidth _v2_middleWidth
    _v3_rightWidth _v35_replaceCoordinate))), (PSigma (fun (_v37_axisCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth))) => (PSigma (fun
    (_v38_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v37_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v37_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v35_replaceCoordinate))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v37_axisCoordinate) =
    (theRawTriplingSectorAddressIsItsExactIntervalOffset _v1_leftWidth _v2_middleWidth _v3_rightWidth _v35_replaceCoordinate
    _v36_localCoordinate)))))))) (xmlSumElim% ((fun (_v39_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = (PSigma.fst
    _v34_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v40_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀ (_v41_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v1_leftWidth _v2_middleWidth
    _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v40_replaceCoordinate)))), (PSigma (fun (_v42_axisCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) => (PSigma (fun (_v43_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel
    _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v42_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v42_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v40_replaceCoordinate)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v42_axisCoordinate) =
    (theRawTriplingSectorAddressIsItsExactIntervalOffset _v1_leftWidth _v2_middleWidth _v3_rightWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v40_replaceCoordinate) _v41_localCoordinate)))))))) (fun (_v44_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_middleWidth)) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))) (fun (_v45_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v45_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate)) _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v46_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v46_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))))) (PSigma.mk (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)) (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)))) (fun (_v47_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))) (fun (_v48_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v48_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate)) _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v49_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v49_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))))))
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))) (fun (_v50_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v50_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate)) _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v51_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v51_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))))))) _v47_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))) (fun (_v52_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v52_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate)) _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v53_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))))) (fun (_v54_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))) (fun (_v55_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v55_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate)) _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v56_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v56_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))))))
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))) (fun (_v57_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v57_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate)) _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v58_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v58_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))))))))
    (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v54_rewriteNatural (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v54_rewriteNatural)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))) (fun (_v59_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v59_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate)) _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v60_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (theTriplingMiddleIntervalHasExactlySectorLabelOne _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v61_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v61_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate))) (fun (_v62_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v62_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate)) _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate))) (fun (_v63_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v63_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth
    _v44_localCoordinate)) _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_leftWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v2_middleWidth _v44_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v2_middleWidth _v44_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v2_middleWidth _v44_localCoordinate))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v64_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v3_rightWidth)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))))))) (PSigma.fst _v34_laterIndex)
    _v39_firstIndex))) ((fun (_v66_laterIndex : (PSigma (fun (_v65_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v65_tailOrdinal) = (PSigma.fst _v34_laterIndex))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v66_laterIndex)) (fun (_v67_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (∀
    (_v68_localCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v1_leftWidth _v2_middleWidth _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v67_replaceCoordinate)))), (PSigma (fun (_v69_axisCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth))) => (PSigma (fun
    (_v70_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v69_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v69_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v67_replaceCoordinate)))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v69_axisCoordinate) =
    (theRawTriplingSectorAddressIsItsExactIntervalOffset _v1_leftWidth _v2_middleWidth _v3_rightWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v67_replaceCoordinate) _v68_localCoordinate)))))))) (xmlSumElim% ((fun (_v71_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v66_laterIndex))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v72_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v73_localCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v1_leftWidth _v2_middleWidth _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate))))), (PSigma (fun (_v74_axisCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) => (PSigma (fun (_v75_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel
    _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v74_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v74_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate))))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) _v74_axisCoordinate) = (theRawTriplingSectorAddressIsItsExactIntervalOffset _v1_leftWidth
    _v2_middleWidth _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v72_replaceCoordinate)) _v73_localCoordinate)))))))) (fun (_v76_localCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rightWidth)) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate))) (fun (_v77_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v77_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate)) _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v3_rightWidth _v76_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))) (PSigma.mk
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate))
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_leftWidth _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate))))
    (fun (_v78_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate))) (fun (_v79_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v79_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate)) _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v3_rightWidth _v76_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))))
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate))) (fun (_v80_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v80_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate)) _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v3_rightWidth _v76_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))))))
    _v78_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate))) (fun (_v81_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v81_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate)) _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v3_rightWidth _v76_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate))))) (fun
    (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate))) (fun (_v83_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v83_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate)) _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v3_rightWidth _v76_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))))
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate))) (fun (_v84_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v84_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate)) _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v3_rightWidth _v76_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))))))
    (theTriplingSectorHasAnExactNaturalLabel _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v82_rewriteNatural (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v82_rewriteNatural)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate))) (fun (_v85_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v85_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate)) _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v3_rightWidth _v76_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (theTriplingRightIntervalHasExactlySectorLabelTwo _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v86_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v86_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_leftWidth _v1_leftWidth
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_middleWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_leftWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v2_middleWidth)) _v1_leftWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v1_leftWidth)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v87_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v87_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v3_rightWidth _v76_localCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate))) (fun (_v88_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v88_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth
    _v76_localCoordinate)) _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt _v3_rightWidth _v76_localCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_rightWidth _v76_localCoordinate))))))) (PSigma.fst
    _v66_laterIndex) _v71_firstIndex))) ((fun (_v90_laterIndex : (PSigma (fun (_v89_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v89_tailOrdinal) = (PSigma.fst _v66_laterIndex))))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v90_laterIndex)) (fun (_v91_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (∀
    (_v92_localCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v1_leftWidth _v2_middleWidth _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v91_replaceCoordinate))))), (PSigma (fun (_v93_axisCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) => (PSigma (fun (_v94_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel
    _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v93_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v93_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v91_replaceCoordinate))))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) _v93_axisCoordinate) = (theRawTriplingSectorAddressIsItsExactIntervalOffset _v1_leftWidth
    _v2_middleWidth _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v91_replaceCoordinate)) _v92_localCoordinate)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (∀
    (_v95_localCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v1_leftWidth _v2_middleWidth _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v90_laterIndex))))))), (PSigma (fun (_v96_axisCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth))) => (PSigma (fun (_v97_firstCoordinate : ((theTriplingSectorHasAnExactNaturalLabel
    _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v96_axisCoordinate)
    (triplingSectorIntervalHasAnExecutableDecision _v1_leftWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth _v2_middleWidth) _v3_rightWidth) _v96_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v90_laterIndex))))))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_leftWidth
    _v2_middleWidth) _v3_rightWidth) _v96_axisCoordinate) = (theRawTriplingSectorAddressIsItsExactIntervalOffset _v1_leftWidth
    _v2_middleWidth _v3_rightWidth (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v90_laterIndex)))) _v95_localCoordinate))))))) (PSigma.fst _v90_laterIndex)) (PSigma.fst _v66_laterIndex) (PSigma.snd
    _v90_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v66_laterIndex)))) (PSigma.fst _v34_laterIndex) (PSigma.snd
    _v66_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    _v34_laterIndex)))) _v4_sector (PSigma.snd _v34_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_sector))) _v5_localCoordinate)

opaque eachTriplingSectorHasItsExactSecondAxisAddress (_v1_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_longSecondPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_shortSecondLength :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_actualLongWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor))) (_v5_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (_v6_localCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector))) : (PSigma (fun (_v7_axisCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor))) => (PSigma (fun (_v8_firstCoordinate :
    ((theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v7_axisCoordinate) (triplingSectorIntervalHasAnExecutableDecision _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) _v7_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v7_axisCoordinate) = (theRawTriplingSectorAddressIsItsExactIntervalOffset _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate)))))) :=
  (PSigma.mk (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate)))) (PSigma.mk (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))) (triplingSectorIntervalHasAnExecutableDecision _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))))) (fun (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector _v6_localCoordinate))))) (triplingSectorIntervalHasAnExecutableDecision _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector _v6_localCoordinate))))))) _v9_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))) (triplingSectorIntervalHasAnExecutableDecision _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))))) (fun (_v10_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector _v6_localCoordinate))))) (triplingSectorIntervalHasAnExecutableDecision _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector _v6_localCoordinate))))))) _v10_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector _v6_localCoordinate))))) (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) (PSigma.fst (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))))) (triplingSectorIntervalHasAnExecutableDecision _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector _v6_localCoordinate))))))) (theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) _v11_rewriteNatural (triplingSectorIntervalHasAnExecutableDecision
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength) _v11_rewriteNatural)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))) (PSigma.snd (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))))) (theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))) (triplingSectorIntervalHasAnExecutableDecision _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (fun (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))) (triplingSectorIntervalHasAnExecutableDecision _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength)
    (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))))) (theTriplingSectorHasAnExactNaturalLabel _v3_shortSecondLength _v12_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))) (triplingSectorIntervalHasAnExecutableDecision _v3_shortSecondLength _v12_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor
    _v3_shortSecondLength) _v3_shortSecondLength))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_sector)
    (PSigma.fst (PSigma.snd (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (PSigma.fst
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))) (fun (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_longSecondPredecessor) (PSigma.fst
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector _v6_localCoordinate))))) _v13_rewriteNatural)) (PSigma.snd
    (thePhysicalTriplingIndexKeepsItsOrdinalUnderWidthAlignment (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_firstPredecessor _v3_shortSecondLength)) _v3_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_longSecondPredecessor) _v4_actualLongWidth (PSigma.fst (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector _v6_localCoordinate)))) (theRawTriplingSectorAddressIsItsExactIntervalOffset
    _v3_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength)
    _v3_shortSecondLength _v5_sector _v6_localCoordinate) (PSigma.snd (PSigma.snd
    (theThreeActualTriplingIntervalsSupplyTheirFiniteLabelledAddresses _v3_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_firstPredecessor _v3_shortSecondLength) _v3_shortSecondLength _v5_sector
    _v6_localCoordinate))))))

def theActualSelectedWordReadsOnePhysicalSecondCoordinate (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_sectorCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v8_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength))) (_v9_wordPasses : (((theTriplingWordSelectionUsesItsExecutableCountTest _v6_wordLength _v7_sectorCounts)
    _v8_word) = true)) (_v12_readPayload : (∀ (_v10_sector : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀
    (_v11_rank : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v7_sectorCounts _v10_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength
    _v10_sector))))) (_v13_actualLongWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength)) _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor))) (_v14_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) : (PSigma
    (fun (_v15_axisCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor))) => (PSigma (fun (_v16_firstCoordinate :
    ((theTriplingSectorHasAnExactNaturalLabel _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor) _v15_axisCoordinate) (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) _v15_axisCoordinate))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition)))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_longSecondPredecessor) _v15_axisCoordinate) =
    (theRawTriplingSectorAddressIsItsExactIntervalOffset _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition) (_v12_readPayload
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition) ((PSigma.fst (PSigma.snd
    (PSigma.snd (theActualSelectedWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_sectorCounts _v8_word
    _v9_wordPasses (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition))))) _v14_wordPosition (anExactSymbolEqualityPassesTheTriplingPositionTest
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition) rfl))))))))) :=
  (eachTriplingSectorHasItsExactSecondAxisAddress _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v13_actualLongWidth (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) (_v12_readPayload (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) ((PSigma.fst (PSigma.snd (PSigma.snd
    (theActualSelectedWordProvidesAnExactEnumerationForEverySector _v6_wordLength _v7_sectorCounts _v8_word _v9_wordPasses
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength _v8_word _v14_wordPosition))))) _v14_wordPosition
    (anExactSymbolEqualityPassesTheTriplingPositionTest (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_word _v14_wordPosition) rfl))))

def theActualSelectedWordsInstallTheGroupedSecondCoordinates (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_sectorCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v9_actualWordCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    _v8_sectorCounts) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) (_v10_payloadSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_readOldPayload : (∀ (_v11_payload :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_payloadSize)), (∀ (_v12_sector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))), (∀ (_v13_withinSectorRank :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (_v8_sectorCounts _v12_sector))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (triplingTernarySectorChoosesItsActualWidth _v5_shortSecondLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength
    _v12_sector)))))) (_v15_longWidth : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength)) _v5_shortSecondLength) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_longSecondPredecessor))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v6_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize))) :=
  (fun (_v16_chargedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)))) => (fun
    (_v17_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)) => (PSigma.fst
    (theActualSelectedWordReadsOnePhysicalSecondCoordinate _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v8_sectorCounts ((PSigma.fst (theActualWordCountInstallsItsExactSelectedCodeArray
    _v6_wordLength _v7_wordCountPredecessor _v8_sectorCounts _v9_actualWordCount)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize))) _v16_chargedCoordinate)))
    ((PSigma.fst (PSigma.snd (theActualWordCountInstallsItsExactSelectedCodeArray _v6_wordLength _v7_wordCountPredecessor
    _v8_sectorCounts _v9_actualWordCount))) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize))) _v16_chargedCoordinate))) (_v14_readOldPayload (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_payloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_payloadSize)))
    _v16_chargedCoordinate))))) _v15_longWidth _v17_wordPosition))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
